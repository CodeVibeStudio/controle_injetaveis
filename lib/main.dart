import 'theme/app_theme.dart';
import 'widgets/main_shell.dart';

import 'package:local_auth/local_auth.dart';

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'dart:async';

import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'utils/calculadora_reconstituicao_ecra.dart';
import 'utils/simulador_ciclos_ecra.dart';
import 'utils/lab_exams_engine.dart';
import 'utils/evolucao_clinica_ecra.dart';
import 'utils/pressao_arterial_ecra.dart';
import 'features/peptidedb/screens/peptidedb_base_ecra.dart';
import 'features/cycle_planner/screens/cycle_planner_screen.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

import 'i18n/translations.g.dart';
import 'services/subscription_service.dart';
import 'screens/paywall_ecra.dart';
import 'widgets/soft_paywall_modal.dart';

// ==========================================================
// MOTOR DE NOTIFICAÇÕES CORRIGIDO
// ==========================================================
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> agendarNotificacao(
  int id,
  String titulo,
  String corpo,
  DateTime dataAgendada,
) async {
  if (kIsWeb) return;
  tz.TZDateTime dataHoraDisparo = tz.TZDateTime.from(dataAgendada, tz.local);
  final agora = tz.TZDateTime.now(tz.local);

  if (dataHoraDisparo.isBefore(agora)) {
    if (dataAgendada.year == agora.year &&
        dataAgendada.month == agora.month &&
        dataAgendada.day == agora.day) {
      dataHoraDisparo = agora.add(const Duration(minutes: 1));
    } else {
      return;
    }
  }

  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'canal_injetaveis',
    'Lembretes de Injeção',
    channelDescription: 'Canal para avisar sobre os dias de aplicação.',
    importance: Importance.max,
    priority: Priority.high,
    icon: '@mipmap/launcher_icon',
  );
  const NotificationDetails platformDetails = NotificationDetails(
    android: androidDetails,
  );

  try {
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id: id,
      title: titulo,
      body: corpo,
      scheduledDate: dataHoraDisparo,
      notificationDetails: platformDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  } catch (_) {
    // Fallback automático caso o Android bloqueie alarmes exatos
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id: id,
      title: titulo,
      body: corpo,
      scheduledDate: dataHoraDisparo,
      notificationDetails: platformDetails,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }
}

// ==========================================================
// MOTOR DE SINCRONIZAÇÃO DE ALARMES (ANTI-FANTASMAS)
// ==========================================================
Future<void> atualizarAlarmesNativos() async {
  if (kIsWeb) return;
  try {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return;

    final pendentes = await Supabase.instance.client
        .from('cronograma')
        .select(
          'id, data_aplicacao, local_aplicacao, medicamentos(nome, hora_aplicacao)',
        )
        .eq('user_id', userId)
        .eq('status_aplicado', false)
        .order('data_aplicacao', ascending: true)
        .limit(60);

    // Só limpa os alarmes antigos depois de garantir que a busca funcionou
    await flutterLocalNotificationsPlugin.cancelAll();

    final agora = DateTime.now();

    for (var dose in pendentes) {
      DateTime dataBase = DateTime.parse(dose['data_aplicacao'].toString());

      String horaStr = '08:00';
      if (dose['medicamentos'] != null &&
          dose['medicamentos']['hora_aplicacao'] != null) {
        horaStr = dose['medicamentos']['hora_aplicacao'].toString();
      }
      int h = int.tryParse(horaStr.split(':')[0]) ?? 8;
      int m = int.tryParse(horaStr.split(':')[1]) ?? 0;

      DateTime dataHoraExata = DateTime(
        dataBase.year,
        dataBase.month,
        dataBase.day,
        h,
        m,
      );

      final bool ehHoje =
          dataBase.year == agora.year &&
          dataBase.month == agora.month &&
          dataBase.day == agora.day;

      if (dataHoraExata.isAfter(agora) || ehHoje) {
        int idNotificacao = dose['id'].hashCode & 0x7FFFFFFF;
        String nomeMed = dose['medicamentos']?['nome'] ?? 'Medicamento';

        await agendarNotificacao(
          idNotificacao,
          t.notificacoes.titulo_injecao,
          t.notificacoes.corpo_injecao(
            medicamento: nomeMed,
            local: dose['local_aplicacao'],
          ),
          dataHoraExata,
        );
      }
    }
  } catch (e) {
    debugPrint('Erro ao sincronizar alarmes nativos: $e');
  }
}

// 👇 CONTROLO DE SESSÃO E LOGOUT GLOBAL
bool sessaoRecemLogada = false;

