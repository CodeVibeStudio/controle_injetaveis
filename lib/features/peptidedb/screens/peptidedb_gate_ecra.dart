import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../models/peptidedb_models.dart';
import '../services/peptidedb_service.dart';
import '../widgets/peptidedb_banner.dart';
import 'peptidedb_base_ecra.dart';

class PeptideDbGateEcra extends StatefulWidget {
  const PeptideDbGateEcra({super.key});

  @override
  State<PeptideDbGateEcra> createState() => _PeptideDbGateEcraState();
}

class _PeptideDbGateEcraState extends State<PeptideDbGateEcra> {
  final _service = PeptideDbService();
  final _formKey = GlobalKey<FormState>();
  final _ufCtrl = TextEditingController();
  final _registroCtrl = TextEditingController();

  String _conselho = 'CRM';
  bool _carregando = true;
  bool _enviando = false;
  PerfilProfissional? _perfil;

  final _conselhos = const ['CRM', 'CRF', 'CRN', 'CRO', 'COREN'];

  @override
  void initState() {
    super.initState();
    _verificarAcesso();
  }

  @override
  void dispose() {
    _ufCtrl.dispose();
    _registroCtrl.dispose();
    super.dispose();
  }

  Future<void> _verificarAcesso() async {
    setState(() => _carregando = true);
    try {
      final p = await _service.obterPerfilProfissional();
      if (mounted) {
        setState(() {
          _perfil = p;
          if (p != null) {
            if (p.conselho != null && _conselhos.contains(p.conselho)) {
              _conselho = p.conselho!;
            }
            _ufCtrl.text = p.uf ?? '';
            _registroCtrl.text = p.numeroRegistro ?? '';
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao verificar acesso: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
    if (mounted) setState(() => _carregando = false);
  }

  Future<void> _solicitar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enviando = true);
    try {
      await _service.solicitarVerificacao(
        conselho: _conselho,
        uf: _ufCtrl.text.trim(),
        numeroRegistro: _registroCtrl.text.trim(),
      );
      await _verificarAcesso();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Solicitação enviada! Aguarde a validação do registro.'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao enviar solicitação: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
    if (mounted) setState(() => _enviando = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_carregando) {
      return Scaffold(
        appBar: AppBar(title: const Text('PeptideDB BR')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_perfil != null && _perfil!.isVerificado) {
      return const PeptideDbBaseEcra();
    }

    final bool jaSolicitou = _perfil != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PeptideDB BR',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const PeptideDbBanner(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: const BoxDecoration(
                              color: AppColors.navPillActive,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              jaSolicitou
                                  ? Icons.hourglass_top_rounded
                                  : Icons.lock_outline_rounded,
                              size: 36,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            jaSolicitou
                                ? 'Verificação em Análise'
                                : 'Acesso Profissional Restrito',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            jaSolicitou
                                ? 'Recebemos seu registro (${_perfil!.conselho}/${_perfil!.uf} ${_perfil!.numeroRegistro}). Assim que for validado, os 117 compostos, o motor de misturas e o assistente clínico serão liberados automaticamente.'
                                : 'O módulo PeptideDB BR é destinado exclusivamente a profissionais de saúde habilitados. Informe seu conselho de classe para solicitar a liberação.',
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: AppColors.textSecondary,
                              height: 1.45,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DropdownButtonFormField<String>(
                            initialValue: _conselho,
                            decoration: const InputDecoration(
                              labelText: 'Conselho Profissional',
                            ),
                            items: _conselhos
                                .map(
                                  (c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(c),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) setState(() => _conselho = v);
                            },
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              SizedBox(
                                width: 100,
                                child: TextFormField(
                                  controller: _ufCtrl,
                                  maxLength: 2,
                                  textCapitalization:
                                      TextCapitalization.characters,
                                  decoration: const InputDecoration(
                                    labelText: 'UF',
                                    hintText: 'MG',
                                    counterText: '',
                                  ),
                                  validator: (v) =>
                                      v == null || v.trim().length != 2
                                          ? 'UF'
                                          : null,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextFormField(
                                  controller: _registroCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Número do Registro',
                                    hintText: 'Ex: 123456',
                                  ),
                                  validator: (v) =>
                                      v == null || v.trim().length < 3
                                          ? 'Obrigatório'
                                          : null,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: _enviando ? null : _solicitar,
                            icon: _enviando
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.send_rounded),
                            label: Text(
                              jaSolicitou
                                  ? 'ATUALIZAR DADOS DO REGISTRO'
                                  : 'SOLICITAR VERIFICAÇÃO',
                            ),
                          ),
                          if (jaSolicitou) ...[
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: _verificarAcesso,
                              icon: const Icon(Icons.refresh_rounded),
                              label: const Text('VERIFICAR STATUS NOVAMENTE'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}