Future<void> sairDaConta(BuildContext context) async {
  sessaoRecemLogada = false;
  await SubscriptionService.instance.logout();
  await Supabase.instance.client.auth.signOut();
  if (context.mounted) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const AuthGate()),
      (Route<dynamic> route) => false,
    );
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  LocaleSettings.useDeviceLocale();
  final prefs = await SharedPreferences.getInstance();
  final savedLocale = prefs.getString('app_locale');
  if (savedLocale != null) {
    LocaleSettings.setLocaleRaw(savedLocale);
  }

  try {
    if (!kIsWeb) {
      tz.initializeTimeZones();

      final dynamic tzResult = await FlutterTimezone.getLocalTimezone();
      String timeZoneName = 'America/Sao_Paulo';

      if (tzResult is String) {
        timeZoneName = tzResult;
      } else {
        try {
          timeZoneName = tzResult.timezone;
        } catch (_) {
          try {
            timeZoneName = tzResult.id;
          } catch (_) {
            try {
              timeZoneName = tzResult.iana;
            } catch (_) {}
          }
        }
      }

      tz.setLocalLocation(tz.getLocation(timeZoneName));

      const AndroidInitializationSettings initSettingsAndroid =
          AndroidInitializationSettings('@mipmap/launcher_icon');

      const InitializationSettings initSettings = InitializationSettings(
        android: initSettingsAndroid,
      );

      await flutterLocalNotificationsPlugin.initialize(settings: initSettings);
    }

    await Supabase.initialize(
      url: 'https://fdwrcrkjudadnwcqheoq.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZkd3JjcmtqdWRhZG53Y3FoZW9xIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTA2OTUyODUsImV4cCI6MjEwNjI3MTI4NX0.0nzSgxmFp3Tc7PGcMKyBP3cTUrzXlR9mlj3NcVkQFUE',
    );

    await SubscriptionService.instance.init();
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;
    if (currentUserId != null) {
      await SubscriptionService.instance.syncUser(currentUserId);
    }
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      SubscriptionService.instance.syncUser(data.session?.user.id);
    });

    runApp(TranslationProvider(child: const InjetaveisApp()));
  } catch (e, stackTrace) {
    debugPrint('Erro fatal na inicialização: $e\n$stackTrace');

    runApp(
      TranslationProvider(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wifi_off, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      t.erros.falha_app,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(t.erros.sem_internet, textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    Text(
                      'Detalhe técnico: $e',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class InjetaveisApp extends StatelessWidget {
  const InjetaveisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle de Injetáveis',
      debugShowCheckedModeBanner: false,
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: AppTheme.darkTheme,
      builder: (context, child) {
        if (!kIsWeb || child == null) return child ?? const SizedBox.shrink();
        return Container(
          color: AppColors.background,
          alignment: Alignment.center,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: child,
          ),
        );
      },
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final session = snapshot.data?.session;
        if (session != null) {
          if (sessaoRecemLogada || kIsWeb) {
            return const MainShell(
              inicioPage: DashboardEcra(),
              tratamentoPage: SetupEcra(),
              ferramentasPage: CalculadoraReconstituicaoEcra(),
              perfilPage: PerfilEcra(),
            );
          }
          return const BiometriaEcra();
        }
        return const LoginEcra();
      },
    );
  }
}

// ==========================================================
// ECRÃ DE LOGIN
// ==========================================================
class LoginEcra extends StatefulWidget {
  const LoginEcra({super.key});
  @override
  State<LoginEcra> createState() => _LoginEcraState();
}

class _LoginEcraState extends State<LoginEcra> {
  final supabase = Supabase.instance.client;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool carregando = false;
  bool _ocultarSenha = true;

  String _traduzirErro(Object erro) {
    final String msg = erro.toString();
    if (msg.contains('Invalid login credentials')) {
      return 'Email ou palavra-passe incorretos.';
    } else if (msg.contains('missing email or phone') ||
        msg.contains('Anonymous sign-ins are disabled') ||
        msg.contains('validation_failed')) {
      return 'Por favor, preencha o email e a palavra-passe.';
    } else if (msg.contains('User already registered')) {
      return 'Este email já está registado no sistema.';
    } else if (msg.contains('Password should be at least')) {
      return 'A palavra-passe deve ter pelo menos 6 caracteres.';
    } else if (msg.contains('Unable to validate email address')) {
      return 'Formato de email inválido.';
    }
    return 'Ocorreu um erro. Verifique os dados e tente novamente.';
  }

  void _mostrarAviso(String mensagem, Color cor) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          mensagem,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: cor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  Future<void> entrar() async {
    setState(() => carregando = true);
    try {
      await supabase.auth.signInWithPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      sessaoRecemLogada = true;
    } catch (e) {
      _mostrarAviso(_traduzirErro(e), Colors.red[700]!);
    }
    setState(() => carregando = false);
  }

  Future<void> registar() async {
    setState(() => carregando = true);
    try {
      await supabase.auth.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      sessaoRecemLogada = true;
      _mostrarAviso(
        'Conta criada! Verifique o seu email (e a pasta SPAM) para confirmar.',
        Colors.green[700]!,
      );
    } catch (e) {
      _mostrarAviso(_traduzirErro(e), Colors.red[700]!);
    }
    setState(() => carregando = false);
  }

  Future<void> recuperarSenha() async {
    if (emailController.text.trim().isEmpty) {
      _mostrarAviso(
        'Por favor, digite o seu email para recuperar a senha.',
        Colors.orange[800]!,
      );
      return;
    }
    setState(() => carregando = true);
    try {
      await supabase.auth.resetPasswordForEmail(emailController.text.trim());
      _mostrarAviso(
        'Se o email existir, receberá um link de recuperação.',
        Colors.green[700]!,
      );
    } catch (e) {
      _mostrarAviso(_traduzirErro(e), Colors.red[700]!);
    }
    setState(() => carregando = false);
  }

  Future<void> _abrirUrl(String urlApp) async {
    final Uri url = Uri.parse(urlApp);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Não foi possível abrir o link.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: AppColors.border, width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(28.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            'assets/icone_app.webp',
                            width: 84,
                            height: 84,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          t.login.titulo,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 32),

                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: t.login.email, // 👇 Traduzido
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.email),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: passwordController,
                          obscureText: _ocultarSenha,
                          decoration: InputDecoration(
                            labelText: t.login.senha, // 👇 Traduzido
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _ocultarSenha
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.grey[600],
                              ),
                              onPressed: () {
                                setState(() {
                                  _ocultarSenha = !_ocultarSenha;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        if (carregando)
                          const CircularProgressIndicator()
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ElevatedButton(
                                onPressed: entrar,
                                child: Text(t.login.entrar),
                              ),
                              const SizedBox(height: 12),
                              OutlinedButton(
                                onPressed: registar,
                                child: Text(t.login.criar_conta),
                              ),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: recuperarSenha,
                                child: Text(
                                  t.login.esqueci_senha,
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),
                const Divider(color: Colors.white24),
                const SizedBox(height: 16),

                if (kIsWeb) ...[
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _abrirUrl(
                      'https://play.google.com/store/apps/details?id=br.com.codevibestudio.injetaveis',
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Image.asset(
                        'assets/google_play_badge.png',
                        height: 46,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.shop_rounded,
                              color: Colors.greenAccent,
                              size: 22,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Disponível no Google Play',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                InkWell(
                  onTap: () => _abrirUrl('mailto:codevibe.br@gmail.com'),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/gmail_icon.png',
                          height: 20,
                          width: 20,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.email,
                            color: Colors.red[400],
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'codevibe.br@gmail.com',
                          style: TextStyle(color: Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),

                InkWell(
                  onTap: () =>
                      _abrirUrl('https://instagram.com/codevibestudio'),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/instagram_icon.png',
                          height: 20,
                          width: 20,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(
                                Icons.camera_alt,
                                color: Colors.pinkAccent,
                                size: 20,
                              ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          '@codevibestudio',
                          style: TextStyle(color: Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),

                InkWell(
                  onTap: () => _abrirUrl('https://codevibestudio.vercel.app'),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.asset(
                            'assets/logo.webp',
                            height: 24,
                            width: 24,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                                  Icons.language,
                                  color: Colors.blueAccent,
                                  size: 20,
                                ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'codevibestudio.vercel.app',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                const Text(
                  '© 2026 CodeVibe Studio. Todos os direitos reservados.',
                  style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================================
// DASHBOARD
// ==========================================================
class DashboardEcra extends StatefulWidget {
  const DashboardEcra({super.key});
  @override
  State<DashboardEcra> createState() => _DashboardEcraState();
}

class _DashboardEcraState extends State<DashboardEcra> {
  final supabase = Supabase.instance.client;
  bool carregando = true;
  List<dynamic> proximasDoses = [];
  List<dynamic> ultimasDoses = [];

  DateTime? proximaDataExame;
  List<String> listaExamesSugeridos = [];
  Map<SecaoExame, List<ExameSugerido>> examesAgrupados = {};
  int diasParaExame = 999;
  bool exigeExames = false;
  bool ehFeminino = false;

  Map<String, dynamic>? agendamentoAtivo;
  Map<String, dynamic>? ultimaPressao;

  Widget _formatarTextoDose(String textoOriginal) {
    final spans = <TextSpan>[];
    final regex = RegExp(r'([\d,.]+\s*UI)|(\([^)]+\))');
    int lastMatchEnd = 0;

    for (final match in regex.allMatches(textoOriginal)) {
      final matchString = match.group(0)!;

      if (match.start > lastMatchEnd) {
        spans.add(
          TextSpan(text: textoOriginal.substring(lastMatchEnd, match.start)),
        );
      }

      if (matchString.contains('UI')) {
        spans.add(
          const TextSpan(
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: AppColors.primary,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
            text: '',
          ),
        );
        spans.removeLast();
        spans.add(
          TextSpan(
            text: matchString,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: Color.fromRGBO(122, 162, 247, 1),
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        );
      } else if (matchString.startsWith('(')) {
        spans.add(
          TextSpan(
            text: matchString,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.success,
            ),
          ),
        );
      }
      lastMatchEnd = match.end;
    }

    if (lastMatchEnd < textoOriginal.length) {
      spans.add(TextSpan(text: textoOriginal.substring(lastMatchEnd)));
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        children: spans,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _pedirPermissaoNotificacoes();
    _arranqueSeguro();
  }

  Future<void> _carregarUltimaPressao() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;
    try {
      final res = await supabase
          .from('medicoes_pressao')
          .select('sistolica, diastolica, bpm, data_hora')
          .eq('user_id', userId)
          .order('data_hora', ascending: false)
          .limit(1);
      if (mounted) {
        setState(() {
          ultimaPressao = res.isNotEmpty
              ? Map<String, dynamic>.from(res.first)
              : null;
        });
      }
    } catch (e) {
      debugPrint('Erro ao carregar última pressão: $e');
    }
  }

  Future<void> _arranqueSeguro() async {
    setState(() => carregando = true);
    await Future.wait([
      _verificarAgendamentoAtivo(),
      _calcularExames(),
      _carregarUltimaPressao(),
    ]);
    await _carregarResumo();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _verificarPendencias();
      atualizarAlarmesNativos();
    });
  }

  Future<void> _verificarAgendamentoAtivo() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;
    try {
      final res = await supabase
          .from('agendamento_exames')
          .select()
          .eq('user_id', userId)
          .order('criado_em', ascending: false)
          .limit(1);

      if (res.isNotEmpty) {
        final agendamento = Map<String, dynamic>.from(res.first);
        DateTime dataAgendada = DateTime.parse(
          agendamento['data_agendada'].toString(),
        );
        DateTime hoje = DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
        );
        DateTime alvo = DateTime(
          dataAgendada.year,
          dataAgendada.month,
          dataAgendada.day,
        );
        int diferenca = alvo.difference(hoje).inDays;

        if (diferenca >= 0) {
          setState(() {
            agendamento['dias_restantes'] = diferenca;
            agendamento['data_obj'] = alvo;
            agendamentoAtivo = agendamento;
          });
        } else {
          setState(() => agendamentoAtivo = null);
        }
      }
    } catch (e) {
      debugPrint('Erro ao carregar agendamento: $e');
    }
  }

  void _abrirChecklistExames() {
    if (agendamentoAtivo == null) return;

    bool cienteJejum = agendamentoAtivo!['ciente_jejum'] ?? false;
    bool cienteTreino = agendamentoAtivo!['ciente_treino'] ?? false;
    bool cienteProstata = agendamentoAtivo!['ciente_prostata'] ?? false;
    bool cienteFigado = agendamentoAtivo!['ciente_figado'] ?? false;
    bool cienteHorario = agendamentoAtivo!['ciente_horario'] ?? false;
    bool cienteFidelidade = agendamentoAtivo!['ciente_fidelidade'] ?? false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateSheet) {
            return SafeArea(
              child: Container(
                height: MediaQuery.of(context).size.height * 0.88,
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.rule_folder_rounded,
                          color: AppColors.warning,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            t.exames.checklist_titulo,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t.exames.checklist_subtitulo,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                    const Divider(height: 24),
                    Expanded(
                      child: ListView(
                        children: [
                          CheckboxListTile(
                            activeColor: AppColors.success,
                            checkColor: AppColors.primaryDarkText,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              t.exames.item1_tit,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              t.exames.item1_desc,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            value: cienteJejum,
                            onChanged: (val) =>
                                setStateSheet(() => cienteJejum = val!),
                          ),
                          CheckboxListTile(
                            activeColor: AppColors.success,
                            checkColor: AppColors.primaryDarkText,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              t.exames.item2_tit,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              t.exames.item2_desc,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            value: cienteTreino,
                            onChanged: (val) =>
                                setStateSheet(() => cienteTreino = val!),
                          ),
                          CheckboxListTile(
                            activeColor: AppColors.success,
                            checkColor: AppColors.primaryDarkText,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              ehFeminino
                                  ? t.exames.item3_tit_fem
                                  : t.exames.item3_tit,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              ehFeminino
                                  ? t.exames.item3_desc_fem
                                  : t.exames.item3_desc,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            value: cienteProstata,
                            onChanged: (val) =>
                                setStateSheet(() => cienteProstata = val!),
                          ),
                          CheckboxListTile(
                            activeColor: AppColors.success,
                            checkColor: AppColors.primaryDarkText,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              t.exames.item4_tit,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              t.exames.item4_desc,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            value: cienteFigado,
                            onChanged: (val) =>
                                setStateSheet(() => cienteFigado = val!),
                          ),
                          CheckboxListTile(
                            activeColor: AppColors.success,
                            checkColor: AppColors.primaryDarkText,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              t.exames.item5_tit,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              t.exames.item5_desc,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            value: cienteHorario,
                            onChanged: (val) =>
                                setStateSheet(() => cienteHorario = val!),
                          ),
                          CheckboxListTile(
                            activeColor: AppColors.success,
                            checkColor: AppColors.primaryDarkText,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              t.exames.item6_tit,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              t.exames.item6_desc,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            value: cienteFidelidade,
                            onChanged: (val) =>
                                setStateSheet(() => cienteFidelidade = val!),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () async {
                        try {
                          await supabase
                              .from('agendamento_exames')
                              .update({
                                'ciente_jejum': cienteJejum,
                                'ciente_treino': cienteTreino,
                                'ciente_prostata': cienteProstata,
                                'ciente_figado': cienteFigado,
                                'ciente_horario': cienteHorario,
                                'ciente_fidelidade': cienteFidelidade,
                              })
                              .eq('id', agendamentoAtivo!['id']);

                          if (mounted) {
                            Navigator.pop(context);
                            _verificarAgendamentoAtivo();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Protocolo guardado com sucesso!',
                                ),
                                backgroundColor: AppColors.success,
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Erro: $e'),
                              backgroundColor: AppColors.error,
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.verified_rounded),
                      label: Text(t.exames.btn_confirmar),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                        foregroundColor: AppColors.primaryDarkText,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _carregarDoCache(SharedPreferences prefs) {
    final cacheProximas = prefs.getString('cache_proximas_doses');
    final cacheUltimas = prefs.getString('cache_ultimas_doses');

    if (mounted) {
      setState(() {
        proximasDoses = cacheProximas != null ? jsonDecode(cacheProximas) : [];
        ultimasDoses = cacheUltimas != null ? jsonDecode(cacheUltimas) : [];
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Modo Offline: A mostrar dados guardados no aparelho.'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _carregarResumo() async {
    setState(() => carregando = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final conectividade = await Connectivity().checkConnectivity();

      bool semInternet = false;
      semInternet = (conectividade as List).contains(ConnectivityResult.none);

      if (semInternet) {
        _carregarDoCache(prefs);
        if (mounted) setState(() => carregando = false);
        return;
      }

      final respProxima = await supabase
          .from('cronograma')
          .select('*, medicamentos(nome)')
          .eq('status_aplicado', false)
          .order('data_aplicacao', ascending: true)
          .timeout(const Duration(seconds: 5));

      final respUltima = await supabase
          .from('cronograma')
          .select('*, medicamentos(nome)')
          .eq('status_aplicado', true)
          .order('data_aplicacao', ascending: false)
          .timeout(const Duration(seconds: 5));

      List<dynamic> proximasFiltradas = [];
      Set<String> medicamentosProximosVistos = {};
      for (var dose in respProxima) {
        String idMed = dose['medicamento_id'].toString();
        if (!medicamentosProximosVistos.contains(idMed)) {
          proximasFiltradas.add(dose);
          medicamentosProximosVistos.add(idMed);
        }
      }

      List<dynamic> ultimasFiltradas = [];
      Set<String> medicamentosUltimosVistos = {};
      for (var dose in respUltima) {
        String idMed = dose['medicamento_id'].toString();
        if (!medicamentosUltimosVistos.contains(idMed)) {
          ultimasFiltradas.add(dose);
          medicamentosUltimosVistos.add(idMed);
        }
      }

      await prefs.setString(
        'cache_proximas_doses',
        jsonEncode(proximasFiltradas),
      );
      await prefs.setString(
        'cache_ultimas_doses',
        jsonEncode(ultimasFiltradas),
      );

      if (mounted) {
        setState(() {
          proximasDoses = proximasFiltradas;
          ultimasDoses = ultimasFiltradas;
        });
      }
    } catch (e) {
      debugPrint('Falha na rede ou limite de tempo atingido: $e');
      final prefs = await SharedPreferences.getInstance();
      _carregarDoCache(prefs);
    }

    if (mounted) {
      setState(() => carregando = false);
    }
  }

  Future<void> _verificarPendencias() async {
    final usuarioId = supabase.auth.currentUser?.id;
    if (usuarioId == null) return;

    try {
      final respostaTermos = await supabase
          .from('aceites_termos')
          .select()
          .eq('user_id', usuarioId);
      if (respostaTermos.isEmpty) {
        if (mounted) {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const GuiaFaqEcra(obrigatorio: true),
            ),
          );
        }
      }

      if (!mounted) return;
      final perfil = await supabase
          .from('perfis')
          .select()
          .eq('id', usuarioId)
          .maybeSingle();

      if (perfil == null ||
          perfil['genero'] == null ||
          perfil['data_nascimento'] == null) {
        if (mounted) {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PerfilEcra(obrigatorio: true),
            ),
          );
          _calcularExames();
        }
      }
    } catch (e) {
      debugPrint('Erro ao verificar pendências: $e');
    }
  }

  void _pedirPermissaoNotificacoes() async {
    if (kIsWeb) return;
    final androidPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin != null) {
      await androidPlugin.requestNotificationsPermission();
      await androidPlugin.requestExactAlarmsPermission();
    }
  }

  Future<void> _calcularExames() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    try {
      final perfil = await supabase
          .from('perfis')
          .select()
          .eq('id', userId)
          .maybeSingle();

      String genero = perfil != null && perfil['genero'] != null
          ? perfil['genero']
          : 'Masculino';
      ehFeminino = genero == 'Feminino';

      int idade = 30;
      if (perfil != null && perfil['data_nascimento'] != null) {
        DateTime nascimento = DateTime.parse(perfil['data_nascimento']);
        idade = DateTime.now().year - nascimento.year;
      }

      final double? pesoKg = perfil != null && perfil['peso'] != null
          ? double.tryParse(perfil['peso'].toString())
          : null;

      final tratamentos = await supabase
          .from('medicamentos')
          .select('nome, categoria_clinica, data_inicio')
          .order('data_inicio', ascending: false);

      final ativos = tratamentos
          .where((m) => !m['nome'].toString().startsWith('[Arquivado]'))
          .toList();

      if (ativos.isEmpty) {
        setState(() => exigeExames = false);
        return;
      }

      DateTime inicioMaisRecente = DateTime.parse(
        ativos.last['data_inicio'].toString(),
      );
      final List<String> nomesAtivos = [];

      for (var med in ativos) {
        DateTime dt = DateTime.parse(med['data_inicio'].toString());
        if (dt.isAfter(inicioMaisRecente)) inicioMaisRecente = dt;
        nomesAtivos.add(med['nome'].toString());
      }

      final List<String> oraisAtivas =
          (perfil != null && perfil['medicacoes_orais'] != null)
          ? perfil['medicacoes_orais']
                .toString()
                .split(RegExp(r'[,;\n]+'))
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList()
          : [];

      final inputClinico = PerfilClinicoInput(
        sexo: genero == 'Feminino'
            ? SexoBiologico.feminino
            : SexoBiologico.masculino,
        idade: idade,
        pesoKg: pesoKg,
        nomesMedicamentosAtivos: nomesAtivos,
        medicacoesOraisAtivas: oraisAtivas,
      );

      final recomendacoesBase = LabExamsEngine.gerarRecomendacoes(inputClinico);

      final historico = await supabase
          .from('historico_exames')
          .select()
          .eq('user_id', userId)
          .order('data_exame', ascending: false);

      // Mapeia a data mais recente em que cada exame foi realizado
      final Map<String, DateTime> ultimaColetaPorId = {};
      for (final reg in historico) {
        final dt = DateTime.tryParse(reg['data_exame'].toString());
        if (dt == null) continue;
        final feitos = reg['exames_realizados'];
        if (feitos is List) {
          for (final id in feitos) {
            final idStr = id.toString();
            if (!ultimaColetaPorId.containsKey(idStr)) {
              ultimaColetaPorId[idStr] = dt;
            }
          }
        }
      }

      final recomendacoes = LabExamsEngine.filtrarPendentes(
        recomendacoesBase,
        ultimaColetaPorId,
      );

      DateTime dataAlvo;
      if (historico.isEmpty) {
        dataAlvo = inicioMaisRecente.add(const Duration(days: 45));
      } else {
        DateTime ultimo = DateTime.parse(
          historico.first['data_exame'].toString(),
        );
        dataAlvo = ultimo.add(const Duration(days: 90)); // 3 meses depois
      }

      if (dataAlvo.isBefore(DateTime.now())) {
        dataAlvo = DateTime.now();
      }

      setState(() {
        exigeExames = true;
        proximaDataExame = dataAlvo;
        examesAgrupados = recomendacoes;
        listaExamesSugeridos = recomendacoes.values
            .expand((l) => l.map((e) => e.nome))
            .toList();

        DateTime hoje = DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
        );
        DateTime alvo = DateTime(dataAlvo.year, dataAlvo.month, dataAlvo.day);
        diasParaExame = alvo.difference(hoje).inDays;
      });
    } catch (e) {
      debugPrint('Erro no Cérebro Analítico: $e');
    }
  }

  Future<void> _registarExameFeito([List<String>? idsRealizados]) async {
    try {
      final userId = supabase.auth.currentUser!.id;
      await supabase.from('historico_exames').insert({
        'user_id': userId,
        'data_exame': DateTime.now().toIso8601String().split('T')[0],
        'categoria_alvo': 'Painel Automático',
        'exames_realizados': idsRealizados ?? [],
      });

      Navigator.pop(context);
      _calcularExames();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Exames registados! Nova janela de manutenção agendada.',
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> _agendarExameFuturo() async {
    final dataEscolhida = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 3)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 150)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            onPrimary: AppColors.primaryDarkText,
            surface: AppColors.surface,
            onSurface: AppColors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );

    if (dataEscolhida == null) return;

    setState(() => carregando = true);
    try {
      final userId = supabase.auth.currentUser!.id;

      await supabase.from('agendamento_exames').insert({
        'user_id': userId,
        'data_agendada': dataEscolhida.toIso8601String().split('T')[0],
      });

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Coleta agendada! O seu protocolo de preparação foi ativado.',
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 4),
          ),
        );
        _arranqueSeguro();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao agendar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
    if (mounted) setState(() => carregando = false);
  }

  Future<void> _abrirPainelExames() async {
    await _calcularExames();
    if (!mounted) return;
    final titulosSecao = {
      SecaoExame.laboratoriais: (
        t.exames.sec_laboratoriais,
        Icons.science_rounded,
      ),
      SecaoExame.especificosProtocolo: (
        t.exames.sec_protocolo,
        Icons.vaccines_rounded,
      ),
      SecaoExame.perfilPonderal: (
        t.exames.sec_ponderal,
        Icons.monitor_weight_rounded,
      ),
      SecaoExame.cardiologicos: (
        t.exames.sec_cardiologicos,
        Icons.favorite_rounded,
      ),
      SecaoExame.imagemRastreamento: (
        t.exames.sec_imagem,
        Icons.medical_information_rounded,
      ),
    };

    final Set<SecaoExame> secoesSelecionadas = SecaoExame.values
        .where((s) => (examesAgrupados[s] ?? []).isNotEmpty)
        .toSet();

    Map<SecaoExame, List<ExameSugerido>> filtrarSelecionados() {
      return {
        for (final s in SecaoExame.values)
          if (secoesSelecionadas.contains(s)) s: examesAgrupados[s] ?? [],
      };
    }

    Future<void> enviarPorEmail() async {
      if (secoesSelecionadas.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(t.exames.msg_selecione_bloco),
            backgroundColor: AppColors.warning,
          ),
        );
        return;
      }
      final emailUsuario = supabase.auth.currentUser?.email ?? '';
      final corpo = LabExamsEngine.gerarTextoParaMedico(filtrarSelecionados());
      final Uri emailUri = Uri(
        scheme: 'mailto',
        path: emailUsuario,
        query:
            'subject=${Uri.encodeComponent(t.exames.email_assunto)}&body=${Uri.encodeComponent(corpo)}',
      );
      if (!await launchUrl(emailUri, mode: LaunchMode.externalApplication)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Não foi possível abrir o aplicativo de e-mail.'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateSheet) {
            return SafeArea(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.90,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.biotech_rounded,
                            color: AppColors.primary,
                            size: 26,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              t.exames.painel_titulo,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.copy_rounded,
                              color: AppColors.primary,
                            ),
                            tooltip: t.exames.btn_copiar_medico,
                            onPressed: () {
                              if (secoesSelecionadas.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(t.exames.msg_selecione_bloco),
                                    backgroundColor: AppColors.warning,
                                  ),
                                );
                                return;
                              }
                              final texto = LabExamsEngine.gerarTextoParaMedico(
                                filtrarSelecionados(),
                              );
                              Clipboard.setData(ClipboardData(text: texto));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(t.exames.msg_copiado),
                                  backgroundColor: AppColors.success,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        t.exames.painel_subtitulo,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: ListView(
                          children: [
                            ...SecaoExame.values.map((secao) {
                              final itens = examesAgrupados[secao] ?? [];
                              if (itens.isEmpty) return const SizedBox.shrink();
                              final info = titulosSecao[secao]!;
                              final bool selecionado = secoesSelecionadas
                                  .contains(secao);
                              return Card(
                                color: AppColors.surfaceInner,
                                margin: const EdgeInsets.only(bottom: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: BorderSide(
                                    color: selecionado
                                        ? AppColors.borderHighlight
                                        : AppColors.border,
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Theme(
                                  data: Theme.of(
                                    context,
                                  ).copyWith(dividerColor: Colors.transparent),
                                  child: ExpansionTile(
                                    initiallyExpanded: false,
                                    leading: Checkbox(
                                      value: selecionado,
                                      activeColor: AppColors.primary,
                                      checkColor: AppColors.primaryDarkText,
                                      onChanged: (val) {
                                        setStateSheet(() {
                                          if (val == true) {
                                            secoesSelecionadas.add(secao);
                                          } else {
                                            secoesSelecionadas.remove(secao);
                                          }
                                        });
                                      },
                                    ),
                                    title: Row(
                                      children: [
                                        Icon(
                                          info.$2,
                                          color: AppColors.primary,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            '${info.$1} (${itens.length})',
                                            style: const TextStyle(
                                              fontSize: 14.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    children: itens.map((ex) {
                                      return Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                          16,
                                          4,
                                          16,
                                          10,
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.only(top: 2),
                                              child: Icon(
                                                Icons
                                                    .check_circle_outline_rounded,
                                                color: AppColors.success,
                                                size: 18,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    ex.nome,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 13.5,
                                                      color:
                                                          AppColors.textPrimary,
                                                    ),
                                                  ),
                                                  if (ex
                                                      .interferencias
                                                      .isNotEmpty)
                                                    ...ex.interferencias.map(
                                                      (inf) => Container(
                                                        margin:
                                                            const EdgeInsets.only(
                                                              top: 6,
                                                            ),
                                                        padding:
                                                            const EdgeInsets.all(
                                                              8,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color: AppColors
                                                              .warningBg,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                          border: Border.all(
                                                            color: AppColors
                                                                .warning
                                                                .withValues(
                                                                  alpha: 0.45,
                                                                ),
                                                          ),
                                                        ),
                                                        child: Text(
                                                          '⚠️ ${inf.titulo}: ${inf.mensagem}',
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 11.5,
                                                                color: AppColors
                                                                    .warning,
                                                                height: 1.35,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              );
                            }),
                            Container(
                              margin: const EdgeInsets.only(top: 4, bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.warningBg,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.warning.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ),
                              child: Text(
                                t.exames.aviso_clinico,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: AppColors.warning,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: enviarPorEmail,
                        icon: const Icon(Icons.email_outlined),
                        label: Text(t.exames.btn_enviar_email),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: _agendarExameFuturo,
                        icon: const Icon(Icons.edit_calendar_rounded, size: 20),
                        label: Text(t.exames.btn_agendar),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () {
                          final idsFeitos = filtrarSelecionados().values
                              .expand((l) => l.map((e) => e.id))
                              .toList();
                          _registarExameFeito(idsFeitos);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.success,
                          side: BorderSide(
                            color: AppColors.success.withValues(alpha: 0.6),
                          ),
                        ),
                        icon: const Icon(
                          Icons.check_circle_outline_rounded,
                          size: 20,
                        ),
                        label: Text(t.exames.btn_ja_fiz),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _formatarData(String dataIso) {
    final partes = dataIso.split('-');
    return '${partes[2]}/${partes[1]}/${partes[0]}';
  }

  Widget _buildCardExames() {
    const corCiano = Color(0xFF06B6D4);
    return Card(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: agendamentoAtivo != null
              ? corCiano.withValues(alpha: 0.45)
              : (diasParaExame <= 0
                    ? AppColors.error.withValues(alpha: 0.6)
                    : (diasParaExame <= 15
                          ? AppColors.warning.withValues(alpha: 0.6)
                          : AppColors.border)),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  agendamentoAtivo != null
                      ? Icons.event_available_rounded
                      : Icons.biotech_rounded,
                  color: agendamentoAtivo != null
                      ? corCiano
                      : (diasParaExame <= 0
                            ? AppColors.error
                            : (diasParaExame <= 15
                                  ? AppColors.warning
                                  : AppColors.success)),
                  size: 24,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    agendamentoAtivo != null
                        ? t.dashboard_alertas.coleta_agendada
                        : (diasParaExame <= 0
                              ? 'Exames Atrasados'
                              : (diasParaExame <= 15
                                    ? 'Exames Próximos'
                                    : 'Check-up de Biomarcadores')),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              agendamentoAtivo != null
                  ? t.dashboard_alertas.texto_exames(
                      dias: agendamentoAtivo!['dias_restantes'],
                      data:
                          '${(agendamentoAtivo!['data_obj'] as DateTime).day.toString().padLeft(2, '0')}/${(agendamentoAtivo!['data_obj'] as DateTime).month.toString().padLeft(2, '0')}',
                    )
                  : (diasParaExame <= 0
                        ? 'A sua janela ideal de exames de controle já começou! Veja o que solicitar ao seu médico.'
                        : 'Próxima coleta sugerida em $diasParaExame dias (${proximaDataExame!.day.toString().padLeft(2, '0')}/${proximaDataExame!.month.toString().padLeft(2, '0')}).'),
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _abrirPainelExames,
                child: Text(
                  agendamentoAtivo != null
                      ? t.dashboard_alertas.btn_ver_painel
                      : 'VER PAINEL SUGERIDO',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          t.dashboard.titulo,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            tooltip: 'Guia e Termos',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const GuiaFaqEcra()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Sair',
            onPressed: () => sairDaConta(context),
          ),
        ],
      ),
      body: SafeArea(
        child: carregando
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      t.dashboard.resumo_clinico,
                      style: AppTextStyles.pageTitle,
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (agendamentoAtivo != null &&
                                agendamentoAtivo!['dias_restantes'] <= 3)
                              Card(
                                color: AppColors.warningBg,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(
                                    color: AppColors.warning.withValues(
                                      alpha: 0.5,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                margin: const EdgeInsets.only(bottom: 16),
                                child: Padding(
                                  padding: const EdgeInsets.all(18.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.assignment_late_rounded,
                                            color: AppColors.warning,
                                            size: 24,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              agendamentoAtivo!['dias_restantes'] ==
                                                      0
                                                  ? 'A coleta de sangue é HOJE!'
                                                  : t.dashboard_alertas
                                                        .atencao_coleta(
                                                          dias:
                                                              agendamentoAtivo!['dias_restantes'],
                                                        ),
                                              style: const TextStyle(
                                                fontSize: 17,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.warning,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        t.dashboard_alertas.texto_protecao,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: AppColors.textSecondary,
                                          height: 1.4,
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton.icon(
                                          onPressed: _abrirChecklistExames,
                                          icon: const Icon(
                                            Icons.checklist_rounded,
                                          ),
                                          label: Text(
                                            t
                                                .dashboard_alertas
                                                .btn_abrir_checklist,
                                          ),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.warning,
                                            foregroundColor:
                                                AppColors.primaryDarkText,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            if (exigeExames &&
                                proximaDataExame != null &&
                                agendamentoAtivo == null &&
                                diasParaExame <= 15) ...[
                              _buildCardExames(),
                              const SizedBox(height: 16),
                            ],
                            Card(
                              color: AppColors.surfaceHighlight,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: const BorderSide(
                                  color: AppColors.borderHighlight,
                                  width: 1,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.notifications_active_rounded,
                                          color: AppColors.primary,
                                          size: 22,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          t.dashboard.proxima_aplicacao,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Divider(height: 24),
                                    if (proximasDoses.isNotEmpty) ...[
                                      ...proximasDoses.map(
                                        (dose) => Container(
                                          width: double.infinity,
                                          margin: const EdgeInsets.only(
                                            bottom: 12,
                                          ),
                                          padding: const EdgeInsets.all(14),
                                          decoration: BoxDecoration(
                                            color: AppColors.surfaceInner,
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            border: Border.all(
                                              color: AppColors.border,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                dose['medicamentos'] != null
                                                    ? dose['medicamentos']['nome']
                                                          .toString()
                                                          .replaceAll(
                                                            '[Arquivado] ',
                                                            '',
                                                          )
                                                          .replaceAll(
                                                            '[Oculto] ',
                                                            '',
                                                          )
                                                    : 'Medicamento indisponível',
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.textPrimary,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                '${t.dashboard_alertas.label_data}${_formatarData(dose['data_aplicacao'])}',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color:
                                                      AppColors.textSecondary,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                '${t.dashboard_alertas.label_local}${dose['local_aplicacao']}',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color:
                                                      AppColors.textSecondary,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              _formatarTextoDose(
                                                '${t.dashboard_alertas.label_dose}${dose['dose_ajustada']}',
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ] else
                                      const Text(
                                        'Nenhuma aplicação futura agendada.',
                                        style: TextStyle(
                                          color: AppColors.textMuted,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Card(
                              color: AppColors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: const BorderSide(
                                  color: AppColors.border,
                                  width: 1,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.check_circle_rounded,
                                          color: AppColors.success,
                                          size: 22,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          t.dashboard.ultima_aplicacao,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Divider(height: 24),
                                    Builder(
                                      builder: (context) {
                                        final ultimasAtivas = ultimasDoses
                                            .where((dose) {
                                              final nome =
                                                  dose['medicamentos'] != null
                                                  ? dose['medicamentos']['nome']
                                                        .toString()
                                                  : '';
                                              return !nome.startsWith(
                                                    '[Arquivado]',
                                                  ) &&
                                                  !nome.startsWith('[Oculto]');
                                            })
                                            .toList();

                                        if (ultimasAtivas.isEmpty) {
                                          return Text(
                                            t.dashboard.nenhum_historico,
                                            style: const TextStyle(
                                              color: AppColors.textMuted,
                                            ),
                                          );
                                        }

                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: ultimasAtivas
                                              .map(
                                                (dose) => Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        bottom: 10.0,
                                                      ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                              top: 2,
                                                            ),
                                                        child: Icon(
                                                          Icons.check_rounded,
                                                          color:
                                                              AppColors.success,
                                                          size: 16,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              dose['medicamentos'] !=
                                                                      null
                                                                  ? dose['medicamentos']['nome']
                                                                        .toString()
                                                                  : 'Medicamento indisponível',
                                                              style: const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: AppColors
                                                                    .textPrimary,
                                                              ),
                                                            ),
                                                            Text(
                                                              '${t.dashboard_alertas.label_data}${_formatarData(dose['data_aplicacao'])}',
                                                              style: const TextStyle(
                                                                fontSize: 13,
                                                                color: AppColors
                                                                    .textSecondary,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (exigeExames &&
                                proximaDataExame != null &&
                                (agendamentoAtivo != null ||
                                    diasParaExame > 15)) ...[
                              const SizedBox(height: 12),
                              _buildCardExames(),
                            ],
                            const SizedBox(height: 12),
                            Card(
                              color: AppColors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: AppColors.success.withValues(
                                    alpha: 0.45,
                                  ),
                                ),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 8,
                                ),
                                leading: CircleAvatar(
                                  backgroundColor: AppColors.success.withValues(
                                    alpha: 0.14,
                                  ),
                                  child: const Icon(
                                    Icons.analytics_rounded,
                                    color: AppColors.success,
                                  ),
                                ),
                                title: Text(
                                  t.evolucao.titulo,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                subtitle: Text(
                                  t.evolucao.card_subtitulo,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppColors.success,
                                ),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const EvolucaoClinicaEcra(),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Builder(
                              builder: (context) {
                                Color corCard = AppColors.primary;
                                String subtitulo = t.pressao.card_subtitulo;

                                if (ultimaPressao != null) {
                                  final pas =
                                      ultimaPressao!['sistolica'] as int;
                                  final pad =
                                      ultimaPressao!['diastolica'] as int;
                                  final bpm = ultimaPressao!['bpm'];
                                  final dt = DateTime.tryParse(
                                    ultimaPressao!['data_hora'].toString(),
                                  )?.toLocal();
                                  final dataStr = dt != null
                                      ? '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}'
                                      : '';
                                  final bpmStr = bpm != null
                                      ? ' • $bpm bpm'
                                      : '';

                                  if (pas >= 140 || pad >= 90) {
                                    corCard = AppColors.error;
                                  } else if (pas >= 120 || pad >= 80) {
                                    corCard = AppColors.warning;
                                  } else {
                                    corCard = AppColors.success;
                                  }
                                  subtitulo = t.pressao.ultima_medicao(
                                    pas: pas,
                                    pad: pad,
                                    bpm: bpmStr,
                                    data: dataStr,
                                  );
                                }

                                return Card(
                                  color: AppColors.surface,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    side: BorderSide(
                                      color: corCard.withValues(alpha: 0.5),
                                    ),
                                  ),
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                      vertical: 8,
                                    ),
                                    leading: CircleAvatar(
                                      backgroundColor: corCard.withValues(
                                        alpha: 0.14,
                                      ),
                                      child: Icon(
                                        Icons.monitor_heart_rounded,
                                        color: corCard,
                                      ),
                                    ),
                                    title: Text(
                                      t.pressao.titulo,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    subtitle: Text(
                                      subtitulo,
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    trailing: Icon(
                                      Icons.chevron_right_rounded,
                                      color: corCard,
                                    ),
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const PressaoArterialEcra(),
                                      ),
                                    ).then((_) => _carregarUltimaPressao()),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            Card(
                              color: AppColors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: const Color(0xFF8B5CF6)
                                      .withValues(alpha: 0.5),
                                ),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 8,
                                ),
                                leading: CircleAvatar(
                                  backgroundColor: const Color(0xFF8B5CF6)
                                      .withValues(alpha: 0.16),
                                  child: const Icon(
                                    Icons.menu_book_rounded,
                                    color: Color(0xFFA78BFA),
                                  ),
                                ),
                                title: const Text(
                                  'PeptideDB BR',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                subtitle: Text(
                                  t.dashboard.peptidedb_subtitulo,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                  color: Color(0xFFA78BFA),
                                ),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const PeptideDbBaseEcra(),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

// ==========================================================
// BANCO DE MEDICAMENTOS (SetupEcra)
// ==========================================================
class SetupEcra extends StatefulWidget {
  const SetupEcra({super.key});
  @override
  State<SetupEcra> createState() => _SetupEcraState();
}

class _SetupEcraState extends State<SetupEcra> {
  final supabase = Supabase.instance.client;
  int _qtdMedicamentosAtivos = 0;
  String _medicacoesOrais = '';

  @override
  void initState() {
    super.initState();
    _carregarMedicacoesOrais();
  }

  Future<void> _carregarMedicacoesOrais() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;
    try {
      final res = await supabase
          .from('perfis')
          .select('medicacoes_orais')
          .eq('id', userId)
          .maybeSingle();
      if (mounted) {
        setState(() {
          _medicacoesOrais = (res?['medicacoes_orais'] ?? '').toString().trim();
        });
      }
    } catch (e) {
      debugPrint('Erro ao carregar medicações orais: $e');
    }
  }

  Future<void> _abrirEditorOrais() async {
    final ctrl = TextEditingController(text: _medicacoesOrais);
    bool salvando = false;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setStateModal) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.medication_rounded,
                          color: AppColors.primary,
                          size: 24,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            t.interferencias.orais_perfil_label,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () {
                            FocusScope.of(ctx).unfocus();
                            Navigator.pop(ctx);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: ctrl,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: t.interferencias.orais_perfil_hint,
                        helperText: t.interferencias.orais_perfil_helper,
                        helperMaxLines: 2,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    salvando
                        ? const Center(child: CircularProgressIndicator())
                        : ElevatedButton.icon(
                            onPressed: () async {
                              final userId = supabase.auth.currentUser?.id;
                              if (userId == null) return;
                              setStateModal(() => salvando = true);
                              try {
                                final texto = ctrl.text.trim();
                                await supabase
                                    .from('perfis')
                                    .update({'medicacoes_orais': texto})
                                    .eq('id', userId);
                                if (mounted) {
                                  setState(() => _medicacoesOrais = texto);
                                }
                                if (ctx.mounted) Navigator.pop(ctx);
                              } catch (e) {
                                setStateModal(() => salvando = false);
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Erro ao salvar: $e'),
                                      backgroundColor: AppColors.error,
                                    ),
                                  );
                                }
                              }
                            },
                            icon: const Icon(Icons.save_rounded),
                            label: Text(t.evolucao.btn_salvar),
                          ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    Future.delayed(const Duration(milliseconds: 400), ctrl.dispose);
  }

  Widget _formatarTextoDose(String textoOriginal) {
    final spans = <TextSpan>[];
    final regex = RegExp(r'([\d,.]+\s*UI)|(\([^)]+\))');
    int lastMatchEnd = 0;

    for (final match in regex.allMatches(textoOriginal)) {
      final matchString = match.group(0)!;

      if (match.start > lastMatchEnd) {
        spans.add(
          TextSpan(text: textoOriginal.substring(lastMatchEnd, match.start)),
        );
      }

      if (matchString.contains('UI')) {
        spans.add(
          TextSpan(
            text: matchString,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: AppColors.primary,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        );
      } else if (matchString.startsWith('(')) {
        spans.add(
          TextSpan(
            text: matchString,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.success,
            ),
          ),
        );
      }
      lastMatchEnd = match.end;
    }

    if (lastMatchEnd < textoOriginal.length) {
      spans.add(TextSpan(text: textoOriginal.substring(lastMatchEnd)));
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        children: spans,
      ),
    );
  }

  Future<List<dynamic>> obterMedicamentos() async {
    final prefs = await SharedPreferences.getInstance();

    try {
      final conectividade = await Connectivity().checkConnectivity();
      bool semInternet = false;
      semInternet = (conectividade as List).contains(ConnectivityResult.none);

      if (semInternet) {
        final cache = prefs.getString('cache_medicamentos');
        if (cache != null) return jsonDecode(cache);
        return [];
      }

      final List<dynamic> res = await supabase
          .from('medicamentos')
          .select()
          .order('criado_em')
          .timeout(const Duration(seconds: 5));

      final listaFiltrada = res
          .where(
            (m) =>
                !m['nome'].toString().startsWith('[Oculto]') &&
                !m['nome'].toString().startsWith('[Arquivado]'),
          )
          .toList();

      _qtdMedicamentosAtivos = listaFiltrada.length;
      await prefs.setString('cache_medicamentos', jsonEncode(listaFiltrada));

      return listaFiltrada;
    } catch (e) {
      final cache = prefs.getString('cache_medicamentos');
      if (cache != null) return jsonDecode(cache);
      return [];
    }
  }

  Future<void> _deletarMedicamento(dynamic id) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'Excluir Medicamento',
          style: TextStyle(color: Colors.red),
        ),
        content: const Text(
          'Tem a certeza que deseja excluir este medicamento e todo o seu cronograma?\n\nEsta ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Excluir', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      await supabase.from('cronograma').delete().eq('medicamento_id', id);
      await supabase.from('medicamentos').delete().eq('id', id);
      await atualizarAlarmesNativos();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Medicamento excluído com sucesso!'),
            backgroundColor: Colors.green,
          ),
        );
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao excluir: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          t.setup.titulo, // 👇 Traduzido
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          if (!SubscriptionService.instance.isPro &&
              _qtdMedicamentosAtivos >= SubscriptionService.freeMaxActiveMeds) {
            await showSoftPaywallModal(
              context,
              title: t.pro.features.unlimitedMeds,
              description: t.pro.subtitle,
              icon: Icons.medication_outlined,
            );
            return;
          }
          if (!context.mounted) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FormularioMedicamentoEcra(),
            ),
          ).then((_) => setState(() {}));
        },
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.primaryDarkText,
        elevation: 0,
        icon: const Icon(Icons.add_rounded),
        label: Text(
          t.setup.btn_novo,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: obterMedicamentos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }
          final medicamentos = snapshot.data ?? [];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (medicamentos.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Center(
                    child: Text(
                      t.setup.nenhum_medicamento,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                )
              else
                ...medicamentos.map((med) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CronogramaEcra(medicamento: med),
                      ),
                    ),
                    child: Card(
                      color: AppColors.surface,
                      margin: const EdgeInsets.only(bottom: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: AppColors.border),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    med['nome'],
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit_outlined,
                                        color: AppColors.warning,
                                        size: 20,
                                      ),
                                      onPressed: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              FormularioMedicamentoEcra(
                                                medicamentoEditado: med,
                                              ),
                                        ),
                                      ).then((_) => setState(() {})),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                        color: AppColors.error,
                                        size: 20,
                                      ),
                                      onPressed: () =>
                                          _deletarMedicamento(med['id']),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceInner,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (med['detalhes_dose'] != null &&
                                      med['detalhes_dose']
                                          .toString()
                                          .isNotEmpty)
                                    _formatarTextoDose(
                                      'Dose: ${med['detalhes_dose']}',
                                    )
                                  else if (med['dose_semanal'] != null &&
                                      med['dose_semanal'] > 0)
                                    Text(
                                      'Dose Semanal: ${med['dose_semanal']} ${med['unidade_dose'] ?? 'mg'}',
                                      style: const TextStyle(
                                        color: AppColors.success,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.schedule_rounded,
                                      size: 16,
                                      color: AppColors.textMuted,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      (med['tipo_frequencia'] ==
                                                  'dias_semana' &&
                                              med['dias_semana'] != null &&
                                              med['dias_semana']
                                                  .toString()
                                                  .isNotEmpty)
                                          ? '${t.formulario.freq_dias_semana}: ${med['dias_semana'].toString().split(',').map((d) => t.formulario.dias_semana[d.toString()]!).join(', ')}'
                                          : t.complementos.intervalo_cada(
                                              dias: med['intervalo_dias'] ?? 1,
                                            ),
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppColors.textMuted,
                                  size: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

              const SizedBox(height: 8),
              Card(
                color: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: AppColors.primary.withValues(alpha: 0.4),
                    width: 1,
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary.withValues(alpha: 0.14),
                    child: const Icon(
                      Icons.medication_rounded,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(
                    t.interferencias.orais_perfil_label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      _medicacoesOrais.isNotEmpty
                          ? _medicacoesOrais
                          : t.interferencias.orais_perfil_helper,
                      style: TextStyle(
                        fontSize: 13,
                        color: _medicacoesOrais.isNotEmpty
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontWeight: _medicacoesOrais.isNotEmpty
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                  trailing: const Icon(
                    Icons.edit_outlined,
                    size: 20,
                    color: AppColors.warning,
                  ),
                  onTap: _abrirEditorOrais,
                ),
              ),

              const SizedBox(height: 24),
              const Divider(thickness: 2),
              const SizedBox(height: 24),

              Card(
                color: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: const Color(0xFF06B6D4).withValues(alpha: 0.45),
                    width: 1,
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF06B6D4)
                        .withValues(alpha: 0.14),
                    child: const Icon(
                      Icons.auto_graph_rounded,
                      color: Color(0xFF22D3EE),
                    ),
                  ),
                  title: Text(
                    t.setup.simulador_titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    t.setup.simulador_subtitulo,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: Color(0xFF22D3EE),
                  ),
                  onTap: () async {
                    if (!SubscriptionService.instance.isPro) {
                      await showSoftPaywallModal(
                        context,
                        title: t.pro.features.simulator,
                        description: t.pro.subtitle,
                        icon: Icons.auto_graph_rounded,
                      );
                      return;
                    }
                    if (!context.mounted) return;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SimuladorCiclosEcra(),
                      ),
                    );
                  },
                ),
              ),
              Card(
                color: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: AppColors.primary.withValues(alpha: 0.45),
                    width: 1,
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary.withValues(alpha: 0.14),
                    child: const Icon(
                      Icons.event_note_rounded,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(
                    t.cyclePlanner.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    t.cyclePlanner.subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: AppColors.primary,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CyclePlannerScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 64),
            ],
          );
        },
      ),
    );
  }
}

class FormularioMedicamentoEcra extends StatefulWidget {
  final Map<String, dynamic>? medicamentoEditado;
  const FormularioMedicamentoEcra({super.key, this.medicamentoEditado});

  @override
  State<FormularioMedicamentoEcra> createState() =>
      _FormularioMedicamentoEcraState();
}

class _FormularioMedicamentoEcraState extends State<FormularioMedicamentoEcra> {
  final _formKey = GlobalKey<FormState>();
  final supabase = Supabase.instance.client;
  bool carregando = false;

  List<dynamic> listaCatalogo = [];
  String? nomeSelecionado;
  bool modoNovoMedicamento = true;
  bool modoEdicao = false;

  bool _isMix = false;
  List<dynamic> medicamentosBaseMix = [];

  String tipoFrequencia = 'intervalo';
  List<int> diasSemanaSelecionados = [];

  final nomeCtrl = TextEditingController();
  final ampolasCtrl = TextEditingController();
  final volumeCtrl = TextEditingController();
  final concentracaoCtrl = TextEditingController();
  final doseCtrl = TextEditingController();
  final intervaloCtrl = TextEditingController();

  String? categoriaSelecionada;
  String? unidadeSelecionada;
  int? seringaSelecionada;

  String? regiaoSelecionada;
  List<String> regioesSelecionadasList = [];

  DateTime dataInicio = DateTime.now();
  TimeOfDay horaInicio = const TimeOfDay(hour: 8, minute: 0);

  String textoDetalhesDose = '';
  double calcVolumeMl = 0.0;

  String _obterRecomendacaoSeringa(double volMl) {
    if (volMl <= 0) return '';
    if (volMl <= 0.3) return 'Seringa recomendada: Insulina 0,3 mL (30 UI)';
    if (volMl <= 0.5) return 'Seringa recomendada: Insulina 0,5 mL (50 UI)';
    if (volMl < 1.0) return 'Seringa recomendada: Insulina 1,0 mL (100 UI)';
    if (volMl <= 3.0) return 'Seringa recomendada: 3 mL (Via IM obrigatória)';
    return 'Seringa recomendada: 5 mL (Via IM obrigatória — avalie fracionar o volume)';
  }

  @override
  void initState() {
    super.initState();
    _carregarCatalogo();

    if (widget.medicamentoEditado != null) {
      modoEdicao = true;
      modoNovoMedicamento = true;
      nomeCtrl.text = widget.medicamentoEditado!['nome'];
      ampolasCtrl.text = widget.medicamentoEditado!['quantidade_ampolas']
          .toString();
      volumeCtrl.text = widget.medicamentoEditado!['volume_frasco_ml']
          .toString();
      concentracaoCtrl.text = widget.medicamentoEditado!['concentracao_mg_ml']
          .toString();
      doseCtrl.text = widget.medicamentoEditado!['dose_semanal'].toString();
      intervaloCtrl.text = widget.medicamentoEditado!['intervalo_dias']
          .toString();

      if (widget.medicamentoEditado!['tipo_frequencia'] != null) {
        tipoFrequencia = widget.medicamentoEditado!['tipo_frequencia'];
      }
      if (widget.medicamentoEditado!['dias_semana'] != null &&
          widget.medicamentoEditado!['dias_semana'].toString().isNotEmpty) {
        diasSemanaSelecionados = widget.medicamentoEditado!['dias_semana']
            .toString()
            .split(',')
            .map((e) => int.parse(e))
            .toList();
      }

      unidadeSelecionada = widget.medicamentoEditado!['unidade_dose'];
      seringaSelecionada = widget.medicamentoEditado!['seringa_ui'];

      if (widget.medicamentoEditado!['regiao_rodizio'] != null) {
        regiaoSelecionada = widget.medicamentoEditado!['regiao_rodizio'];
        regioesSelecionadasList = regiaoSelecionada!.split(', ');
      }

      dataInicio =
          DateTime.tryParse(widget.medicamentoEditado!['data_inicio']) ??
          DateTime.now();

      if (widget.medicamentoEditado!['hora_aplicacao'] != null) {
        final partesHora = widget.medicamentoEditado!['hora_aplicacao']
            .toString()
            .split(':');
        horaInicio = TimeOfDay(
          hour: int.parse(partesHora[0]),
          minute: int.parse(partesHora[1]),
        );
      }

      if (widget.medicamentoEditado!['detalhes_dose'] != null) {
        textoDetalhesDose = widget.medicamentoEditado!['detalhes_dose'];
      }

      categoriaSelecionada = widget.medicamentoEditado!['categoria_clinica'];

      if (nomeCtrl.text.startsWith('Mix:')) _isMix = true;
    }

    doseCtrl.addListener(_recalcularEquivalencia);
    concentracaoCtrl.addListener(_recalcularEquivalencia);
    intervaloCtrl.addListener(_recalcularEquivalencia);

    if (modoEdicao && !_isMix) {
      _recalcularEquivalencia();
    }
  }

  @override
  void dispose() {
    doseCtrl.dispose();
    concentracaoCtrl.dispose();
    intervaloCtrl.dispose();
    super.dispose();
  }

  Future<void> _carregarCatalogo() async {
    try {
      final resposta = await supabase.rpc('obter_nomes_unicos');
      List<dynamic> listaProcessada = [];

      for (var item in resposta) {
        String nomeReal = item['nome'].toString();

        if (nomeReal.startsWith('Mix') || nomeReal.startsWith('[Arquivado]')) {
          continue;
        }

        if (nomeReal.startsWith('[Oculto] ')) {
          nomeReal = nomeReal.replaceFirst('[Oculto] ', '');
          item['nome'] = nomeReal;
        }

        if (!listaProcessada.any(
          (e) => e['nome'].toString().toLowerCase() == nomeReal.toLowerCase(),
        )) {
          listaProcessada.add(Map<String, dynamic>.from(item));
        }
      }

      setState(() {
        listaCatalogo = listaProcessada;
        listaCatalogo.sort(
          (a, b) => a['nome'].toString().toLowerCase().compareTo(
            b['nome'].toString().toLowerCase(),
          ),
        );

        if (listaCatalogo.isNotEmpty && !modoEdicao) {
          modoNovoMedicamento = false;
        }
      });
    } catch (e) {
      debugPrint('Erro ao carregar catálogo: $e');
    }
  }

  void _limparSelecao() {
    setState(() {
      nomeSelecionado = null;
      modoNovoMedicamento = true;
      nomeCtrl.clear();
      ampolasCtrl.clear();
      volumeCtrl.clear();
      concentracaoCtrl.clear();
      doseCtrl.clear();
      intervaloCtrl.clear();
      unidadeSelecionada = null;
      seringaSelecionada = null;
      regiaoSelecionada = null;
      regioesSelecionadasList = [];
      _isMix = false;
      textoDetalhesDose = '';
      calcVolumeMl = 0.0;
    });
  }

  Future<void> _abrirSeletorLocais() async {
    final locaisDisponiveis = [
      t.regioes.ventro_gluteo,
      t.regioes.vasto_lateral,
      t.regioes.deltoide,
      t.regioes.gluteo_superior,
      t.regioes.barriga,
      t.regioes.flanco,
      t.regioes.perna_anterior,
      t.regioes.braco_triceps,
    ];
    final bool bloquearSC = calcVolumeMl >= 1.0;

    bool isSubcutaneo(String local) {
      final l = local.toLowerCase();
      return l.contains('(sc)') ||
          l.contains('barriga') ||
          l.contains('flanco') ||
          l.contains('abdomen') ||
          l.contains('abdom');
    }

    List<String> tempSelecionados = List.from(regioesSelecionadasList);
    if (bloquearSC) {
      tempSelecionados.removeWhere((l) => isSubcutaneo(l));
    }

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text(
            'Selecione os Locais',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (bloquearSC)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.warningBg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.warning.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      'Volume ≥ 1,0 mL (${calcVolumeMl.toStringAsFixed(2).replaceAll('.', ',')} mL): vias Subcutâneas (SC) bloqueadas por segurança. Selecione uma via Intramuscular (IM).',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ...locaisDisponiveis.map((local) {
                  final bool bloqueado = bloquearSC && isSubcutaneo(local);
                  return CheckboxListTile(
                    title: Text(
                      local,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: bloqueado
                            ? AppColors.textMuted
                            : AppColors.textPrimary,
                      ),
                    ),
                    subtitle: bloqueado
                        ? const Text(
                            'Bloqueado para volumes ≥ 1,0 mL',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.error,
                            ),
                          )
                        : null,
                    value: !bloqueado && tempSelecionados.contains(local),
                    activeColor: AppColors.primary,
                    onChanged: bloqueado
                        ? null
                        : (val) {
                            setStateDialog(() {
                              if (val == true) {
                                tempSelecionados.add(local);
                              } else {
                                tempSelecionados.remove(local);
                              }
                            });
                          },
                  );
                }),
              ],
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    onPressed: () => Navigator.pop(ctx),
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('Cancelar', maxLines: 1),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    onPressed: () {
                      setState(() {
                        regioesSelecionadasList = tempSelecionados;
                        regiaoSelecionada = regioesSelecionadasList.join(', ');
                      });
                      Navigator.pop(ctx);
                    },
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('CONFIRMAR', maxLines: 1),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _abrirSeletorDeMix() async {
    if (!SubscriptionService.instance.isPro) {
      await showSoftPaywallModal(
        context,
        title: t.pro.features.unlimitedMeds,
        description: t.pro.subtitle,
        icon: Icons.science_rounded,
      );
      return;
    }
    setState(() => carregando = true);
    List<dynamic> meusMedicamentos = [];
    try {
      meusMedicamentos = await supabase
          .from('medicamentos')
          .select()
          .order('criado_em');
    } catch (e) {
      debugPrint('Erro ao buscar medicamentos para o Mix: $e');
    }
    setState(() => carregando = false);

    List<dynamic> listaMisturavel = List<dynamic>.from(meusMedicamentos)
        .where((m) {
          final n = m['nome'].toString();
          return !n.startsWith('Mix') &&
              !n.startsWith('[Oculto]') &&
              !n.startsWith('[Arquivado]');
        })
        .toList();

    if (listaMisturavel.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Configure pelo menos 2 medicamentos no seu Banco primeiro para criar um Mix.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    List<dynamic> selecionados = List<dynamic>.from(medicamentosBaseMix);

    final resultado = await showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text(
                'Criar Mix Seguro',
                style: TextStyle(color: Color(0xFF1E3A8A)),
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: listaMisturavel.length,
                  itemBuilder: (context, index) {
                    final med = listaMisturavel[index];
                    final isSelected = selecionados.any(
                      (m) => m['id'] == med['id'],
                    );
                    return CheckboxListTile(
                      title: Text(
                        med['nome'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${med['concentracao_mg_ml']} mg/mL | Seringa: ${med['seringa_ui']} UI | Local: ${med['regiao_rodizio']}\nIntervalo: ${med['intervalo_dias']} dias',
                      ),
                      value: isSelected,
                      activeColor: Colors.orange,
                      onChanged: (bool? val) {
                        setStateDialog(() {
                          if (val == true) {
                            selecionados.add(med);
                          } else {
                            selecionados.removeWhere(
                              (m) => m['id'] == med['id'],
                            );
                          }
                        });
                      },
                    );
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  onPressed: () => Navigator.pop(ctx, selecionados),
                  child: const Text(
                    'CRIAR MIX',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    if (resultado != null) {
      if (resultado.length >= 2) {
        int? intRef = resultado.first['intervalo_dias'];
        int? serRef = resultado.first['seringa_ui'];
        String? regRef = resultado.first['regiao_rodizio'];

        bool isConsistent = resultado.every(
          (m) =>
              m['intervalo_dias'] == intRef &&
              m['seringa_ui'] == serRef &&
              m['regiao_rodizio'] == regRef,
        );

        if (!isConsistent) {
          if (mounted) {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text(
                  '⚠️ Incompatibilidade',
                  style: TextStyle(color: Colors.red),
                ),
                content: const Text(
                  'Os medicamentos selecionados possuem Intervalos, Seringas ou Regiões diferentes.\n\nPara criar um Mix seguro, os medicamentos base precisam de ter estas configurações exatamente iguais. Por favor, edite-os no Banco de Medicamentos e tente novamente.',
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('OK'),
                  ),
                ],
              ),
            );
          }
          return;
        }

        setState(() {
          _isMix = true;
          modoNovoMedicamento = false;
          nomeSelecionado = null;
          medicamentosBaseMix = resultado;
          final nomes = medicamentosBaseMix.map((m) => m['nome']).join(' + ');
          nomeCtrl.text = 'Mix: $nomes';
          intervaloCtrl.text = intRef.toString();
          seringaSelecionada = serRef;

          regiaoSelecionada = regRef;
          if (regRef != null) {
            regioesSelecionadasList = regRef.split(', ');
          }

          _recalcularEquivalencia();
        });
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Selecione pelo menos 2 medicamentos para criar um Mix.',
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _aplicarPreenchimentoSeguro(String nome) {
    final med = listaCatalogo.firstWhere(
      (e) => e['nome'] == nome,
      orElse: () => {},
    );
    if (med.isEmpty) return;

    volumeCtrl.text = med['volume_frasco_ml'] != null
        ? med['volume_frasco_ml'].toString()
        : '';
    concentracaoCtrl.text = med['concentracao_mg_ml'] != null
        ? med['concentracao_mg_ml'].toString()
        : '';
    intervaloCtrl.text = med['intervalo_dias'] != null
        ? med['intervalo_dias'].toString()
        : '';
    doseCtrl.text = med['dose_semanal'] != null
        ? med['dose_semanal'].toString()
        : '';
    ampolasCtrl.text = med['qtd_ampolas'] != null
        ? med['qtd_ampolas'].toString()
        : '';

    if (med['unidade'] != null) {
      setState(() => unidadeSelecionada = med['unidade'].toString());
    }

    if (med['regiao_base'] != null) {
      setState(() {
        regiaoSelecionada = med['regiao_base'].toString();
        regioesSelecionadasList = regiaoSelecionada!.split(', ');
      });
    }

    if (med['seringa_ui'] != null) {
      setState(
        () => seringaSelecionada =
            int.tryParse(med['seringa_ui'].toString()) ?? 100,
      );
    }
  }

  void _recalcularEquivalencia() {
    if (_isMix) {
      if (intervaloCtrl.text.isEmpty) {
        setState(() {
          textoDetalhesDose = '';
          calcVolumeMl = 0.0;
        });
        return;
      }
      try {
        int intervalo = int.parse(intervaloCtrl.text.replaceAll(',', '.'));
        List<String> partes = [];
        double totalMl = 0.0;

        for (var b in medicamentosBaseMix) {
          double dSemanal = (b['dose_semanal'] as num).toDouble();
          double conc = (b['concentracao_mg_ml'] as num).toDouble();
          String unid = b['unidade_dose']?.toString() ?? 'mg';

          double fator = (intervalo == 3)
              ? (dSemanal / 2)
              : ((dSemanal / 7) * intervalo);
          double doseMg = (unid == 'mL') ? (fator * conc) : fator;

          double vol = doseMg / conc;
          double doseUi = vol * 100;
          totalMl += vol;

          String nomeCompleto = b['nome'].toString();
          String nomeAbrev = nomeCompleto.length >= 4
              ? nomeCompleto.substring(0, 4)
              : nomeCompleto;

          partes.add(
            '${doseMg.toStringAsFixed(2).replaceAll('.', ',')}mg / ${doseUi.toStringAsFixed(2).replaceAll('.', ',')} UI ($nomeAbrev)',
          );
        }
        setState(() {
          textoDetalhesDose = partes.join(' + ');
          calcVolumeMl = totalMl;

          if (seringaSelecionada == null ||
              calcVolumeMl > seringaSelecionada! / 100.0) {
            if (calcVolumeMl <= 0.3) {
              seringaSelecionada = 30;
            } else if (calcVolumeMl <= 0.5)
              seringaSelecionada = 50;
            else if (calcVolumeMl <= 1.0)
              seringaSelecionada = 100;
            else if (calcVolumeMl <= 3.0)
              seringaSelecionada = 300;
            else
              seringaSelecionada = 500;
          }
        });
      } catch (e) {}
    } else {
      if (doseCtrl.text.isEmpty ||
          concentracaoCtrl.text.isEmpty ||
          unidadeSelecionada == null ||
          (tipoFrequencia == 'intervalo' && intervaloCtrl.text.isEmpty) ||
          (tipoFrequencia == 'dias_semana' && diasSemanaSelecionados.isEmpty)) {
        setState(() {
          textoDetalhesDose = '';
          calcVolumeMl = 0.0;
        });
        return;
      }
      try {
        double doseSemanal = double.parse(doseCtrl.text.replaceAll(',', '.'));
        double concentracao = double.parse(
          concentracaoCtrl.text.replaceAll(',', '.'),
        );

        if (concentracao > 0) {
          setState(() {
            double fator = 0;
            if (tipoFrequencia == 'dias_semana') {
              fator = doseSemanal / diasSemanaSelecionados.length;
            } else {
              int intervalo = int.parse(
                intervaloCtrl.text.replaceAll(',', '.'),
              );
              fator = (intervalo == 3)
                  ? (doseSemanal / 2)
                  : ((doseSemanal / 7) * intervalo);
            }

            double doseMg = (unidadeSelecionada == 'mL')
                ? (fator * concentracao)
                : fator;

            calcVolumeMl = doseMg / concentracao;
            double doseUi = calcVolumeMl * 100;
            textoDetalhesDose =
                '${doseMg.toStringAsFixed(2).replaceAll('.', ',')} mg / ${doseUi.toStringAsFixed(2).replaceAll('.', ',')} UI';

            if (seringaSelecionada == null ||
                calcVolumeMl > seringaSelecionada! / 100.0) {
              if (calcVolumeMl <= 0.3) {
                seringaSelecionada = 30;
              } else if (calcVolumeMl <= 0.5)
                seringaSelecionada = 50;
              else if (calcVolumeMl <= 1.0)
                seringaSelecionada = 100;
              else if (calcVolumeMl <= 3.0)
                seringaSelecionada = 300;
              else
                seringaSelecionada = 500;
            }
          });
        }
      } catch (e) {}
    }
  }

  Future<void> _abrirCalculadoraSegura() async {
    final querUsar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          t.formulario_extras.dialogo_rotulo_titulo,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.formulario_extras.dialogo_rotulo_desc,
              style: const TextStyle(
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.warningBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.warning.withValues(alpha: 0.45),
                ),
              ),
              child: Text(
                t.calculadora.diluicao_aviso_po,
                style: const TextStyle(
                  color: AppColors.warning,
                  fontSize: 12.5,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(t.geral.nao),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(t.geral.sim),
                ),
              ),
            ],
          ),
        ],
      ),
    );
    if (querUsar != true) return;

    final mgCtrl = TextEditingController();
    final passo1 = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'Calculadora de Rótulo\nPASSO 1 DE 2:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: TextField(
          controller: mgCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Total da Substância (mg)',
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, mgCtrl.text),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (passo1 == null || passo1.isEmpty) return;

    final mlCtrl = TextEditingController();
    final passo2 = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'Calculadora de Rótulo\nPASSO 2 DE 2:',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: TextField(
          controller: mlCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Volume do Líquido (mL)',
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, mlCtrl.text),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (passo2 == null || passo2.isEmpty) return;

    try {
      double mg = double.parse(passo1.replaceAll(',', '.'));
      double ml = double.parse(passo2.replaceAll(',', '.'));
      double resultado = mg / ml;
      String strMg = mg == mg.truncateToDouble()
          ? mg.toStringAsFixed(0)
          : mg.toStringAsFixed(1);
      String strMl = ml == ml.truncateToDouble()
          ? ml.toStringAsFixed(0)
          : ml.toStringAsFixed(1);
      String strRes = resultado == resultado.truncateToDouble()
          ? resultado.toStringAsFixed(0)
          : resultado.toStringAsFixed(2);

      await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Sucesso', style: TextStyle(color: Colors.green)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.info, color: Colors.blue, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Cálculo perfeito!',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                '$strMg mg ÷ $strMl mL = $strRes mg/mL',
                style: const TextStyle(fontSize: 18, color: Color(0xFF1E3A8A)),
              ),
              const SizedBox(height: 12),
              const Text(
                'A concentração foi inserida no formulário automaticamente.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      setState(() {
        concentracaoCtrl.text = strRes;
        _recalcularEquivalencia();
      });
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Valores inválidos.')));
    }
  }

  Future<void> _escolherData(BuildContext context) async {
    final DateTime? selecionada = await showDatePicker(
      context: context,
      initialDate: dataInicio,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            onPrimary: AppColors.primaryDarkText,
            surface: AppColors.surface,
            onSurface: AppColors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (selecionada != null && selecionada != dataInicio) {
      setState(() => dataInicio = selecionada);
    }
  }

  Future<void> _escolherHora(BuildContext context) async {
    final TimeOfDay? selecionada = await showTimePicker(
      context: context,
      initialTime: horaInicio,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            onPrimary: AppColors.primaryDarkText,
            surface: AppColors.surface,
            onSurface: AppColors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (selecionada != null && selecionada != horaInicio) {
      setState(() => horaInicio = selecionada);
    }
  }

  String _identificarCategoriaClinica(String nomeMedicamento) {
    final nome = nomeMedicamento.toLowerCase();

    if (nome.contains('tirzepatida') ||
        nome.contains('semaglutida') ||
        nome.contains('ozempic') ||
        nome.contains('mounjaro') ||
        nome.contains('saxenda') ||
        nome.contains('liraglutida')) {
      return 'GLP-1';
    } else if (nome.contains('testosterona') ||
        nome.contains('durateston') ||
        nome.contains('enantato') ||
        nome.contains('cipionato') ||
        nome.contains('sustanon')) {
      return 'Testosterona Base';
    } else if (nome.contains('masteron') ||
        nome.contains('drostanolona') ||
        nome.contains('primobolan') ||
        nome.contains('oxandrolona') ||
        nome.contains('stanozolol')) {
      return 'Derivado DHT';
    } else if (nome.contains('nandrolona') ||
        nome.contains('deca') ||
        nome.contains('trembolona')) {
      return 'Derivado 19-Nor';
    } else if (nome.contains('ghk') ||
        nome.contains('bpc') ||
        nome.contains('tb-500') ||
        nome.contains('tb500') ||
        nome.contains('gh ') ||
        nome.contains('somatropina')) {
      return 'Peptídeos';
    }

    return 'Outros';
  }

  Future<void> _guardarMedicamento() async {
    if (!_formKey.currentState!.validate()) return;

    if (regioesSelecionadasList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, selecione pelo menos um Local de Rodízio.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (calcVolumeMl >= 1.0 &&
        (regiaoSelecionada?.contains('Barriga') == true ||
            regiaoSelecionada?.contains('Flanco') == true)) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.gpp_bad_rounded, color: AppColors.error, size: 28),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'RISCO DE LESÃO (BLOQUEIO DE SEGURANÇA)',
                  style: TextStyle(
                    color: AppColors.error,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Volume calculado: ${calcVolumeMl.toStringAsFixed(2).replaceAll('.', ',')} mL.',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.warning,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Volumes iguais ou superiores a 1,0 mL no tecido subcutâneo (Barriga/Flanco) causam risco elevado de dor intensa, nódulos, abcessos, fibrose e má absorção.',
                  style: TextStyle(color: AppColors.textSecondary, height: 1.4),
                ),
                const SizedBox(height: 14),
                const Text(
                  'OPÇÕES INTRAMUSCULARES (IM) RECOMENDADAS:',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.success,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '• Ventroglúteo: Região mais segura e recomendada na medicina atual, distante de nervos.\n'
                  '• Vasto Lateral (Coxa): Face externa, muito seguro e prático para autoinjeção.\n'
                  '• Deltoide (Ombro): Seguro para volumes moderados (preferencialmente até 1-2 mL).\n'
                  '• Obs.: O Dorsoglúteo já não é considerado a opção mais segura na prática clínica atual. Se preferir, fracione a dose conforme orientação médica.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'MATERIAIS NECESSÁRIOS (VIA IM):',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '• Seringa compatível de 3 mL ou 5 mL (não usar seringa de insulina).\n'
                  '• Agulha intramuscular adequada (ex: 25×7 mm ou 30×7 mm).',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
              ),
              child: const Text('ENTENDI, VOU AJUSTAR'),
            ),
          ],
        ),
      );
      return;
    }

    setState(() => carregando = true);

    try {
      final nomeFinal = modoNovoMedicamento || _isMix
          ? nomeCtrl.text.trim()
          : nomeSelecionado;
      final intervaloFinal = int.parse(intervaloCtrl.text.replaceAll(',', '.'));

      final categoriaAutomatica = _isMix
          ? 'Mix Esteroides'
          : _identificarCategoriaClinica(nomeFinal!);

      Map<String, dynamic> dados;

      if (_isMix && !modoEdicao) {
        dados = {
          'nome': nomeFinal,
          'quantidade_ampolas': 1,
          'volume_frasco_ml': 1.0,
          'concentracao_mg_ml': 1.0,
          'dose_semanal': calcVolumeMl * 7 / intervaloFinal,
          'unidade_dose': 'mL',
          'intervalo_dias': intervaloFinal,
          'data_inicio': dataInicio.toIso8601String().split('T')[0],
          'hora_aplicacao':
              '${horaInicio.hour.toString().padLeft(2, '0')}:${horaInicio.minute.toString().padLeft(2, '0')}',
          'seringa_ui': seringaSelecionada,
          'regiao_rodizio': regiaoSelecionada,
          'detalhes_dose': textoDetalhesDose,
          'categoria_clinica': categoriaAutomatica,
        };
      } else {
        dados = {
          'nome': nomeFinal,
          'quantidade_ampolas':
              int.tryParse(ampolasCtrl.text.replaceAll(',', '.')) ?? 1,
          'volume_frasco_ml':
              double.tryParse(volumeCtrl.text.replaceAll(',', '.')) ?? 1.0,
          'concentracao_mg_ml':
              double.tryParse(concentracaoCtrl.text.replaceAll(',', '.')) ??
              1.0,
          'dose_semanal':
              double.tryParse(doseCtrl.text.replaceAll(',', '.')) ?? 0.0,
          'unidade_dose': unidadeSelecionada,
          'intervalo_dias': tipoFrequencia == 'intervalo' ? intervaloFinal : 1,
          'tipo_frequencia': tipoFrequencia,
          'dias_semana': diasSemanaSelecionados.join(','),
          'data_inicio': dataInicio.toIso8601String().split('T')[0],
          'hora_aplicacao':
              '${horaInicio.hour.toString().padLeft(2, '0')}:${horaInicio.minute.toString().padLeft(2, '0')}',
          'seringa_ui': seringaSelecionada,
          'regiao_rodizio': regiaoSelecionada,
          'detalhes_dose': textoDetalhesDose,
          'categoria_clinica': categoriaAutomatica,
        };
      }

      if (modoEdicao) {
        await supabase
            .from('medicamentos')
            .update(dados)
            .eq('id', widget.medicamentoEditado!['id']);

        await supabase.from('cronograma').delete().match({
          'medicamento_id': widget.medicamentoEditado!['id'],
          'status_aplicado': false,
        });
        await atualizarAlarmesNativos();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Atualizado! As datas futuras foram limpas. GERE O NOVO CICLO no Cronograma.',
              ),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 4),
            ),
          );
        }
      } else {
        String nomeDigitado = dados['nome'].toString().trim();

        if (nomeDigitado.length < 3) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Nome muito curto. Digite o nome completo do medicamento.',
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
          return;
        }

        final palavrasProibidas = [
          'merda',
          'bosta',
          'caralho',
          'porra',
          'buceta',
          'pica',
          'puta',
          'foda',
          'teste',
        ];
        final nomeMinusculo = nomeDigitado.toLowerCase();
        for (var palavra in palavrasProibidas) {
          if (nomeMinusculo.contains(palavra)) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Termo não permitido. Utilize apenas nomes de medicamentos.',
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            }
            return;
          }
        }

        nomeDigitado =
            nomeDigitado[0].toUpperCase() + nomeDigitado.substring(1);
        dados['nome'] = nomeDigitado;

        final usuarioId = supabase.auth.currentUser!.id;
        dados['user_id'] = usuarioId;

        await supabase.from('medicamentos').insert(dados);

        if (_isMix && !modoEdicao) {
          for (var baseMed in medicamentosBaseMix) {
            await supabase
                .from('cronograma')
                .delete()
                .eq('medicamento_id', baseMed['id']);
            await supabase
                .from('medicamentos')
                .update({'nome': '[Oculto] ${baseMed['nome']}'})
                .eq('id', baseMed['id']);
          }
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Salvo com sucesso!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
        );
      }
    }
    setState(() => carregando = false);
  }

  Future<void> _arquivarTratamento() async {
    setState(() => carregando = true);
    try {
      final mixNome = widget.medicamentoEditado!['nome'].toString();

      await supabase.from('cronograma').delete().match({
        'medicamento_id': widget.medicamentoEditado!['id'],
        'status_aplicado': false,
      });

      await supabase
          .from('medicamentos')
          .update({'nome': '[Arquivado] $mixNome'})
          .eq('id', widget.medicamentoEditado!['id']);

      await atualizarAlarmesNativos();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Tratamento Encerrado. O histórico foi guardado com sucesso!',
            ),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
        );
      }
    }
    setState(() => carregando = false);
  }

  Future<void> _desmembrarMix() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.call_split_rounded, color: AppColors.warning, size: 26),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Desmembrar Mix',
                style: TextStyle(
                  color: AppColors.warning,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        content: const Text(
          'Os medicamentos individuais voltarão para o seu Banco de Medicamentos e as doses futuras deste Mix serão canceladas.\n\nO histórico de aplicações já realizadas será preservado.',
          style: TextStyle(color: AppColors.textSecondary, height: 1.4),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text('Cancelar', maxLines: 1),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.warning,
                    foregroundColor: AppColors.primaryDarkText,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text('DESMEMBRAR', maxLines: 1),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    setState(() => carregando = true);
    try {
      final mixNome = widget.medicamentoEditado!['nome'].toString();
      final nomesBaseLower = mixNome
          .replaceFirst('Mix: ', '')
          .split(' + ')
          .map((e) => e.trim().toLowerCase())
          .toSet();

      final usuarioId = supabase.auth.currentUser!.id;
      final dosesAplicadasMix = await supabase
          .from('cronograma')
          .select('data_aplicacao, local_aplicacao')
          .eq('medicamento_id', widget.medicamentoEditado!['id'])
          .eq('status_aplicado', true);

      final ocultos = await supabase
          .from('medicamentos')
          .select('id, nome, detalhes_dose')
          .eq('user_id', usuarioId)
          .ilike('nome', '[Oculto] %')
          .order('criado_em', ascending: false);

      final Set<String> jaRestaurados = {};

      for (final med in ocultos) {
        final nomeLimpo = med['nome'].toString().replaceFirst('[Oculto] ', '');
        final chave = nomeLimpo.trim().toLowerCase();
        if (nomesBaseLower.contains(chave) && !jaRestaurados.contains(chave)) {
          jaRestaurados.add(chave);
          await supabase
              .from('medicamentos')
              .update({'nome': nomeLimpo})
              .eq('id', med['id']);

          if (dosesAplicadasMix.isNotEmpty) {
            final doseIndividual = med['detalhes_dose']?.toString() ?? '';
            final historicoHerdado = dosesAplicadasMix
                .map(
                  (d) => {
                    'user_id': usuarioId,
                    'medicamento_id': med['id'],
                    'data_aplicacao': d['data_aplicacao'],
                    'dose_ajustada': doseIndividual,
                    'local_aplicacao': d['local_aplicacao'],
                    'status_aplicado': true,
                  },
                )
                .toList();
            await supabase.from('cronograma').insert(historicoHerdado);
          }
        }
      }

      await supabase.from('cronograma').delete().match({
        'medicamento_id': widget.medicamentoEditado!['id'],
        'status_aplicado': false,
      });

      await supabase
          .from('medicamentos')
          .update({'nome': '[Arquivado] $mixNome'})
          .eq('id', widget.medicamentoEditado!['id']);

      await atualizarAlarmesNativos();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Mix desmembrado! Os medicamentos individuais foram restaurados no Banco.',
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 4),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao desmembrar Mix: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
    if (mounted) setState(() => carregando = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          modoEdicao ? t.formulario.titulo_editar : t.formulario.titulo_novo,
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 80),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _isMix
                        ? TextFormField(
                            controller: nomeCtrl,
                            decoration: InputDecoration(
                              labelText: t.formulario.campo_mix, // 👇 Traduzido
                              border: const OutlineInputBorder(),
                            ),
                            readOnly: true,
                          )
                        : (modoNovoMedicamento
                              ? TextFormField(
                                  controller: nomeCtrl,
                                  decoration: InputDecoration(
                                    labelText: t
                                        .formulario
                                        .campo_medicamento, // 👇 Traduzido
                                    border: const OutlineInputBorder(),
                                  ),
                                  readOnly: modoEdicao,
                                  validator: (val) => val == null || val.isEmpty
                                      ? 'Obrigatório'
                                      : null,
                                )
                              : Autocomplete<String>(
                                  initialValue: TextEditingValue(
                                    text: nomeSelecionado ?? '',
                                  ),
                                  optionsBuilder: (TextEditingValue texto) {
                                    if (texto.text.isEmpty) {
                                      return listaCatalogo.map(
                                        (e) => e['nome'].toString(),
                                      );
                                    }
                                    return listaCatalogo
                                        .map((e) => e['nome'].toString())
                                        .where(
                                          (opcao) =>
                                              opcao.toLowerCase().contains(
                                                texto.text.toLowerCase(),
                                              ),
                                        );
                                  },
                                  onSelected: (String selecao) {
                                    setState(() => nomeSelecionado = selecao);
                                    _aplicarPreenchimentoSeguro(selecao);
                                  },
                                  fieldViewBuilder:
                                      (
                                        context,
                                        controller,
                                        focusNode,
                                        onFieldSubmitted,
                                      ) {
                                        return TextFormField(
                                          controller: controller,
                                          focusNode: focusNode,
                                          decoration: InputDecoration(
                                            labelText:
                                                t.formulario.campo_catalogo,
                                            border: const OutlineInputBorder(),
                                            suffixIcon: const Icon(
                                              Icons.search,
                                              color: Colors.blue,
                                            ),
                                          ),
                                          validator: (val) {
                                            if (val == null || val.isEmpty) {
                                              return 'Obrigatório';
                                            }
                                            final existe = listaCatalogo.any(
                                              (e) =>
                                                  e['nome'].toString() == val,
                                            );
                                            if (!existe) {
                                              return 'Selecione um item da lista';
                                            }
                                            return null;
                                          },
                                          onChanged: (val) => setState(
                                            () => nomeSelecionado = val,
                                          ),
                                        );
                                      },
                                )),
                  ),
                  if (!modoEdicao &&
                      (!_isMix ||
                          nomeSelecionado != null ||
                          !modoNovoMedicamento)) ...[
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(
                        Icons.clear,
                        color: Colors.red,
                        size: 28,
                      ),
                      onPressed: _limparSelecao,
                      tooltip: 'Limpar tudo',
                    ),
                  ],
                ],
              ),
              if (!modoEdicao)
                Padding(
                  padding: const EdgeInsets.only(top: 12.0, bottom: 16.0),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (!modoNovoMedicamento)
                        OutlinedButton.icon(
                          icon: const Icon(
                            Icons.add_circle,
                            color: Colors.green,
                          ),
                          label: Text(
                            t.formulario.btn_novo_catalogo,
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onPressed: _limparSelecao,
                        ),
                      if (modoNovoMedicamento && listaCatalogo.isNotEmpty)
                        OutlinedButton.icon(
                          icon: const Icon(Icons.list, color: Colors.blue),
                          label: Text(
                            t.formulario.btn_abrir_catalogo,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onPressed: () =>
                              setState(() => modoNovoMedicamento = false),
                        ),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.science, color: Colors.orange),
                        label: Text(
                          t.formulario.btn_criar_mix,
                          style: const TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: _abrirSeletorDeMix,
                      ),
                    ],
                  ),
                ),
              if (modoEdicao) const SizedBox(height: 16),
              if (_isMix) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.warningBg,
                    border: Border.all(
                      color: AppColors.warning.withValues(alpha: 0.5),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.science_rounded,
                        color: AppColors.warning,
                        size: 30,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'MODO MIX ATIVADO',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.warning,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        modoEdicao
                            ? 'Pode alterar o Intervalo, Seringa e Locais livremente. Para alterar as DOSES base, clique em DESMEMBRAR MIX.'
                            : 'O Intervalo, Seringa e Região foram importados automaticamente.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: intervaloCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: t.formulario.campo_intervalo,
                    border: const OutlineInputBorder(),
                  ),
                  readOnly: false,
                  onChanged: (val) => _recalcularEquivalencia(),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Obrigatório' : null,
                ),
              ] else ...[
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: ampolasCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Qtd. Frascos', // 👈 Rótulo corrigido
                          border: OutlineInputBorder(),
                          isDense: true, // 👈 Espreme o layout
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 14,
                          ),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'Obrigatório' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: volumeCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Vol. (mL)', // 👈 Rótulo corrigido
                          border: OutlineInputBorder(),
                          isDense: true, // 👈 Espreme o layout
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 14,
                          ),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'Obrigatório' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: concentracaoCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onTap: () {
                          if (concentracaoCtrl.text.isEmpty) {
                            _abrirCalculadoraSegura();
                          }
                        },
                        decoration: InputDecoration(
                          labelText:
                              'Conc. (mg/mL)', // 👈 Rótulo corrigido e curto
                          hintText: 'mg/mL',
                          border: const OutlineInputBorder(),
                          isDense: true, // 👈 Espreme o layout
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 14,
                          ),
                          suffixIcon: IconButton(
                            icon: const Icon(
                              Icons.calculate,
                              color: Colors.blue,
                            ),
                            tooltip: t.formulario_extras.assistente,
                            onPressed: _abrirCalculadoraSegura,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'Obrigatório' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      // 👈 flex: 6 foi removido daqui
                      child: TextFormField(
                        controller: doseCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: t.formulario.campo_dose_semanal,
                          border: const OutlineInputBorder(),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'Obrigatório' : null,
                        onChanged: (val) => _recalcularEquivalencia(),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      // 👈 flex: 4 foi removido daqui
                      child: DropdownButtonFormField<String>(
                        initialValue: unidadeSelecionada,
                        decoration: InputDecoration(
                          labelText: t.formulario.campo_unidade,
                          border: const OutlineInputBorder(),
                        ),
                        items: ['mg', 'mL']
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (val) {
                          setState(() => unidadeSelecionada = val!);
                          _recalcularEquivalencia();
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.event_repeat_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Esquema de Aplicação',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Container(
                        height: 46,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceInner,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() {
                                  tipoFrequencia = 'intervalo';
                                  _recalcularEquivalencia();
                                }),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: tipoFrequencia == 'intervalo'
                                        ? AppColors.navPillActive
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    t.formulario.freq_intervalo,
                                    style: TextStyle(
                                      color: tipoFrequencia == 'intervalo'
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() {
                                  tipoFrequencia = 'dias_semana';
                                  _recalcularEquivalencia();
                                }),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: tipoFrequencia == 'dias_semana'
                                        ? AppColors.navPillActive
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    t.formulario.freq_dias_semana,
                                    style: TextStyle(
                                      color: tipoFrequencia == 'dias_semana'
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (tipoFrequencia == 'intervalo')
                        TextFormField(
                          controller: intervaloCtrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: t.formulario.campo_intervalo,
                            hintText: 'Ex: 7 para uma vez por semana',
                            prefixIcon: const Icon(Icons.sync_rounded),
                          ),
                          validator: (val) =>
                              val == null || val.isEmpty ? 'Obrigatório' : null,
                          onChanged: (val) => _recalcularEquivalencia(),
                        )
                      else
                        Center(
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 10,
                            alignment: WrapAlignment.center,
                            children: [1, 2, 3, 4, 5, 6, 7].map((dia) {
                              final isSelected = diasSemanaSelecionados
                                  .contains(dia);
                              return FilterChip(
                                label: Text(
                                  t.formulario.dias_semana[dia.toString()]!,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: isSelected
                                        ? AppColors.primaryDarkText
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                selected: isSelected,
                                selectedColor: AppColors.primary,
                                backgroundColor: AppColors.surfaceInner,
                                checkmarkColor: Colors.transparent,
                                showCheckmark: false,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  side: BorderSide(
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.border,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                onSelected: (val) {
                                  setState(() {
                                    if (val) {
                                      diasSemanaSelecionados.add(dia);
                                    } else {
                                      diasSemanaSelecionados.remove(dia);
                                    }
                                    diasSemanaSelecionados.sort();
                                    _recalcularEquivalencia();
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isMix
                      ? AppColors.warningBg
                      : AppColors.surfaceHighlight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _isMix
                        ? AppColors.warning.withValues(alpha: 0.5)
                        : AppColors.borderHighlight,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      t.formulario.resultado_dose,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _isMix
                            ? AppColors.warning
                            : AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      textoDetalhesDose.isEmpty
                          ? t.formulario.resultado_vazio
                          : textoDetalhesDose,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.success,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (calcVolumeMl > 0) ...[
                      const SizedBox(height: 6),
                      Text(
                        _obterRecomendacaoSeringa(calcVolumeMl),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: calcVolumeMl >= 1.0
                              ? AppColors.warning
                              : AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: seringaSelecionada,
                      decoration: InputDecoration(
                        labelText: t.formulario.campo_seringa, // 👇 Traduzido
                        border: const OutlineInputBorder(),
                      ),
                      items: [
                        DropdownMenuItem(
                          value: 30,
                          child: Text(t.formulario_extras.seringa_30),
                        ),
                        DropdownMenuItem(
                          value: 50,
                          child: Text(t.formulario_extras.seringa_50),
                        ),
                        DropdownMenuItem(
                          value: 100,
                          child: Text(t.formulario_extras.seringa_100),
                        ),
                        DropdownMenuItem(
                          value: 300,
                          child: Text(t.formulario_extras.seringa_3ml),
                        ),
                        DropdownMenuItem(
                          value: 500,
                          child: Text(t.formulario_extras.seringa_5ml),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          double maxMl = val / 100.0;
                          if (calcVolumeMl > maxMl) {
                            showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Row(
                                  children: [
                                    Icon(Icons.cancel, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text(
                                      'Seringa Incompatível',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ],
                                ),
                                content: Text(
                                  'O volume calculado é de ${calcVolumeMl.toStringAsFixed(2)} mL.\n\nNão é possível selecionar uma seringa de $maxMl mL, pois o líquido irá transbordar.',
                                ),
                                actions: [
                                  ElevatedButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: const Text('Entendido'),
                                  ),
                                ],
                              ),
                            );
                            setState(() {});
                          } else {
                            setState(() => seringaSelecionada = val);
                            _recalcularEquivalencia();
                          }
                        }
                      },
                      validator: (val) => val == null ? 'Erro' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: _abrirSeletorLocais,
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: t.formulario.campo_locais, // 👇 Traduzido
                          border: const OutlineInputBorder(),
                          errorText: regioesSelecionadasList.isEmpty
                              ? 'Selecione'
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                regioesSelecionadasList.isEmpty
                                    ? t.regioes.nenhum
                                    : t.regioes.selecionados(
                                        qtd: regioesSelecionadasList.length,
                                      ),
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: _isMix
                                      ? AppColors.textMuted
                                      : AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.checklist_rounded,
                              size: 20,
                              color: _isMix
                                  ? AppColors.textMuted
                                  : AppColors.warning,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => _escolherData(context),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: t.formulario.campo_data,
                          border: const OutlineInputBorder(),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${dataInicio.day.toString().padLeft(2, '0')}/${dataInicio.month.toString().padLeft(2, '0')}/${dataInicio.year}',
                              style: const TextStyle(fontSize: 16),
                            ),
                            const Icon(
                              Icons.calendar_today,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: () => _escolherHora(context),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: t.formulario.campo_hora,
                          border: const OutlineInputBorder(),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${horaInicio.hour.toString().padLeft(2, '0')}:${horaInicio.minute.toString().padLeft(2, '0')}',
                              style: const TextStyle(fontSize: 16),
                            ),
                            const Icon(Icons.access_time, color: Colors.orange),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              carregando
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _guardarMedicamento,
                          icon: const Icon(Icons.save, color: Colors.white),
                          label: Text(
                            modoEdicao
                                ? t.formulario.btn_atualizar
                                : t.formulario.btn_guardar,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: modoEdicao
                                ? Colors.orange[800]
                                : Colors.green[700],
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                        if (modoEdicao && _isMix) ...[
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: _desmembrarMix,
                            icon: const Icon(
                              Icons.call_split_rounded,
                              color: AppColors.primaryDarkText,
                            ),
                            label: const Text(
                              'DESMEMBRAR MIX',
                              style: TextStyle(
                                color: AppColors.primaryDarkText,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.warning,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ],
                        if (modoEdicao) ...[
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: _arquivarTratamento,
                            icon: const Icon(
                              Icons.archive,
                              color: Colors.white,
                            ),
                            label: Text(
                              t.formulario.btn_arquivar,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red[700],
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ],
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class CronogramaEcra extends StatefulWidget {
  final Map<String, dynamic> medicamento;
  const CronogramaEcra({super.key, required this.medicamento});
  @override
  State<CronogramaEcra> createState() => _CronogramaEcraState();
}

class _CronogramaEcraState extends State<CronogramaEcra> {
  final supabase = Supabase.instance.client;
  bool carregando = false;

  Widget _formatarTextoDose(String textoOriginal) {
    final spans = <TextSpan>[];
    final regex = RegExp(r'([\d,.]+\s*UI)|(\([^)]+\))');
    int lastMatchEnd = 0;

    for (final match in regex.allMatches(textoOriginal)) {
      final matchString = match.group(0)!;
      if (match.start > lastMatchEnd) {
        spans.add(
          TextSpan(text: textoOriginal.substring(lastMatchEnd, match.start)),
        );
      }
      if (matchString.contains('UI')) {
        spans.add(
          TextSpan(
            text: matchString,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: AppColors.primary,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        );
      } else if (matchString.startsWith('(')) {
        spans.add(
          TextSpan(
            text: matchString,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.success,
            ),
          ),
        );
      }
      lastMatchEnd = match.end;
    }
    if (lastMatchEnd < textoOriginal.length) {
      spans.add(TextSpan(text: textoOriginal.substring(lastMatchEnd)));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        children: spans,
      ),
    );
  }

  Timer? _timerTelaLigada;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      WakelockPlus.enable();
      _timerTelaLigada = Timer(const Duration(minutes: 5), () {
        WakelockPlus.disable();
      });
    }
  }

  @override
  void dispose() {
    _timerTelaLigada?.cancel();
    if (!kIsWeb) WakelockPlus.disable();
    super.dispose();
  }

  Future<List<dynamic>> obterCronograma() async {
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'cache_cronograma_${widget.medicamento['id']}';

    try {
      final conectividade = await Connectivity().checkConnectivity();
      bool semInternet = false;
      semInternet = (conectividade as List).contains(ConnectivityResult.none);

      if (semInternet) {
        final cache = prefs.getString(cacheKey);
        if (cache != null) return jsonDecode(cache);
        return [];
      }

      final resposta = await supabase
          .from('cronograma')
          .select()
          .eq('medicamento_id', widget.medicamento['id'])
          .timeout(const Duration(seconds: 5));
      List<dynamic> doses = List.from(resposta);

      doses.sort((a, b) {
        bool aplicadoA = a['status_aplicado'] == true;
        bool aplicadoB = b['status_aplicado'] == true;

        if (aplicadoA != aplicadoB) return aplicadoA ? 1 : -1;
        DateTime dataA = DateTime.parse(a['data_aplicacao'].toString());
        DateTime dataB = DateTime.parse(b['data_aplicacao'].toString());

        if (!aplicadoA) {
          return dataA.compareTo(dataB);
        } else {
          return dataB.compareTo(dataA);
        }
      });

      await prefs.setString(cacheKey, jsonEncode(doses));
      return doses;
    } catch (e) {
      final cache = prefs.getString(cacheKey);
      if (cache != null) return jsonDecode(cache);
      return [];
    }
  }

  List<String> _obterListaRodizio(String regiaoBase) {
    List<String> pontosFinais = [];
    final regioes = regiaoBase.split(', ');

    for (var r in regioes) {
      if (r.contains('Ventro Glúteo (IM)')) {
        pontosFinais.addAll([
          'Ventro Glúteo Direito (IM)',
          'Ventro Glúteo Esquerdo (IM)',
        ]);
      } else if (r.contains('Vasto')) {
        pontosFinais.addAll([
          'Vasto Lateral Direito (IM)',
          'Vasto Lateral Esquerdo (IM)',
        ]);
      } else if (r.contains('Deltoide (IM)')) {
        pontosFinais.addAll([
          'Deltoide Direito (IM)',
          'Deltoide Esquerdo (IM)',
        ]);
      } else if (r.contains('Glúteo Superior (IM)')) {
        pontosFinais.addAll([
          'Dorso Glúteo Direito (Sup. Ext.IM)',
          'Dorso Glúteo Esquerdo (Sup. Ext.IM)',
        ]);
      } else if (r.contains('Barriga')) {
        pontosFinais.addAll([
          'Barriga Lateral Direita (SC)',
          'Barriga Lateral Esquerda (SC)',
          'Barriga Centro-Superior (SC)',
          'Barriga Centro-Inferior (SC)',
          'Barriga Superior Direita (SC)',
          'Barriga Superior Esquerda (SC)',
          'Barriga Inferior Direita (SC)',
          'Barriga Inferior Esquerda (SC)',
        ]);
      } else if (r.contains('Flanco (SC)')) {
        pontosFinais.addAll([
          'Flanco Dir. Alto A (SC)',
          'Flanco Esq. Alto A (SC)',
          'Flanco Dir. Alto B (SC)',
          'Flanco Esq. Alto B (SC)',
          'Flanco Dir. Alto C (SC)',
          'Flanco Esq. Alto C (SC)',
          'Flanco Dir. Baixo A (SC)',
          'Flanco Esq. Baixo A (SC)',
          'Flanco Dir. Baixo B (SC)',
          'Flanco Esq. Baixo B (SC)',
          'Flanco Dir. Baixo C (SC)',
          'Flanco Esq. Baixo C (SC)',
          'Flanco Dir. Médio A (SC)',
          'Flanco Esq. Médio A (SC)',
          'Flanco Dir. Médio B (SC)',
          'Flanco Esq. Médio B (SC)',
          'Flanco Esq. Médio C (SC)',
          'Flanco Esq. Médio C (SC)',
        ]);
      } else if (r.contains('Perna Anterior (SC)')) {
        pontosFinais.addAll([
          'Coxa Anterior Direita (SC)',
          'Coxa Anterior Esquerda (SC)',
        ]);
      } else if (r.contains('Braço Tríceps (SC)')) {
        pontosFinais.addAll(['Tríceps Direito (SC)', 'Tríceps Esquerdo (SC)']);
      }
    }

    if (pontosFinais.isEmpty) return [regiaoBase];
    return pontosFinais;
  }

  Future<void> _abrirDialogoGeracao() async {
    int opcaoSelecionada = 0;
    final TextEditingController customCtrl = TextEditingController();
    final int intervaloDias =
        int.tryParse(widget.medicamento['intervalo_dias'].toString()) ?? 7;
    final bool isMix = widget.medicamento['nome'].toString().startsWith('Mix');

    // Calcula volume total do frasco e desconta o que já foi aplicado
    final double volTotal = isMix
        ? 0.0
        : (widget.medicamento['volume_frasco_ml'] as num).toDouble() *
              (widget.medicamento['quantidade_ampolas'] as num).toInt();

    double volUsado = 0.0;
    if (!isMix) {
      try {
        final aplicadas = await supabase
            .from('cronograma')
            .select('dose_ajustada')
            .eq('medicamento_id', widget.medicamento['id'])
            .eq('status_aplicado', true);

        final regexUi = RegExp(r'([\d,.]+)\s*UI');
        for (final item in aplicadas) {
          final txt = item['dose_ajustada']?.toString() ?? '';
          for (final match in regexUi.allMatches(txt)) {
            final ui = double.tryParse(match.group(1)!.replaceAll(',', '.'));
            if (ui != null) volUsado += (ui / 100.0);
          }
        }
      } catch (e) {
        debugPrint('Erro ao calcular saldo do frasco: $e');
      }
    }

    final double volRestante = (volTotal - volUsado).clamp(0.0, volTotal);
    bool usarFrascoNovo = volUsado <= 0 || volRestante < 0.05;

    // Calcula volume por dose atual para a prévia instantânea
    final double doseSemanal = (widget.medicamento['dose_semanal'] as num)
        .toDouble();
    final double concentracao =
        (widget.medicamento['concentracao_mg_ml'] as num).toDouble();
    final String tipoFreq =
        widget.medicamento['tipo_frequencia'] ?? 'intervalo';
    final int qtdDiasSemana =
        (widget.medicamento['dias_semana']?.toString().isNotEmpty ?? false)
        ? widget.medicamento['dias_semana'].toString().split(',').length
        : 1;
    final double fator = (tipoFreq == 'dias_semana')
        ? (doseSemanal / qtdDiasSemana)
        : (intervaloDias == 3
              ? (doseSemanal / 2)
              : ((doseSemanal / 7) * intervaloDias));
    final double volPorDose = concentracao > 0 ? (fator / concentracao) : 0.1;

    if (!mounted) return;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setStateSheet) {
            final double volDisponivel = usarFrascoNovo
                ? volTotal
                : volRestante;
            final int maxDosesFrasco = isMix
                ? 20
                : (volDisponivel / volPorDose).floor().clamp(1, 500);

            int? calcularLimite() {
              if (opcaoSelecionada == 0) return null;
              final valor = int.tryParse(customCtrl.text) ?? 0;
              if (valor <= 0) return 0;
              if (opcaoSelecionada == 1) {
                return ((valor * 7) / intervaloDias).floor().clamp(1, 500);
              } else if (opcaoSelecionada == 2) {
                return ((valor * 30) / intervaloDias).floor().clamp(1, 500);
              }
              return valor;
            }

            final int? limPreview = calcularLimite();
            final int dosesPrevistas = (limPreview == null)
                ? maxDosesFrasco
                : (limPreview == 0
                      ? 0
                      : (limPreview > maxDosesFrasco && !isMix
                            ? maxDosesFrasco
                            : limPreview));

            Widget buildCardOpcao({
              required int index,
              required IconData icone,
              required String titulo,
              required String subtitulo,
            }) {
              final bool sel = opcaoSelecionada == index;
              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => setStateSheet(() {
                    opcaoSelecionada = index;
                    customCtrl.clear();
                  }),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: sel
                          ? AppColors.surfaceHighlight
                          : AppColors.surfaceInner,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: sel ? AppColors.primary : AppColors.border,
                        width: sel ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          icone,
                          size: 20,
                          color: sel ? AppColors.primary : AppColors.textMuted,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          titulo,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: sel
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitulo,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            void alterarContador(int delta) {
              final atual = int.tryParse(customCtrl.text) ?? 0;
              final novo = (atual + delta).clamp(1, 365);
              setStateSheet(() => customCtrl.text = novo.toString());
            }

            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 12,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            t.cronograma_modal.titulo,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Seletor limpo de saldo do frasco (só aparece se já houver doses aplicadas)
                    if (!isMix && volUsado > 0) ...[
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceInner,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: volRestante >= 0.05
                                    ? () => setStateSheet(
                                        () => usarFrascoNovo = false,
                                      )
                                    : null,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: !usarFrascoNovo
                                        ? AppColors.navPillActive
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    t.cronograma_modal.frasco_atual(
                                      vol: volRestante
                                          .toStringAsFixed(2)
                                          .replaceAll('.', ','),
                                    ),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: !usarFrascoNovo
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () =>
                                    setStateSheet(() => usarFrascoNovo = true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: usarFrascoNovo
                                        ? AppColors.navPillActive
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    t.cronograma_modal.frasco_novo(
                                      vol: volTotal
                                          .toStringAsFixed(1)
                                          .replaceAll('.', ','),
                                    ),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: usarFrascoNovo
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],

                    // Grade simétrica 2x2 de cards
                    Row(
                      children: [
                        buildCardOpcao(
                          index: 0,
                          icone: Icons.water_drop_outlined,
                          titulo: t.cronograma_modal.op_frasco,
                          subtitulo: t.cronograma_modal.op_frasco_sub,
                        ),
                        const SizedBox(width: 10),
                        buildCardOpcao(
                          index: 1,
                          icone: Icons.view_week_outlined,
                          titulo: t.cronograma_modal.op_semanas,
                          subtitulo: t.cronograma_modal.op_semanas_sub,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        buildCardOpcao(
                          index: 2,
                          icone: Icons.calendar_month_outlined,
                          titulo: t.cronograma_modal.op_meses,
                          subtitulo: t.cronograma_modal.op_meses_sub,
                        ),
                        const SizedBox(width: 10),
                        buildCardOpcao(
                          index: 3,
                          icone: Icons.vaccines_outlined,
                          titulo: t.cronograma_modal.op_injecoes,
                          subtitulo: t.cronograma_modal.op_injecoes_sub,
                        ),
                      ],
                    ),

                    if (opcaoSelecionada != 0) ...[
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          IconButton.filledTonal(
                            onPressed: () => alterarContador(-1),
                            icon: const Icon(Icons.remove_rounded),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: customCtrl,
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              onChanged: (_) => setStateSheet(() {}),
                              decoration: InputDecoration(
                                labelText: opcaoSelecionada == 1
                                    ? t.cronograma_modal.lbl_semanas
                                    : (opcaoSelecionada == 2
                                          ? t.cronograma_modal.lbl_meses
                                          : t.cronograma_modal.lbl_injecoes),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          IconButton.filledTonal(
                            onPressed: () => alterarContador(1),
                            icon: const Icon(Icons.add_rounded),
                          ),
                        ],
                      ),
                    ],

                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: dosesPrevistas <= 0
                          ? null
                          : () {
                              final lim = calcularLimite();
                              Navigator.pop(ctx);
                              gerarDoses(
                                limite: lim,
                                volumeDisponivelMl: isMix
                                    ? null
                                    : volDisponivel,
                              );
                            },
                      child: Text(
                        dosesPrevistas > 0
                            ? (dosesPrevistas == 1
                                  ? t.cronograma_modal.btn_gerar_uma
                                  : t.cronograma_modal.btn_gerar_varias(
                                      qtd: dosesPrevistas,
                                    ))
                            : t.cronograma_modal.btn_informe_qtd,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> gerarDoses({int? limite, double? volumeDisponivelMl}) async {
    setState(() => carregando = true);
    try {
      String textoDoseAjustada = widget.medicamento['detalhes_dose'] ?? '';
      double doseSemanal = (widget.medicamento['dose_semanal'] as num)
          .toDouble();
      double concentracao = (widget.medicamento['concentracao_mg_ml'] as num)
          .toDouble();

      String tipoFreq = widget.medicamento['tipo_frequencia'] ?? 'intervalo';
      List<int> diasSemana = [];
      if (widget.medicamento['dias_semana'] != null &&
          widget.medicamento['dias_semana'].toString().isNotEmpty) {
        diasSemana = widget.medicamento['dias_semana']
            .toString()
            .split(',')
            .map((e) => int.parse(e))
            .toList();
      }

      int intervalo = widget.medicamento['intervalo_dias'] ?? 1;

      double fator = 0;
      if (tipoFreq == 'dias_semana' && diasSemana.isNotEmpty) {
        fator = doseSemanal / diasSemana.length;
      } else {
        fator = (intervalo == 3)
            ? (doseSemanal / 2)
            : ((doseSemanal / 7) * intervalo);
      }

      double doseMg = fator;
      double volumeMl = doseMg / concentracao;
      double doseUi = volumeMl * 100;

      if (textoDoseAjustada.isEmpty) {
        textoDoseAjustada =
            '${doseMg.toStringAsFixed(2).replaceAll('.', ',')} mg / ${doseUi.toStringAsFixed(2).replaceAll('.', ',')} UI';
      }

      int totalDoses = 20;
      if (!widget.medicamento['nome'].toString().startsWith('Mix')) {
        double volTotal =
            volumeDisponivelMl ??
            ((widget.medicamento['volume_frasco_ml'] as num).toDouble() *
                (widget.medicamento['quantidade_ampolas'] as num).toInt());
        totalDoses = (volTotal / volumeMl).floor();
        if (totalDoses < 1) totalDoses = 1;
      }

      String regiaoBase = widget.medicamento['regiao_rodizio'] ?? 'Barriga';
      List<String> locaisRodizio = _obterListaRodizio(regiaoBase);
      List<dynamic> loteAplicacoes = [];

      int indiceInicial = 0;
      Set<String> locaisOcupadosGlobais = {};

      try {
        final usuarioId = supabase.auth.currentUser!.id;
        final historico = await supabase
            .from('cronograma')
            .select('data_aplicacao, local_aplicacao')
            .eq('user_id', usuarioId)
            .order('data_aplicacao', ascending: false);

        for (var item in historico) {
          String data = item['data_aplicacao'].toString();
          String local = item['local_aplicacao'].toString();
          locaisOcupadosGlobais.add('$data|$local');
        }

        for (var item in historico) {
          String localSalvo = item['local_aplicacao'].toString();
          int indexEncontrado = locaisRodizio.indexOf(localSalvo);
          if (indexEncontrado != -1) {
            indiceInicial = (indexEncontrado + 1) % locaisRodizio.length;
            break;
          }
        }
      } catch (e) {
        debugPrint('Erro ao buscar histórico de colisões: $e');
      }

      DateTime dataBase = DateTime.parse(
        widget.medicamento['data_inicio'].toString(),
      );

      DateTime proximoDiaValido(DateTime atual, List<int> diasValidos) {
        DateTime prox = atual.add(const Duration(days: 1));
        while (!diasValidos.contains(prox.weekday)) {
          prox = prox.add(const Duration(days: 1));
        }
        return prox;
      }

      try {
        final ultimoDesteMed = await supabase
            .from('cronograma')
            .select('data_aplicacao')
            .eq('medicamento_id', widget.medicamento['id'])
            .eq('status_aplicado', true)
            .order('data_aplicacao', ascending: false)
            .limit(1);

        if (ultimoDesteMed.isNotEmpty) {
          DateTime ultimaData = DateTime.parse(
            ultimoDesteMed.first['data_aplicacao'].toString(),
          );
          if (tipoFreq == 'dias_semana' && diasSemana.isNotEmpty) {
            dataBase = proximoDiaValido(ultimaData, diasSemana);
          } else {
            dataBase = ultimaData.add(Duration(days: intervalo));
          }
        } else {
          if (tipoFreq == 'dias_semana' && diasSemana.isNotEmpty) {
            if (!diasSemana.contains(dataBase.weekday)) {
              dataBase = proximoDiaValido(
                dataBase.subtract(const Duration(days: 1)),
                diasSemana,
              );
            }
          }
        }
      } catch (e) {
        debugPrint('Erro ao buscar continuidade: $e');
      }

      String horaStr = widget.medicamento['hora_aplicacao'] ?? '08:00';
      int horaDisp = int.parse(horaStr.split(':')[0]);
      int minDisp = int.parse(horaStr.split(':')[1]);

      for (int i = 0; i < totalDoses; i++) {
        if (limite != null && i >= limite) break;

        String dataIso = dataBase.toIso8601String().split('T')[0];
        String localAtual =
            locaisRodizio[(indiceInicial + i) % locaisRodizio.length];

        int tentativas = 0;
        while (locaisOcupadosGlobais.contains('$dataIso|$localAtual') &&
            tentativas < locaisRodizio.length) {
          indiceInicial++;
          localAtual =
              locaisRodizio[(indiceInicial + i) % locaisRodizio.length];
          tentativas++;
        }

        locaisOcupadosGlobais.add('$dataIso|$localAtual');

        DateTime dataHoraExata = DateTime(
          dataBase.year,
          dataBase.month,
          dataBase.day,
          horaDisp,
          minDisp,
        );

        loteAplicacoes.add({
          'medicamento_id': widget.medicamento['id'],
          'data_aplicacao': dataBase.toIso8601String().split('T')[0],
          'dose_ajustada': textoDoseAjustada,
          'local_aplicacao': localAtual,
          'status_aplicado': false,
        });

        if (tipoFreq == 'dias_semana' && diasSemana.isNotEmpty) {
          dataBase = proximoDiaValido(dataBase, diasSemana);
        } else {
          dataBase = dataBase.add(Duration(days: intervalo));
        }
      }

      final usuarioId = supabase.auth.currentUser!.id;
      for (var aplicacao in loteAplicacoes) {
        aplicacao['user_id'] = usuarioId;
      }

      await supabase.from('cronograma').insert(loteAplicacoes);
      await atualizarAlarmesNativos(); // 👈 Sincroniza apenas as próximas 60 de forma segura

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cronograma gerado com sucesso!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
        );
      }
    }
    setState(() => carregando = false);
  }

  Future<void> alternarStatusDose(
    Map<String, dynamic> doseClicada,
    List<dynamic> todasDoses,
  ) async {
    bool statusAtual = doseClicada['status_aplicado'] == true;

    if (!statusAtual) {
      final primeiraPendente = todasDoses.firstWhere(
        (d) => d['status_aplicado'] == false,
        orElse: () => null,
      );

      if (primeiraPendente != null &&
          primeiraPendente['id'] != doseClicada['id']) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Row(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.orange,
                    size: 28,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Ação Bloqueada',
                    style: TextStyle(color: Colors.orange),
                  ),
                ],
              ),
              content: const Text(
                'Não é possível pular injeções.\n\nPor favor, conclua a próxima dose pendente (a mais antiga no topo da lista) antes de avançar para datas futuras.',
              ),
              actions: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Entendido'),
                ),
              ],
            ),
          );
        }
        return;
      }

      bool? confirmar = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text(
            'Confirmar Aplicação',
            style: TextStyle(color: Colors.green),
          ),
          content: Text(
            'Confirma que aplicou a dose de hoje neste exato local?\n\n📍 ${doseClicada['local_aplicacao']}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text(
                'Confirmar',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );

      if (confirmar != true) return;
    } else {
      bool? desfazer = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text(
            'Desfazer Aplicação',
            style: TextStyle(color: Colors.red),
          ),
          content: const Text(
            'Deseja desmarcar esta aplicação e devolvê-la para a lista de pendentes?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text(
                'Desfazer',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );

      if (desfazer != true) return;
    }

    try {
      await supabase
          .from('cronograma')
          .update({'status_aplicado': !statusAtual})
          .eq('id', doseClicada['id']);
      setState(() {});
      atualizarAlarmesNativos(); // 👈 Garante que a fila ande e novos alarmes sejam agendados
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _limparCronograma() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'Limpar Cronograma',
          style: TextStyle(color: Colors.red),
        ),
        content: const Text(
          'Deseja apagar todas as datas agendadas para este medicamento?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Limpar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmar != true) return;
    setState(() => carregando = true);

    try {
      await supabase.from('cronograma').delete().match({
        'medicamento_id': widget.medicamento['id'],
        'status_aplicado': false,
      });
      await atualizarAlarmesNativos();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Doses futuras apagadas! O histórico foi preservado.',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
        );
      }
    }
    setState(() => carregando = false);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: obterCronograma(),
      builder: (context, snapshot) {
        final doses = snapshot.data ?? [];
        final totalPendentes = doses
            .where((d) => d['status_aplicado'] != true)
            .length;
        final temPendentes = totalPendentes > 0;
        final estaCarregando =
            snapshot.connectionState == ConnectionState.waiting || carregando;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              t.cronograma.titulo(nome: widget.medicamento['nome'].toString()),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.delete_sweep),
                tooltip: 'Limpar Cronograma',
                onPressed: _limparCronograma,
              ),
            ],
          ),
          floatingActionButton: (estaCarregando || temPendentes)
              ? null
              : FloatingActionButton.extended(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.primaryDarkText,
                  elevation: 0,
                  icon: const Icon(Icons.add_alarm_rounded),
                  label: Text(
                    t.cronograma.btn_gerar_novo,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  onPressed: _abrirDialogoGeracao,
                ),
          body: SafeArea(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceHighlight,
                    border: Border(
                      bottom: BorderSide(color: AppColors.borderHighlight),
                    ),
                  ),
                  child: Text(
                    t.complementos.seringa_intervalo(
                      seringa: widget.medicamento['seringa_ui'],
                      dias: widget.medicamento['intervalo_dias'],
                    ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                Expanded(
                  child: estaCarregando
                      ? const Center(child: CircularProgressIndicator())
                      : doses.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  t.cronograma.nenhum_gerado,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton.icon(
                                    onPressed: _abrirDialogoGeracao,
                                    icon: const Icon(
                                      Icons.calendar_month,
                                      color: Colors.white,
                                    ),
                                    label: Text(
                                      t.cronograma.btn_gerar,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green[700],
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: doses.length,
                          itemBuilder: (context, index) {
                            final dose = doses[index];
                            final partesData = dose['data_aplicacao']
                                .toString()
                                .split('-');
                            final dataFormatada =
                                '${partesData[2]}/${partesData[1]}/${partesData[0]}';
                            final bool isUltimasDuas =
                                index >= totalPendentes - 2 &&
                                index < totalPendentes;
                            final bool isPendenteEFinal =
                                isUltimasDuas &&
                                dose['status_aplicado'] != true;

                            final bool aplicado =
                                dose['status_aplicado'] == true;
                            final Color corFundo = aplicado
                                ? AppColors.surfaceInner
                                : (isPendenteEFinal
                                      ? AppColors.error.withValues(alpha: 0.12)
                                      : AppColors.surface);
                            final Color corBorda = aplicado
                                ? AppColors.success.withValues(alpha: 0.35)
                                : (isPendenteEFinal
                                      ? AppColors.error
                                      : AppColors.border);
                            final Color corTitulo = aplicado
                                ? AppColors.textMuted
                                : (isPendenteEFinal
                                      ? AppColors.error
                                      : AppColors.textPrimary);

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              color: corFundo,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                                side: BorderSide(
                                  color: corBorda,
                                  width: isPendenteEFinal ? 1.5 : 1,
                                ),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                onTap: () => alternarStatusDose(dose, doses),
                                leading: Icon(
                                  aplicado
                                      ? Icons.check_circle_rounded
                                      : (isPendenteEFinal
                                            ? Icons.warning_amber_rounded
                                            : Icons.circle_outlined),
                                  color: aplicado
                                      ? AppColors.success
                                      : (isPendenteEFinal
                                            ? AppColors.error
                                            : AppColors.textMuted),
                                  size: 28,
                                ),
                                title: Text(
                                  dataFormatada,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                    decoration: aplicado
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: corTitulo,
                                  ),
                                ),
                                subtitle: aplicado
                                    ? Text(
                                        '${dose['dose_ajustada']}\nLocal: ${dose['local_aplicacao']}',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: AppColors.textMuted,
                                        ),
                                      )
                                    : Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 4),
                                          _formatarTextoDose(
                                            '${dose['dose_ajustada']}',
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Local: ${dose['local_aplicacao']}',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: isPendenteEFinal
                                                  ? AppColors.error
                                                  : AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                isThreeLine: true,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class VisualizadorImagemEcra extends StatelessWidget {
  final String caminhoImagem;
  final String titulo;
  const VisualizadorImagemEcra({
    super.key,
    required this.caminhoImagem,
    required this.titulo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          boundaryMargin: const EdgeInsets.all(20),
          minScale: 0.5,
          maxScale: 4.0,
          child: Image.asset(
            caminhoImagem,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.broken_image, size: 64, color: Colors.grey),
                const SizedBox(height: 12),
                Text(
                  t.visualizador.erro_imagem,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GuiaFaqEcra extends StatefulWidget {
  final bool obrigatorio;
  const GuiaFaqEcra({super.key, this.obrigatorio = false});
  @override
  State<GuiaFaqEcra> createState() => _GuiaFaqEcraState();
}

class _GuiaFaqEcraState extends State<GuiaFaqEcra> {
  bool _aceitouTermos = false;
  bool _chegouAoFim = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_verificarScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients &&
          _scrollController.position.maxScrollExtent <= 0) {
        setState(() => _chegouAoFim = true);
      }
    });
  }

  void _verificarScroll() {
    if (_scrollController.hasClients &&
        _scrollController.offset >=
            _scrollController.position.maxScrollExtent - 50 &&
        !_chegouAoFim) {
      setState(() => _chegouAoFim = true);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildExpandableCard({
    required String titulo,
    required Color cor,
    required IconData icone,
    required Widget conteudo,
  }) {
    if (widget.obrigatorio) {
      return Card(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: cor.withValues(alpha: 0.35)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icone, color: cor, size: 24),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      titulo,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: cor,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: 8),
              conteudo,
            ],
          ),
        ),
      );
    }
    return Card(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: cor.withValues(alpha: 0.35)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: cor,
          collapsedIconColor: cor,
          leading: Icon(icone, color: cor, size: 24),
          title: Text(
            titulo,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: cor,
            ),
          ),
          children: [
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: 16,
                top: 12,
              ),
              child: conteudo,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageButton({
    required BuildContext context,
    required String titulo,
    required IconData icone,
    required String caminhoImagem,
  }) {
    return Card(
      color: AppColors.surfaceInner,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ListTile(
        leading: Icon(icone, color: AppColors.primary),
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontSize: 14,
          ),
        ),
        trailing: const Icon(Icons.zoom_in_rounded, color: AppColors.warning),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VisualizadorImagemEcra(
              caminhoImagem: caminhoImagem,
              titulo: titulo,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDicionarioItem(String termo, String definicao) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
            height: 1.4,
          ),
          children: [
            TextSpan(
              text: '• $termo: ',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            TextSpan(text: definicao),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !widget.obrigatorio,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: !widget.obrigatorio,
          title: Text(
            t.guia.titulo,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            if (widget.obrigatorio)
              IconButton(
                icon: const Icon(Icons.logout),
                tooltip: t.guia.tooltip_sair,
                onPressed: () => sairDaConta(context),
              ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  children: [
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.termos_titulo,
                      cor: AppColors.warning,
                      icone: Icons.gavel_rounded,
                      conteudo: Text(
                        t.guia_conteudo.termos_texto,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.aviso_titulo,
                      cor: AppColors.error,
                      icone: Icons.warning_amber_rounded,
                      conteudo: Text(
                        t.guia_conteudo.aviso_texto,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.higiene_titulo,
                      cor: AppColors.textPrimary,
                      icone: Icons.clean_hands_rounded,
                      conteudo: Text(
                        t.guia_conteudo.higiene_texto,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.como_usar_titulo,
                      cor: AppColors.primary,
                      icone: Icons.help_center_rounded,
                      conteudo: Text(
                        t.guia_conteudo.como_usar_texto,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.cerebro_titulo,
                      cor: AppColors.success,
                      icone: Icons.biotech_rounded,
                      conteudo: Text(
                        t.guia_conteudo.cerebro_texto,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.notificacoes_titulo,
                      cor: AppColors.primary,
                      icone: Icons.notifications_active_rounded,
                      conteudo: Text(
                        t.guia_conteudo.notificacoes_texto,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.seringas_titulo,
                      cor: AppColors.warning,
                      icone: Icons.vaccines_rounded,
                      conteudo: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.guia_conteudo.seringas_subtitulo,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _buildImageButton(
                            context: context,
                            titulo: t.guia_conteudo.seringas_btn,
                            icone: Icons.science_outlined,
                            caminhoImagem:
                                'assets/regiao/agulhas_seringas.webp',
                          ),
                          const SizedBox(height: 12),
                          Text(
                            t.guia_conteudo.seringas_texto1,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            t.guia_conteudo.seringas_texto2,
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.4,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            t.guia_conteudo.seringas_texto3,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            t.guia_conteudo.seringas_texto4,
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.4,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.mapas_titulo,
                      cor: AppColors.primary,
                      icone: Icons.map_rounded,
                      conteudo: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.error.withValues(alpha: 0.12),
                              border: Border.all(
                                color: AppColors.error.withValues(alpha: 0.4),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.warning_amber_rounded,
                                      color: AppColors.error,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        t.guia_conteudo.mapas_alerta_titulo,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.error,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  t.guia_conteudo.mapas_alerta_texto,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            t.guia_conteudo.mapas_subtitulo,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _buildImageButton(
                            context: context,
                            titulo: t.guia_conteudo.mapas_btn1,
                            icone: Icons.accessibility_new,
                            caminhoImagem: 'assets/regiao/barriga.webp',
                          ),
                          _buildImageButton(
                            context: context,
                            titulo: t.guia_conteudo.mapas_btn2,
                            icone: Icons.airline_seat_flat_angled,
                            caminhoImagem: 'assets/regiao/flancos.webp',
                          ),
                          _buildImageButton(
                            context: context,
                            titulo: t.guia_conteudo.mapas_btn3,
                            icone: Icons.directions_run,
                            caminhoImagem: 'assets/regiao/gluteos.webp',
                          ),
                          _buildImageButton(
                            context: context,
                            titulo: t.guia_conteudo.mapas_btn4,
                            icone: Icons.boy,
                            caminhoImagem:
                                'assets/regiao/coxa_vastolateral.webp',
                          ),
                          _buildImageButton(
                            context: context,
                            titulo: t.guia_conteudo.mapas_btn5,
                            icone: Icons.shutter_speed_sharp,
                            caminhoImagem: 'assets/regiao/deltoide.webp',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildExpandableCard(
                      titulo: t.guia_conteudo.dicionario_titulo,
                      cor: const Color(0xFFC084FC),
                      icone: Icons.menu_book_rounded,
                      conteudo: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.guia_conteudo.dicionario_subtitulo,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            t.guia_conteudo.dic_cat1,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                          const SizedBox(height: 4),
                          _buildDicionarioItem(
                            'Shape',
                            'O corpo, a sua condição física atual.',
                          ),
                          _buildDicionarioItem(
                            'BF (Body Fat)',
                            'Percentual de gordura corporal. Quanto menor, mais "seco" e definido fica.',
                          ),
                          _buildDicionarioItem(
                            'Pump',
                            'O inchaço e a sensação de músculo cheio de sangue logo após o exercício.',
                          ),
                          _buildDicionarioItem(
                            'Fibrado / Seco',
                            'Corpo com percentual de gordura muito baixo, mostrando muita definição muscular.',
                          ),
                          _buildDicionarioItem(
                            'Retido',
                            'Corpo inchado por excesso de líquidos, escondendo a definição dos músculos.',
                          ),
                          _buildDicionarioItem(
                            'Mamute / Monstro',
                            'Pessoa extremamente musculosa e forte.',
                          ),
                          _buildDicionarioItem(
                            'Fordo',
                            'Forte e Gordo. Tem muito volume muscular e força bruta, mas o BF é alto e não tem definição.',
                          ),
                          _buildDicionarioItem(
                            'Frango',
                            'Quem foge do treino, pega pouco peso, foca só nos braços ou não tem dedicação.',
                          ),
                          const SizedBox(height: 12),
                          Text(
                            t.guia_conteudo.dic_cat2,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                          const SizedBox(height: 4),
                          _buildDicionarioItem(
                            'Treinar fofo',
                            'Fazer o exercício sem esforço real, parando muito antes de cansar.',
                          ),
                          _buildDicionarioItem(
                            'Ir até a falha',
                            'Fazer o exercício até o músculo travar e não aguentar mais nenhuma repetição.',
                          ),
                          _buildDicionarioItem(
                            'Bater PR',
                            'Bater o seu recorde pessoal (Personal Record) de carga num exercício.',
                          ),
                          _buildDicionarioItem(
                            'Cardio',
                            'Exercícios aeróbicos (esteira, bicicleta, escada).',
                          ),
                          _buildDicionarioItem(
                            'AEJ',
                            'Aeróbico em Jejum (fazer o cardio logo após acordar, antes da primeira refeição).',
                          ),
                          const SizedBox(height: 12),
                          Text(
                            t.guia_conteudo.dic_cat3,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                          const SizedBox(height: 4),
                          _buildDicionarioItem(
                            'Bater os macros',
                            'Atingir a meta exata de proteínas, carboidratos e gorduras do dia.',
                          ),
                          _buildDicionarioItem(
                            'Bulking (ou Off)',
                            'Fase de comer bastante (superávit calórico) para ganhar volume e massa muscular.',
                          ),
                          _buildDicionarioItem(
                            'Cutting',
                            'Fase de comer menos (déficit calórico) para perder gordura e "secar".',
                          ),
                          _buildDicionarioItem(
                            'Ref livre',
                            'Uma refeição fora da dieta (antigo "dia do lixo", mas restrito a apenas uma refeição isolada).',
                          ),
                          const SizedBox(height: 12),
                          Text(
                            t.guia_conteudo.dic_cat4,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                          const SizedBox(height: 4),
                          _buildDicionarioItem(
                            'Bateu',
                            'Quando o hormônio ou pré-treino atinge o pico no sangue e os efeitos começam a ser sentidos de forma clara.',
                          ),
                          _buildDicionarioItem(
                            'Inflamou / Empedrou',
                            'Quando o óleo da injeção não é absorvido rapidamente, criando um nódulo rígido e dolorido sob a pele.',
                          ),
                          _buildDicionarioItem(
                            'Blast',
                            'Fase de ataque. Período a usar doses altas e combinadas de esteroides para ganho máximo ou perda extrema num curto espaço de tempo.',
                          ),
                          _buildDicionarioItem(
                            'Cruise',
                            'Fase de cruzeiro (manutenção). Uso de doses baixas para manter os ganhos e deixar os exames de saúde normalizarem.',
                          ),
                          _buildDicionarioItem(
                            'Empilhar (Stack)',
                            'Misturar dois ou mais compostos diferentes na mesma fase (ex: Testosterona + Masteron).',
                          ),
                          _buildDicionarioItem(
                            'Suco / Danone',
                            'Gírias gerais e camufladas para esteroides anabolizantes.',
                          ),
                          _buildDicionarioItem(
                            'Trembo',
                            'Trembolona, um dos anabolizantes mais fortes, perigosos e com severos efectos psicológicos.',
                          ),
                          _buildDicionarioItem(
                            'Fake Natty',
                            'O "falso natural", aquele que usa hormônios mas afirma na internet que conquistou o corpo só com dieta e treino.',
                          ),
                          _buildDicionarioItem(
                            'Bolar / Bolado',
                            'O ato de usar anabolizantes, ou a pessoa que está fisicamente sob o efeito evidente deles.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.obrigatorio)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    border: Border(
                      top: BorderSide(color: AppColors.border, width: 1),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!_chegouAoFim)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Text(
                              t.guia.aviso_scroll,
                              style: const TextStyle(
                                color: AppColors.error,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: Checkbox(
                                value: _aceitouTermos,
                                activeColor: AppColors.success,
                                onChanged: _chegouAoFim
                                    ? (val) {
                                        setState(
                                          () => _aceitouTermos = val ?? false,
                                        );
                                      }
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                t.guia.texto_aceite,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: _chegouAoFim
                                      ? AppColors.textPrimary
                                      : AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _aceitouTermos
                                ? () async {
                                    final usuarioId = Supabase
                                        .instance
                                        .client
                                        .auth
                                        .currentUser!
                                        .id;
                                    try {
                                      await Supabase.instance.client
                                          .from('aceites_termos')
                                          .insert({'user_id': usuarioId});
                                      if (mounted) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(t.guia.msg_sucesso),
                                            backgroundColor: Colors.green,
                                          ),
                                        );
                                        Navigator.pop(context);
                                      }
                                    } catch (e) {
                                      if (mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  '${t.guia.msg_erro}$e',
                                                ),
                                                backgroundColor: Colors.red,
                                              ),
                                            );
                                      }
                                    }
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green[700],
                              disabledBackgroundColor: Colors.grey[300],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              t.guia.btn_aceitar,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class DataInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (oldValue.text.length > newValue.text.length) return newValue;
    final textoLimpo = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    String novoTexto = '';
    for (int i = 0; i < textoLimpo.length; i++) {
      if (i == 2 || i == 4) novoTexto += '/';
      novoTexto += textoLimpo[i];
    }
    if (novoTexto.length > 10) novoTexto = novoTexto.substring(0, 10);
    return TextEditingValue(
      text: novoTexto,
      selection: TextSelection.collapsed(offset: novoTexto.length),
    );
  }
}

class PerfilEcra extends StatefulWidget {
  final bool obrigatorio;
  const PerfilEcra({super.key, this.obrigatorio = false});
  @override
  State<PerfilEcra> createState() => _PerfilEcraState();
}

class _PerfilEcraState extends State<PerfilEcra> {
  final supabase = Supabase.instance.client;
  final _formKey = GlobalKey<FormState>();
  bool carregando = true;

  final nomeCtrl = TextEditingController();
  final dataCtrl = TextEditingController();
  final pesoCtrl = TextEditingController();
  String? generoSelecionado;

  @override
  void initState() {
    super.initState();
    _carregarPerfil();
  }

  @override
  void dispose() {
    nomeCtrl.dispose();
    dataCtrl.dispose();
    pesoCtrl.dispose();
    super.dispose();
  }

  Future<void> _carregarPerfil() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;
    try {
      final res = await supabase
          .from('perfis')
          .select()
          .eq('id', userId)
          .maybeSingle();
      if (res != null) {
        setState(() {
          nomeCtrl.text = res['nome'] ?? '';
          generoSelecionado = res['genero'];

          if (res['peso'] != null) {
            pesoCtrl.text = res['peso'].toString();
          }

          if (res['data_nascimento'] != null) {
            final partes = res['data_nascimento'].toString().split('-');
            if (partes.length == 3) {
              dataCtrl.text = '${partes[2]}/${partes[1]}/${partes[0]}';
            }
          }
        });
      }
    } catch (e) {
      debugPrint('Erro ao carregar perfil: $e');
    }
    setState(() => carregando = false);
  }

  Future<void> _salvarPerfil() async {
    if (!_formKey.currentState!.validate()) return;
    if (generoSelecionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, selecione o sexo biológico.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (dataCtrl.text.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Digite uma data de nascimento válida (DD/MM/AAAA).'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => carregando = true);
    final userId = supabase.auth.currentUser!.id;

    try {
      final partes = dataCtrl.text.split('/');
      final dataFormatadaBanco = '${partes[2]}-${partes[1]}-${partes[0]}';

      double? pesoNum;
      if (pesoCtrl.text.isNotEmpty) {
        final pesoString = pesoCtrl.text.replaceAll(',', '.');
        pesoNum = double.tryParse(pesoString);
      }

      await supabase.from('perfis').upsert({
        'id': userId,
        'nome': nomeCtrl.text.trim(),
        'genero': generoSelecionado,
        'data_nascimento': dataFormatadaBanco,
        'peso': pesoNum,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Perfil salvo com sucesso!'),
            backgroundColor: Colors.green,
          ),
        );
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao salvar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
    setState(() => carregando = false);
  }

  Future<void> _escolherData() async {
    DateTime dataInicial = DateTime(1990);
    if (dataCtrl.text.length == 10) {
      try {
        final p = dataCtrl.text.split('/');
        dataInicial = DateTime(
          int.parse(p[2]),
          int.parse(p[1]),
          int.parse(p[0]),
        );
      } catch (_) {}
    }
    final DateTime? selecionada = await showDatePicker(
      context: context,
      initialDate: dataInicial,
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            onPrimary: AppColors.primaryDarkText,
            surface: AppColors.surface,
            onSurface: AppColors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (selecionada != null) {
      setState(() {
        dataCtrl.text =
            '${selecionada.day.toString().padLeft(2, '0')}/${selecionada.month.toString().padLeft(2, '0')}/${selecionada.year}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !widget.obrigatorio,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: !widget.obrigatorio,
          title: Text(
            t.perfil.titulo,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            if (widget.obrigatorio)
              IconButton(
                icon: const Icon(Icons.logout),
                tooltip: 'Sair do App',
                onPressed: () => sairDaConta(context),
              ),
          ],
        ),
        body: SafeArea(
          child: carregando
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      children: [
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.navPillActive,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.borderHighlight,
                              ),
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              size: 48,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          t.perfil.dados_biologicos,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          t.perfil.descricao_biologicos,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ListenableBuilder(
                          listenable: SubscriptionService.instance,
                          builder: (context, _) {
                            final sub = SubscriptionService.instance;
                            final isPro = sub.isPro;
                            final isEarly = sub.isEarlyAdopterActive;

                            return Card(
                              color: isPro
                                  ? AppColors.surfaceHighlight
                                  : AppColors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: BorderSide(
                                  color: isPro
                                      ? AppColors.primary
                                      : AppColors.border,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          isPro
                                              ? Icons.workspace_premium_rounded
                                              : Icons.lock_open_rounded,
                                          color: isPro
                                              ? AppColors.primary
                                              : AppColors.textSecondary,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            isPro
                                                ? t.pro.title
                                                : 'Plano Gratuito (Free)',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 15,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (isEarly) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        t.pro.earlyAdopterBanner,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: AppColors.success,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                    if (!isPro) ...[
                                      const SizedBox(height: 10),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const PaywallEcra(),
                                            ),
                                          );
                                        },
                                        child: Text(t.pro.softPaywall.cta),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: nomeCtrl,
                          decoration: InputDecoration(
                            labelText: t.perfil.nome,
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.person),
                          ),
                          validator: (val) =>
                              val == null || val.isEmpty ? 'Obrigatório' : null,
                        ),
                        const SizedBox(height: 16),

                        TextFormField(
                          controller: pesoCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: t.perfil.peso,
                            hintText: 'Ex: 107.5',
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.scale),
                          ),
                        ),
                        const SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          initialValue: generoSelecionado,
                          decoration: InputDecoration(
                            labelText: t.perfil.sexo,
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.wc),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'Masculino',
                              child: Text(t.complementos.masculino),
                            ),
                            DropdownMenuItem(
                              value: 'Feminino',
                              child: Text(t.complementos.feminino),
                            ),
                          ],
                          onChanged: (val) =>
                              setState(() => generoSelecionado = val),
                          validator: (val) =>
                              val == null ? 'Obrigatório' : null,
                        ),
                        const SizedBox(height: 16),

                        DropdownButtonFormField<AppLocale?>(
                          initialValue: LocaleSettings.currentLocale,
                          decoration: InputDecoration(
                            labelText: t.perfil.idioma,
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.language),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: AppLocale.pt,
                              child: Text('Português'),
                            ),
                            DropdownMenuItem(
                              value: AppLocale.en,
                              child: Text('English'),
                            ),
                            DropdownMenuItem(
                              value: AppLocale.es,
                              child: Text('Español'),
                            ),
                          ],
                          onChanged: (AppLocale? novoIdioma) async {
                            if (novoIdioma != null) {
                              LocaleSettings.setLocale(novoIdioma);
                              final prefs =
                                  await SharedPreferences.getInstance();
                              await prefs.setString(
                                'app_locale',
                                novoIdioma.languageTag,
                              );
                              setState(() {});
                            }
                          },
                        ),
                        const SizedBox(height: 16),

                        TextFormField(
                          controller: dataCtrl,
                          keyboardType: TextInputType.number,
                          inputFormatters: [DataInputFormatter()],
                          decoration: InputDecoration(
                            labelText: t.perfil.data_nascimento,
                            hintText: 'Ex: 15/08/1985',
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.cake),
                            suffixIcon: IconButton(
                              icon: const Icon(
                                Icons.calendar_month_rounded,
                                color: AppColors.primary,
                              ),
                              tooltip: 'Escolher no Calendário',
                              onPressed: _escolherData,
                            ),
                          ),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return 'Obrigatório';
                            }
                            if (val.length != 10) return 'Data incompleta';
                            return null;
                          },
                        ),
                        const SizedBox(height: 28),
                        ElevatedButton.icon(
                          onPressed: _salvarPerfil,
                          icon: const Icon(Icons.save_rounded),
                          label: Text(t.perfil.btn_salvar),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class BiometriaEcra extends StatefulWidget {
  const BiometriaEcra({super.key});

  @override
  State<BiometriaEcra> createState() => _BiometriaEcraState();
}

class _BiometriaEcraState extends State<BiometriaEcra> {
  final LocalAuthentication auth = LocalAuthentication();
  bool _autenticando = false;
  String _mensagemErro = '';

  @override
  void initState() {
    super.initState();
    _verificarEAutenticar();
  }

  Future<void> _verificarEAutenticar() async {
    setState(() {
      _autenticando = true;
      _mensagemErro = '';
    });

    try {
      final List<BiometricType> biometrias = await auth
          .getAvailableBiometrics();

      if (biometrias.isEmpty) {
        _irParaDashboard();
        return;
      }

      final bool autenticado = await auth.authenticate(
        localizedReason: t.biometria.motivo,
      );

      if (autenticado) {
        _irParaDashboard();
      } else {
        setState(() {
          _autenticando = false;
          _mensagemErro = t.biometria.erro_cancelado;
        });
      }
    } catch (e) {
      setState(() {
        _autenticando = false;
        _mensagemErro = t.biometria.erro_sensor;
      });
    }
  }

  void _irParaDashboard() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const MainShell(
          inicioPage: DashboardEcra(),
          tratamentoPage: SetupEcra(),
          ferramentasPage: CalculadoraReconstituicaoEcra(),
          perfilPage: PerfilEcra(),
        ),
      ),
    );
  }

  Future<void> _usarSenhaDoApp() async {
    await sairDaConta(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.navPillActive,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.borderHighlight),
                ),
                child: const Icon(
                  Icons.fingerprint_rounded,
                  size: 64,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                t.biometria.titulo,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.biometria.subtitulo,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 32),
              if (_autenticando)
                const CircularProgressIndicator(color: AppColors.primary)
              else ...[
                if (_mensagemErro.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      _mensagemErro,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.warning,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ElevatedButton.icon(
                  onPressed: _verificarEAutenticar,
                  icon: const Icon(Icons.fingerprint_rounded),
                  label: Text(t.biometria.btn_biometria),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _usarSenhaDoApp,
                  icon: const Icon(Icons.password_rounded),
                  label: Text(t.biometria.btn_senha),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
