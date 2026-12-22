///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'translations.g.dart';

// Path: <root>
class TranslationsEn extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEn _root = this; // ignore: unused_field

	@override 
	TranslationsEn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEn(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$notificacoes$en notificacoes = _Translations$notificacoes$en._(_root);
	@override late final _Translations$erros$en erros = _Translations$erros$en._(_root);
	@override late final _Translations$login$en login = _Translations$login$en._(_root);
	@override late final _Translations$perfil$en perfil = _Translations$perfil$en._(_root);
	@override late final _Translations$guia$en guia = _Translations$guia$en._(_root);
	@override late final _Translations$dashboard$en dashboard = _Translations$dashboard$en._(_root);
	@override late final _Translations$setup$en setup = _Translations$setup$en._(_root);
	@override late final _Translations$formulario$en formulario = _Translations$formulario$en._(_root);
	@override late final _Translations$cronograma$en cronograma = _Translations$cronograma$en._(_root);
	@override late final _Translations$guia_conteudo$en guia_conteudo = _Translations$guia_conteudo$en._(_root);
	@override late final _Translations$biometria$en biometria = _Translations$biometria$en._(_root);
	@override late final _Translations$visualizador$en visualizador = _Translations$visualizador$en._(_root);
	@override late final _Translations$geral$en geral = _Translations$geral$en._(_root);
	@override late final _Translations$calculadora$en calculadora = _Translations$calculadora$en._(_root);
	@override late final _Translations$simulador$en simulador = _Translations$simulador$en._(_root);
	@override late final _Translations$dashboard_alertas$en dashboard_alertas = _Translations$dashboard_alertas$en._(_root);
	@override late final _Translations$regioes$en regioes = _Translations$regioes$en._(_root);
	@override late final _Translations$formulario_extras$en formulario_extras = _Translations$formulario_extras$en._(_root);
	@override late final _Translations$exames$en exames = _Translations$exames$en._(_root);
	@override late final _Translations$complementos$en complementos = _Translations$complementos$en._(_root);
	@override late final _Translations$navegacao$en navegacao = _Translations$navegacao$en._(_root);
	@override late final _Translations$evolucao$en evolucao = _Translations$evolucao$en._(_root);
	@override late final _Translations$cronograma_modal$en cronograma_modal = _Translations$cronograma_modal$en._(_root);
	@override late final _Translations$pro$en pro = _Translations$pro$en._(_root);
	@override late final _Translations$pressao$en pressao = _Translations$pressao$en._(_root);
	@override late final _Translations$clinico$en clinico = _Translations$clinico$en._(_root);
	@override late final _Translations$lab_engine$en lab_engine = _Translations$lab_engine$en._(_root);
	@override late final _Translations$interferencias$en interferencias = _Translations$interferencias$en._(_root);
}

// Path: notificacoes
class _Translations$notificacoes$en extends Translations$notificacoes$pt {
	_Translations$notificacoes$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo_injecao => 'Injection Day! 💉';
	@override String corpo_injecao({required Object medicamento, required Object local}) => 'Today is the day to inject ${medicamento} (${local}).';
}

// Path: erros
class _Translations$erros$en extends Translations$erros$pt {
	_Translations$erros$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get sem_internet => 'Please check your internet connection and try again.';
	@override String get falha_app => 'Failed to start the application';
}

// Path: login
class _Translations$login$en extends Translations$login$pt {
	_Translations$login$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Injectables Control';
	@override String get email => 'Email';
	@override String get senha => 'Password';
	@override String get entrar => 'LOGIN';
	@override String get criar_conta => 'CREATE NEW ACCOUNT';
	@override String get esqueci_senha => 'Forgot my password';
}

// Path: perfil
class _Translations$perfil$en extends Translations$perfil$pt {
	_Translations$perfil$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'My Profile';
	@override String get idioma => 'Language';
	@override String get dados_biologicos => 'Biological Data';
	@override String get descricao_biologicos => 'This information is essential for the app to cross-reference your age, biological sex, and weight, generating accurate and safe clinical blood panels.';
	@override String get nome => 'Full Name';
	@override String get peso => 'Weight (kg)';
	@override String get sexo => 'Biological Sex';
	@override String get data_nascimento => 'Date of Birth (DD/MM/YYYY)';
	@override String get btn_salvar => 'SAVE PROFILE';
	@override String get msg_sucesso => 'Profile saved successfully!';
	@override String get msg_erro => 'Error saving: ';
	@override String get erro_sexo => 'Please select your biological sex.';
	@override String get erro_data => 'Enter a valid date of birth (DD/MM/YYYY).';
}

// Path: guia
class _Translations$guia$en extends Translations$guia$pt {
	_Translations$guia$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Guide and Terms of Use';
	@override String get aviso_scroll => '⬇️ Scroll to the bottom to enable acceptance.';
	@override String get texto_aceite => 'I declare that I have read the instructions, am aware of the medical risks, and accept the Terms of Responsibility and Exemption.';
	@override String get btn_aceitar => 'I UNDERSTAND AND ACCEPT';
	@override String get msg_sucesso => 'Terms accepted and registered. Access granted!';
	@override String get msg_erro => 'Error registering: ';
	@override String get tooltip_sair => 'Exit App';
}

// Path: dashboard
class _Translations$dashboard$en extends Translations$dashboard$pt {
	_Translations$dashboard$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Treatment';
	@override String get resumo_clinico => 'Clinical Summary';
	@override String get proxima_aplicacao => 'Next Injection';
	@override String get ultima_aplicacao => 'Last Injection';
	@override String get gerir_medicamentos => 'MANAGE MEDICATIONS';
	@override String get nenhuma_aplicacao => 'No future injections scheduled.';
	@override String get nenhum_historico => 'No injection history.';
	@override String get peptidedb_subtitulo => 'Clinical database of 117 compounds, mixtures, and AI assistant.';
}

// Path: setup
class _Translations$setup$en extends Translations$setup$pt {
	_Translations$setup$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Medication Database';
	@override String get btn_novo => 'NEW';
	@override String get nenhum_medicamento => 'No medications configured.';
	@override String get simulador_titulo => 'Cycle Simulator';
	@override String get simulador_subtitulo => 'Plan your protocols and visualize blood release.';
}

// Path: formulario
class _Translations$formulario$en extends Translations$formulario$pt {
	_Translations$formulario$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo_novo => 'New Medication';
	@override String get titulo_editar => 'Edit Medication';
	@override String get btn_atualizar => 'UPDATE MEDICATION';
	@override String get btn_guardar => 'SAVE MEDICATION';
	@override String get btn_arquivar => 'END TREATMENT (ARCHIVE)';
	@override String get campo_mix => 'Selected Mix';
	@override String get campo_medicamento => 'Medication (Type)';
	@override String get campo_catalogo => 'Catalog (Search...)';
	@override String get btn_novo_catalogo => 'NEW';
	@override String get btn_abrir_catalogo => 'CATALOG';
	@override String get btn_criar_mix => 'CREATE MIX';
	@override String get modo_mix_titulo => 'MIX MODE ACTIVATED';
	@override String get modo_mix_editar => 'You can change Interval, Syringe, and Sites freely. To change base DOSES, click DISMANTLE MIX.';
	@override String get modo_mix_novo => 'Interval, Syringe, and Region were imported automatically.';
	@override String get campo_intervalo => 'Interval (days)';
	@override String get qtd_curto => 'Qty. Vials';
	@override String get vol_curto => 'Vol. (mL)';
	@override String get conc_curto => 'Conc. (mg/mL)';
	@override String get campo_dose_semanal => 'Weekly Dose';
	@override String get campo_unidade => 'Unit';
	@override String get resultado_dose => 'Calculated Dose per Injection:';
	@override String get resultado_vazio => 'Waiting for values...';
	@override String get campo_seringa => 'Syringe (IU)';
	@override String get campo_locais => 'Rotation Sites';
	@override String get campo_data => 'Start Date';
	@override String get campo_hora => 'Injection Time';
	@override String get freq_intervalo => 'Interval (Days)';
	@override String get freq_dias_semana => 'Days of the Week';
	@override Map<String, String> get dias_semana => {
		'1': 'Mon',
		'2': 'Tue',
		'3': 'Wed',
		'4': 'Thu',
		'5': 'Fri',
		'6': 'Sat',
		'7': 'Sun',
	};
}

// Path: cronograma
class _Translations$cronograma$en extends Translations$cronograma$pt {
	_Translations$cronograma$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String titulo({required Object nome}) => 'Schedule: ${nome}';
	@override String get btn_gerar_novo => 'GENERATE NEW CYCLE';
	@override String get nenhum_gerado => 'No schedule generated yet.';
	@override String get btn_gerar => 'GENERATE SCHEDULE';
	@override String info_seringa({required Object seringa, required Object intervalo}) => 'Syringe: ${seringa} IU | Interval: ${intervalo} days';
}

// Path: guia_conteudo
class _Translations$guia_conteudo$en extends Translations$guia_conteudo$pt {
	_Translations$guia_conteudo$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get termos_titulo => '⚖️ TERMS OF RESPONSIBILITY & PRIVACY';
	@override String get termos_texto => 'By using Injectables Control, the user declares to be fully aware that:\n\n1. The user assumes TOTAL and exclusive responsibility for the doses, mixtures (Mix), vial balances, and protocols generated.\n2. CodeVibe Studio is NOT responsible for filling errors or miscalculations generated by incorrect data.\n3. The "Lab Panel", "Clinical Progress" (alerts, color-coded tables, and charts), "Blood Pressure Diary (HBPM)" (SBC 2025 reference bands and averages), "Cycle Simulator", "PeptideDB BR" (catalog and Mixtures & Alerts), and "AI Clinical Assistant" are strictly informational, educational, and mathematical support tools. They DO NOT constitute medical diagnosis, prescription, or advice. Imaging exams involving radiation or iodinated contrast (such as Coronary CT Angiography) depend exclusively on a medical order and prior renal function and allergy evaluation.\n4. Privacy & AI Processing: Your health records are stored privately with individual access isolation and are never sold or shared with third parties. When using the AI Clinical Assistant, only the query text is transmitted encrypted to external servers (Vercel and Google Gemini API) solely to generate the response. Although the app automatically masks sensitive identifiers (IDs, phone numbers, and emails), entering identifiable patient data in queries is prohibited. You can edit or delete your records at any time.\n5. PRO Plan & Subscriptions: Advanced features may require a PRO subscription or lifetime purchase. Billing, automatic renewals, cancellations, and refunds are managed exclusively by Google Play Store under its policies.\n6. The user exempts the creators from any clinical complication arising from the use of this organizational tool.';
	@override String get aviso_titulo => '🚨 IMPORTANT MEDICAL WARNING';
	@override String get aviso_texto => 'This application is exclusively a logistical and mathematical support tool. IT DOES NOT REPLACE MEDICAL ADVICE.\n\n• The app does not prescribe or recommend treatments.\n• If any marker appears out of range in Clinical Progress or your Blood Pressure Diary (HBPM) average is elevated, bring the report to your doctor for evaluation.\n• In case of severely elevated blood pressure (e.g., ≥ 180×110 mmHg), chest pain, shortness of breath, extreme pain, fever, intense redness, or any discomfort, SEEK AN EMERGENCY ROOM IMMEDIATELY.\n• Never start, titrate, or change dosages without the knowledge and authorization of your healthcare professional.';
	@override String get higiene_titulo => '🧼 HYGIENE AND ASEPSIS';
	@override String get higiene_texto => 'Lack of hygiene can cause serious infections and abscesses. Strictly follow:\n\n• Wash hands with soap and water before touching materials.\n• Clean the vial rubber with cotton and 70% Alcohol.\n• Cleanse the skin with 70% Alcohol and let it air dry before puncturing.\n• Use ONLY sterile, single-use (disposable) syringes and needles.\n• Dispose of sharps in a suitable rigid container.';
	@override String get como_usar_titulo => '📱 HOW TO USE THE APP';
	@override String get como_usar_texto => '• Home (Clinical Summary): Dynamic priority highlights your Next and Last Injection at the top, moving exam alerts up only when action is needed.\n\n• Medication Database & Smart Schedule: Register your vials, rotation sites, and generate cycles by Full Vial, Weeks, Months, or Injections. When generating a new cycle, the app automatically deducts already applied volume, letting you continue the current vial (ideal for dose titration) or start a new vial.\n\n• Clinical Progress & Blood Pressure (HBPM): Log blood tests, bioimpedance/body measurements, and daily blood pressure readings (Systolic, Diastolic, Pulse, and oral medications). Track clinical alerts, weekly averages, trend charts, and share clean reports via email or copy for your doctor.\n\n• Calculators & Cycle Simulator: Use the Reconstitution Assistant, Virtual Syringe, and Pharmacokinetic Simulator to visualize theoretical release curves.\n\n• Safe Mix: Group compatible compounds in the same syringe with automatic volume summation.\n\n• PeptideDB BR, Mixtures & AI Assistant: Browse technical sheets for peptides and hormones (evidence, pharmacokinetics, protocols, and reconstitution with a direct shortcut to the calculator), check deterministic interaction alerts between compounds, and ask technical questions using the AI Clinical Assistant (never enter patient data).';
	@override String get cerebro_titulo => '🧬 ANALYTICAL BRAIN & EXAMS';
	@override String get cerebro_texto => 'The app features a predictive safety engine (Engine 2.0):\n\n• Biometric Profile: Cross-references biological sex, age, weight, and active protocol to suggest relevant exams for medical discussion (avoiding redundant tests), with direct email or copy options.\n\n• Smart Frequency (Baseline, 90, 180, and 365 days): Organizes exams by real validity — including once-in-a-lifetime Lp(a), optional Cystatin C for high muscle mass athletes, and cardiology/imaging screening (such as Coronary CT Angiography every 3–5 years at medical discretion). Completed exams are automatically hidden while still valid.\n\n• Preparation Protocols: Provides the blood Pre-Exam Checklist (Fasting, Training Pause/CPK, Pelvic Rest), Menstrual Cycle windows for female profiles, and specific preparation for CT Angiography (recent Creatinine, 4h fasting, and 24h caffeine-free). \n\n• Drug-Lab Interferences: By listing your Continuous Oral Medications / Adjuvants in the Treatment tab (such as Finasteride, Dutasteride, Biotin, Creatine, or Metformin), the app cross-references them with your injectables to flag potential false positives or false negatives in lab results (e.g., PSA reduction by 5-alpha-reductase inhibitors or immunoassay cross-reactivity). These alerts are educational and do not replace medical advice—always inform your physician and lab of all substances in use.';
	@override String get notificacoes_titulo => '🔔 NATIVE NOTIFICATION ENGINE';
	@override String get notificacoes_texto => 'To ensure maximum performance and save battery, our engine adopts a silent architecture:\n\n• Anti-Spam Queue: Recent devices limit alarms per app. Therefore, the app automatically schedules the next 60 injections and refreshes the queue as you mark doses completed.\n\n• Android Tip: To prevent OS delays or blocks, keep Battery set to "Unrestricted" and "Alarms & reminders" allowed in Settings → Apps → Injectables Control.';
	@override String get seringas_titulo => '💉 SYRINGES AND NEEDLES GUIDE';
	@override String get seringas_subtitulo => 'Understand the proper material for each application:';
	@override String get seringas_btn => 'View Needles and Syringes';
	@override String get seringas_texto1 => '💉 RECOMMENDED NEEDLES:';
	@override String get seringas_texto2 => '• Subcutaneous (SC - Fat): Short and thin needles, e.g., 13x0.45mm or 13x0.3mm (brown/gray). Applied at a 90° or 45° angle depending on adipose tissue.\n• Intramuscular (IM - Muscle): Long needles to reach the muscle, e.g., 25x0.7mm or 30x0.7mm (black/blue) and for larger volumes 25x0.8mm (green). Apply at a 90° angle.';
	@override String get seringas_texto3 => '🧪 SYRINGES AND SCALES:';
	@override String get seringas_texto4 => '• Insulin Syringes (100 IU = 1 mL): Detailed scale. 10 IU equals 0.1 mL. Ideal for highly precise subcutaneous microdoses.\n• 3 mL or 5 mL Syringes: Used for intramuscular applications requiring a larger volume of diluent or oil.';
	@override String get mapas_titulo => '🗺️ APPLICATION SITES MAP';
	@override String get mapas_alerta_titulo => 'CLINICAL UPDATE (IM)';
	@override String get mapas_alerta_texto => '✅ The Ventrogluteal is now considered the gold standard and safest site for intramuscular injections, being completely free of large vessels and nerves.\n\n❌ The old "Dorsogluteal" (upper outer quadrant) is being abandoned in current clinical practice. It poses a high risk of sciatic nerve injury and has more risks than benefits.';
	@override String get mapas_subtitulo => 'Click on the region to view exact locations and rotate properly:';
	@override String get mapas_btn1 => 'Belly Points (8 Points)';
	@override String get mapas_btn2 => 'Flank Points (9 Points)';
	@override String get mapas_btn3 => 'Gluteal Points (Ventro/Dorso)';
	@override String get mapas_btn4 => 'Thigh Points (Vastus Lateralis)';
	@override String get mapas_btn5 => 'Deltoid Points (Arm)';
	@override String get dicionario_titulo => '📖 GYM & CLINICAL DICTIONARY';
	@override String get dicionario_subtitulo => 'The dialect of gyms and treatments, translated directly:';
	@override String get dic_cat1 => '💪 ABOUT THE SHAPE (BODY)';
	@override String get dic_cat2 => '🏋️ ABOUT TRAINING';
	@override String get dic_cat3 => '🥦 ABOUT DIET';
	@override String get dic_cat4 => '💉 ABOUT INJECTABLES & "ADDITIVES"';
}

// Path: biometria
class _Translations$biometria$en extends Translations$biometria$pt {
	_Translations$biometria$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get motivo => 'Unlock to access your clinical data';
	@override String get erro_cancelado => 'Biometrics canceled. Try again or use the App password.';
	@override String get erro_sensor => 'Biometric sensor error.';
	@override String get titulo => 'Application Locked';
	@override String get subtitulo => 'Protecting your clinical history...';
	@override String get btn_biometria => 'USE BIOMETRICS';
	@override String get btn_senha => 'ACCESS WITH APP PASSWORD';
}

// Path: visualizador
class _Translations$visualizador$en extends Translations$visualizador$pt {
	_Translations$visualizador$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get erro_imagem => 'Image not found.';
}

// Path: geral
class _Translations$geral$en extends Translations$geral$pt {
	_Translations$geral$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get sim => 'Yes';
	@override String get nao => 'No';
	@override String get ok => 'OK';
	@override String get cancelar => 'Cancel';
}

// Path: calculadora
class _Translations$calculadora$en extends Translations$calculadora$pt {
	_Translations$calculadora$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Injectables Calculator';
	@override String get limpar => 'Clear All';
	@override String get aviso => '⚠️ Educational tool. Confirm doses with a healthcare professional.';
	@override String get volume => 'Vial Volume (mL)';
	@override String get concentracao => 'Concentration';
	@override String get assistente => 'Reconstitution Assistant';
	@override String get dose_semanal => 'Weekly Dose';
	@override String get intervalo => 'Interval (days)';
	@override String get unidade => 'Unit';
	@override String get seringa => 'Syringe (IU)';
	@override String get resultados => 'Results';
	@override String get selecoes_vazias => 'Make the selections above to calculate the amount of fluid to draw for the desired dose.';
	@override String get res_para_dose => 'For the dose of ';
	@override String get res_aspire => ', draw the syringe content to: ';
	@override String get res_ou => ' mL or ';
	@override String get res_unidades => ' units.';
	@override String get res_conc => 'Reconstituted vial concentration:\n';
	@override String get res_contem => 'The vial contains ';
	@override String get res_doses => ' doses';
	@override String get res_de => ' of ';
	@override String get res_cada => ' each.';
	@override String get diluicao_titulo => 'Dilution Calculator';
	@override String get diluicao_desc => 'Do you want to calculate the reconstitution or find out the concentration of a vial?\n\nThis will automatically calculate the Concentration by crossing the Total Mass of the substance with the amount of liquid.';
	@override String get diluicao_aviso_po => 'Use only for powder/lyophilized vials (e.g., 10 mg peptides that require dilution). If the vial already comes ready with a concentration per mL (e.g., 250 mg/mL), click No and type directly in Conc. (mg/mL).';
	@override String alerta_volume_seringa({required Object vol, required Object max}) => 'Volume (${vol} mL) exceeds the selected syringe capacity (${max} mL).';
	@override String get passo1 => 'Calculation\nSTEP 1 OF 2:';
	@override String get passo1_label => 'Total Substance (mg)';
	@override String get passo1_hint => 'Ex: 5 (for 5mg vials)';
	@override String get passo2 => 'Calculation\nSTEP 2 OF 2:';
	@override String get passo2_label => 'Liquid Volume (mL)';
	@override String get passo2_hint => 'How many total mL are in the vial?';
	@override String get msg_sucesso => 'Dilution calculated successfully!';
	@override String get msg_invalido => 'Invalid values.';
	@override String get simulador_titulo => 'Release Simulator (Pharmacokinetics)';
	@override String get simulador_desc => 'Test: 2 injections of 250mg of Enanthate (Day 0 and Day 7)';
	@override String get substancia_pesquisar => 'Substance (Search...)';
	@override String simulador_resumo({required Object dose, required Object substancia, required Object dias}) => 'Simulation: ${dose} of ${substancia} every ${dias} day(s) (35 days)';
	@override String get simulador_vazio_desc => 'Fill in the fields above to view the release curve.';
	@override String get simulador_vazio_box => 'Fill in the fields above to generate the release curve.';
}

// Path: simulador
class _Translations$simulador$en extends Translations$simulador$pt {
	_Translations$simulador$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Cycle Simulator';
	@override String get subtitulo => 'Build your protocol';
	@override String get nome_ciclo => 'Cycle Name (optional)';
	@override String get duracao => 'Duration';
	@override String semanas({required Object s}) => '${s} weeks';
	@override String get composto_title => 'Compound(s)';
	@override String composto_n({required Object n}) => 'Compound #${n}';
	@override String get remover => 'Remove Compound';
	@override String get dose => 'Dose (mg)';
	@override String get categoria => 'Category';
	@override String get selecione => 'Select compound';
	@override String get esquema => 'Dosing schedule (Schedule)';
	@override String get freq_1 => 'Daily';
	@override String get freq_2 => 'Every other day';
	@override String get freq_3 => 'Every 3 days';
	@override String get freq_4 => 'Every 4 days';
	@override String get freq_5 => 'Every 5 days';
	@override String get freq_7 => 'Every 7 days (1x/wk)';
	@override String get freq_14 => 'Every 14 days';
	@override String get de_sem => 'From (Week)';
	@override String get ate_sem => 'To (Week)';
	@override String semana_n({required Object s}) => 'Week ${s}';
	@override String get btn_trama => 'Simulate';
	@override String get btn_adicionar => 'Add Compound';
	@override String get btn_reiniciar => 'Reset';
	@override String get grafico_titulo => 'Daily Active Drug Release (mg)';
	@override String get grafico_nota => 'Note: The line represents the effective milligrams released into the blood each day, applying the superposition principle (accumulation) and the ester weight.';
}

// Path: dashboard_alertas
class _Translations$dashboard_alertas$en extends Translations$dashboard_alertas$pt {
	_Translations$dashboard_alertas$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String atencao_coleta({required Object dias}) => 'Attention! Collection in ${dias} day(s)';
	@override String get texto_protecao => 'Your biometric protection period has started. Open the clinical checklist so you don\'t invalidate the results.';
	@override String get btn_abrir_checklist => 'OPEN CLINICAL CHECKLIST';
	@override String get coleta_agendada => 'Scheduled Collection';
	@override String texto_exames({required Object dias, required Object data}) => 'You have exams scheduled for ${dias} days from now (${data}).';
	@override String get btn_ver_painel => 'VIEW PANEL AND RESCHEDULE';
	@override String get label_mix => 'Mix: ';
	@override String get label_data => 'Date: ';
	@override String get label_local => 'Site: ';
	@override String get label_dose => 'Dose: ';
}

// Path: regioes
class _Translations$regioes$en extends Translations$regioes$pt {
	_Translations$regioes$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get selecione => 'Select Sites';
	@override String get nenhum => 'None';
	@override String selecionados({required Object qtd}) => '${qtd} selected';
	@override String get confirmar => 'CONFIRM';
	@override String get cancelar => 'Cancel';
	@override String get ventro_gluteo => 'Ventrogluteal (IM)';
	@override String get vasto_lateral => 'Vastus Lateralis (IM)';
	@override String get deltoide => 'Deltoid (IM)';
	@override String get gluteo_superior => 'Dorsogluteal (IM)';
	@override String get barriga => 'Belly (SC)';
	@override String get flanco => 'Flank (SC)';
	@override String get perna_anterior => 'Anterior Thigh (SC)';
	@override String get braco_triceps => 'Triceps (SC)';
}

// Path: formulario_extras
class _Translations$formulario_extras$en extends Translations$formulario_extras$pt {
	_Translations$formulario_extras$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get dialogo_rotulo_titulo => 'Safe Filling';
	@override String get dialogo_rotulo_desc => 'Do you want to use the automatic Label Calculator?\n\nThis prevents errors in the conversion of medications such as Tirzepatide or Semaglutide.';
	@override String get seringa_30 => '30 IU (0.3 mL)';
	@override String get seringa_50 => '50 IU (0.5 mL)';
	@override String get seringa_100 => '100 IU (1 mL)';
	@override String get seringa_3ml => '3 mL Syringe';
	@override String get seringa_5ml => '5 mL Syringe';
	@override String get assistente => 'Assistant';
}

// Path: exames
class _Translations$exames$en extends Translations$exames$pt {
	_Translations$exames$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get checklist_titulo => 'Pre-Exam Protocol';
	@override String get checklist_subtitulo => 'Confirm the rules below to avoid false positives in your hormonal results.';
	@override String get item1_tit => '1. Strict Fasting (8 to 12h)';
	@override String get item1_desc => 'Mandatory for Basal Insulin and Glycemia. Max 14h. Drink plenty of water, it\'s allowed!';
	@override String get item2_tit => '2. Training Pause (48h)';
	@override String get item2_desc => 'Suspend weightlifting. Micro-lesions falsely elevate CPK, Creatinine, and AST.';
	@override String get item3_tit => '3. Pelvic Rest (72h)';
	@override String get item3_desc => 'No ejaculation (avoids false Prolactin and PSA peaks). Do not ride motorcycles or bicycles.';
	@override String get item3_tit_fem => '3. Menstrual Cycle Window';
	@override String get item3_desc_fem => 'LH, FSH, and Estradiol: between days 2 and 5 of the cycle (follicular phase). Progesterone: about 7 days before expected menstruation (luteal phase).';
	@override String get item4_tit => '4. Liver Protection (72h)';
	@override String get item4_desc => 'Zero alcohol to avoid acute peaks in GGT, Triglycerides, and systemic inflammation.';
	@override String get item5_tit => '5. Collection Time';
	@override String get item5_desc => 'Strict collection between 07h and 09h AM to catch Testosterone, TSH, and Prolactin at their basal peak.';
	@override String get item6_tit => '6. Cycle Fidelity';
	@override String get item6_desc => 'Do not pause or delay injections in the app. The exam must reflect real hormonal kinetics.';
	@override String get btn_confirmar => 'CONFIRM CHECKLIST';
	@override String get painel_titulo => 'Laboratory Suggestion';
	@override String get painel_subtitulo => 'Personalized panel cross-referencing biological sex, age, weight, and active protocol.';
	@override String get btn_agendar => 'SCHEDULE COLLECTION DATE';
	@override String get btn_ja_fiz => 'I ALREADY DID THE COLLECTION';
	@override String get btn_copiar_medico => 'COPY LIST FOR DOCTOR';
	@override String get btn_enviar_email => 'SEND TO MY EMAIL';
	@override String get msg_selecione_bloco => 'Select at least one exam section.';
	@override String get email_assunto => 'Lab Exam Suggestion - Injectables Control';
	@override String get msg_copiado => 'List copied! Paste it into a message or take it to your appointment.';
	@override String get aviso_clinico => 'Notice: Informational suggestion for medical discussion. Does not replace professional evaluation; intervals may be adjusted by your doctor.';
	@override String get sec_laboratoriais => 'Lab Tests';
	@override String get sec_protocolo => 'Protocol Specifics';
	@override String get sec_ponderal => 'Weight & Metabolic Profile';
	@override String get sec_cardiologicos => 'Cardiology';
	@override String get sec_imagem => 'Imaging & Screening';
	@override String get primeiro_exame => '1st Exam';
	@override String get periodicidade => 'Frequency';
	@override late final _Translations$exames$nomes$en nomes = _Translations$exames$nomes$en._(_root);
}

// Path: complementos
class _Translations$complementos$en extends Translations$complementos$pt {
	_Translations$complementos$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String intervalo_cada({required Object dias}) => 'Interval: Every ${dias} days';
	@override String get masculino => 'Male';
	@override String get feminino => 'Female';
	@override String get selecione_erro => 'Select';
	@override String seringa_intervalo({required Object seringa, required Object dias}) => 'Syringe: ${seringa} IU | Interval: ${dias} days';
}

// Path: navegacao
class _Translations$navegacao$en extends Translations$navegacao$pt {
	_Translations$navegacao$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get inicio => 'Home';
	@override String get tratamento => 'Treatment';
	@override String get ferramentas => 'Tools';
	@override String get perfil => 'Profile';
}

// Path: evolucao
class _Translations$evolucao$en extends Translations$evolucao$pt {
	_Translations$evolucao$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Clinical Progress';
	@override String get card_subtitulo => 'Lab history, alerts, bioimpedance, and charts.';
	@override String get aba_alertas => 'Alerts';
	@override String get aba_tabela => 'Table';
	@override String get aba_graficos => 'Charts';
	@override String get btn_registrar => 'Log Entry';
	@override String get btn_salvar => 'SAVE RECORD';
	@override String get modal_novo => 'New Clinical Record';
	@override String get modal_editar => 'Edit Clinical Record';
	@override String get tipo_sangue => 'Blood Test';
	@override String get tipo_corpo => 'Bioimpedance / Body';
	@override String get data_registro => 'Record Date';
	@override String get instrucao_laudo => 'Fill in only the markers present in your lab report:';
	@override String get obs_opcional => 'Notes (optional)';
	@override String get sem_resultados => 'No results logged yet';
	@override String get sem_resultados_desc => 'Tap the button below to log your first blood test or bioimpedance and track your progress.';
	@override String get tudo_na_faixa => 'Last Exam: All Within Range';
	@override String get ultima_bio => 'Latest Bioimpedance';
	@override String get historico_titulo => 'Record History';
	@override String get sem_categoria => 'No records in this category.';
	@override String get escolha_marcador => 'Select Marker to View';
	@override String get sem_dados_marcador => 'No data logged for this marker.';
	@override String get tooltip_email => 'Send report to my email';
	@override String get tooltip_copiar => 'Copy report for doctor';
	@override String get msg_copiado => 'Report copied! Paste it into a message or bring it to your appointment.';
	@override String get msg_salvo => 'Record saved successfully!';
	@override String get msg_excluido => 'Record deleted successfully!';
	@override String get excluir_titulo => 'Delete Record';
	@override String get excluir_desc => 'Are you sure you want to delete this clinical record? This action cannot be undone.';
	@override String get btn_excluir => 'Delete';
	@override String alertas_titulo({required Object qtd}) => '${qtd} Marker(s) for Medical Evaluation';
	@override String label_data({required Object data}) => 'Date: ${data}';
	@override String protocolo_data({required Object protocolo}) => 'Protocol on date: ${protocolo}';
	@override String ref_leve_medico({required Object faixa}) => 'Ref: ${faixa} — Share with your doctor.';
	@override String hist_exame({required Object data}) => 'Lab Exam • ${data}';
	@override String hist_marcadores({required Object qtd}) => '${qtd} marker(s) logged';
	@override String hist_corpo({required Object data}) => 'Body • ${data}';
	@override String get hist_medidas => 'Body measurements';
	@override String get col_marcador => 'Marker';
	@override String grafico_ref({required Object sexo, required Object faixa}) => 'Reference range (${sexo}): ${faixa}. The green area indicates the expected range.';
	@override String get helper_glicose => ' • Use fasting glucose only (not eAG from HbA1c)';
	@override String get helper_hba1c => ' • Enter value in % (HbA1c)';
	@override String get erro_sem_medida => 'Enter at least one measurement.';
	@override String get erro_sem_resultado => 'Enter at least one lab result.';
	@override String get email_assunto => 'Clinical Progress Report - Injectables Control';
	@override String get rel_titulo => 'CLINICAL PROGRESS REPORT';
	@override String rel_perfil({required Object sexo, required Object idade}) => 'Profile: ${sexo} | ${idade} years old';
	@override String rel_atencao({required Object data}) => '⚠️ POINTS OF ATTENTION (${data}):';
	@override String get rel_critico => 'CRITICAL';
	@override String get rel_alerta => 'ATTENTION';
	@override String get rel_ultimos_exames => '🧪 LATEST LAB EXAMS:';
	@override String rel_protocolo_ativo({required Object protocolo}) => 'Active protocol: ${protocolo}';
	@override String rel_ultima_bio({required Object data}) => '📏 LATEST BIOIMPEDANCE / MEASUREMENTS (${data}):';
	@override String get rel_aviso => 'Notice: Report generated to support medical consultation. Does not replace professional evaluation.';
}

// Path: cronograma_modal
class _Translations$cronograma_modal$en extends Translations$cronograma_modal$pt {
	_Translations$cronograma_modal$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Schedule Period';
	@override String frasco_atual({required Object vol}) => 'Current vial (${vol} mL)';
	@override String frasco_novo({required Object vol}) => 'New vial (${vol} mL)';
	@override String get op_frasco => 'Full vial';
	@override String get op_frasco_sub => 'Until balance runs out';
	@override String get op_semanas => 'By Weeks';
	@override String get op_semanas_sub => 'E.g.: 4 or 8 weeks';
	@override String get op_meses => 'By Months';
	@override String get op_meses_sub => 'E.g.: 3 months';
	@override String get op_injecoes => 'By Injections';
	@override String get op_injecoes_sub => 'Exact number of doses';
	@override String get lbl_semanas => 'Weeks';
	@override String get lbl_meses => 'Months';
	@override String get lbl_injecoes => 'Injections';
	@override String get btn_gerar_uma => 'GENERATE 1 INJECTION';
	@override String btn_gerar_varias({required Object qtd}) => 'GENERATE ${qtd} INJECTIONS';
	@override String get btn_informe_qtd => 'ENTER QUANTITY';
}

// Path: pro
class _Translations$pro$en extends Translations$pro$pt {
	_Translations$pro$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controle de Injetáveis PRO';
	@override String get subtitle => 'Unlimited protocols, clinical intelligence, and complete safety in one place.';
	@override String get badgeBestValue => 'BEST VALUE • 50% OFF';
	@override String get trialBadge => '7-day free trial';
	@override String get earlyAdopterBanner => 'You\'re a Founding Member! Free PRO access unlocked for 30 days.';
	@override String get planAnnual => 'Annual';
	@override String get planMonthly => 'Monthly';
	@override String get planLifetime => 'Lifetime';
	@override String get perYear => '/year';
	@override String get perMonth => '/month';
	@override String get oneTime => 'one-time payment';
	@override String get ctaSubscribe => 'Continue';
	@override String get ctaStartTrial => 'Start 7-day free trial';
	@override String get restorePurchases => 'Restore purchases';
	@override String get restoredSuccess => 'Subscription restored successfully!';
	@override String get restoredEmpty => 'No active subscription found on this Google account.';
	@override String get purchaseSuccess => 'Welcome to PRO! All features are now unlocked.';
	@override String get purchaseError => 'Could not complete the purchase. Please try again.';
	@override String get loadingPlans => 'Loading plans...';
	@override String get plansUnavailable => 'Plans unavailable right now. Check your connection.';
	@override String get legalNotice => 'Subscription automatically renews unless canceled at least 24 hours before the end of the current period in Google Play Store settings.';
	@override late final _Translations$pro$features$en features = _Translations$pro$features$en._(_root);
	@override late final _Translations$pro$softPaywall$en softPaywall = _Translations$pro$softPaywall$en._(_root);
}

// Path: pressao
class _Translations$pressao$en extends Translations$pressao$pt {
	_Translations$pressao$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Blood Pressure (HBPM)';
	@override String get card_subtitulo => 'Track daily BP (HBPM), pulse, and oral medications.';
	@override String ultima_medicao({required Object pas, required Object pad, required Object bpm, required Object data}) => 'Latest: ${pas}×${pad} mmHg${bpm} (${data})';
	@override String get btn_medir => 'Log BP';
	@override String get modal_novo => 'New Blood Pressure Reading';
	@override String get modal_editar => 'Edit Blood Pressure Reading';
	@override String get data => 'Date';
	@override String get hora => 'Time';
	@override String get sistolica => 'Systolic';
	@override String get diastolica => 'Diastolic';
	@override String get pulso => 'Pulse';
	@override String get momento_titulo => 'Reading Context';
	@override Map<String, String> get momentos => {
		'jejum': 'Waking up (Fasting)',
		'tarde': 'Afternoon / Post-protocol',
		'noite': 'Evening',
		'pos_treino': 'Post-workout',
		'sintomatico': 'Symptomatic',
	};
	@override String get orais_label => 'Oral Medications / Supplements (optional)';
	@override String get orais_hint => 'E.g.: Clenbuterol 40mcg, T4 100mcg...';
	@override String get obs_label => 'Notes (optional)';
	@override String get obs_hint => 'E.g.: 4h after dose, mild headache...';
	@override String get btn_salvar => 'SAVE READING';
	@override String get erro_valores => 'Enter valid Systolic and Diastolic values.';
	@override String get msg_salvo => 'Reading saved successfully!';
	@override String get msg_excluido => 'Reading deleted successfully!';
	@override String get excluir_titulo => 'Delete Reading';
	@override String get excluir_desc => 'Are you sure you want to delete this blood pressure reading? This action cannot be undone.';
	@override String media_titulo({required Object dias, required Object qtd}) => 'Average over last ${dias} days (${qtd} readings)';
	@override String get alerta_mrpa => 'Home average above 130×80 mmHg (HBPM target). Share your history with your doctor.';
	@override String get grafico_pro_titulo => 'Trend Chart (Systolic × Diastolic)';
	@override String get grafico_pro_sub => 'PRO feature — view 7, 14, 30, and 90-day trends.';
	@override String get grafico_minimo => 'Log at least 2 readings in this period to view the chart.';
	@override String get sem_medicoes => 'No readings in the last days';
	@override String get sem_medicoes_desc => 'Log your blood pressure upon waking (fasting) and 4–6h later to track your protocol response.';
	@override String get historico_titulo => 'Reading History';
	@override String get orais_prefix => 'Oral: ';
	@override String get tooltip_email => 'Send report by email';
	@override String get tooltip_copiar => 'Copy medical report';
	@override String get msg_copiado => 'Blood pressure report copied!';
	@override String get class_normal => 'Normal BP';
	@override String get class_pre => 'Pre-hypertension';
	@override String get class_est1 => 'Hypertension Stage 1';
	@override String get class_est2 => 'Hypertension Stage 2';
	@override String get class_est3 => 'Hypertension Stage 3';
}

// Path: clinico
class _Translations$clinico$en extends Translations$clinico$pt {
	_Translations$clinico$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get acompanhamento => 'Tracking';
	@override String alerta_critico_alto({required Object nome, required Object valor, required Object unidade}) => '${nome} critically high (${valor} ${unidade}). Bring this result for medical evaluation.';
	@override String alerta_critico_baixo({required Object nome, required Object valor, required Object unidade}) => '${nome} critically low (${valor} ${unidade}). Bring this result for medical evaluation.';
	@override String alerta_atencao_alto({required Object nome, required Object valor, required Object unidade}) => '${nome} above reference range (${valor} ${unidade}). Follow up with your doctor.';
	@override String alerta_atencao_baixo({required Object nome, required Object valor, required Object unidade}) => '${nome} below reference range (${valor} ${unidade}). Follow up with your doctor.';
	@override String get alerta_normal => 'Within reference range.';
	@override Map<String, String> get categorias => {
		'seguranca': 'Safety & Blood',
		'figadoRins': 'Liver & Kidneys',
		'lipidios': 'Lipids & Inflammation',
		'hormonal': 'Hormonal',
		'metabolico': 'Metabolic',
		'bioimpedancia': 'Body & Bioimpedance',
		'medidas': 'Body Measurements',
	};
	@override Map<String, String> get marcadores => {
		'hematocrito': 'Hematocrit',
		'hemoglobina': 'Hemoglobin',
		'tgo': 'AST (SGOT)',
		'tgp': 'ALT (SGPT)',
		'ggt': 'GGT (Gamma-GT)',
		'ureia': 'Urea (BUN)',
		'creatinina': 'Creatinine',
		'cpk': 'CPK (Creatine Kinase)',
		'cistatina_c': 'Cystatin C',
		'acido_urico': 'Uric Acid',
		'colesterol_total': 'Total Cholesterol',
		'hdl': 'HDL Cholesterol',
		'ldl': 'LDL Cholesterol',
		'vldl': 'VLDL Cholesterol',
		'triglicerideos': 'Triglycerides',
		'apob': 'Apolipoprotein B (ApoB)',
		'pcr_us': 'hs-CRP (High-Sensitivity)',
		'ferritina': 'Ferritin',
		'ferro_serico': 'Serum Iron',
		'testosterona_total': 'Total Testosterone',
		'testosterona_livre': 'Free Testosterone',
		'dht': 'DHT (Dihydrotestosterone)',
		'estradiol': 'Estradiol (E2)',
		'progesterona': 'Progesterone',
		'shbg': 'SHBG',
		'prolactina': 'Prolactin',
		'tsh': 'TSH',
		't4_livre': 'Free T4',
		'psa_total': 'Total PSA',
		'psa_livre': 'Free PSA',
		'glicemia': 'Fasting Glucose',
		'insulina': 'Fasting Insulin',
		'hba1c': 'HbA1c (Glycated Hemogl.)',
		'igf1': 'IGF-1 (Somatomedin C)',
		'vitamina_d': 'Vitamin D (25-OH)',
		'vitamina_b12': 'Vitamin B12',
		'peso_kg': 'Body Weight',
		'massa_magra_kg': 'Lean Mass',
		'bf_percent': 'Body Fat (BF%)',
		'gordura_visceral': 'Visceral Fat',
		'cintura_cm': 'Waist / Abdomen',
		'torax_cm': 'Chest',
		'braco_cm': 'Arm',
		'coxa_cm': 'Thigh',
	};
}

// Path: lab_engine
class _Translations$lab_engine$en extends Translations$lab_engine$pt {
	_Translations$lab_engine$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override Map<String, String> get exames => {
		'hemograma': 'Complete Blood Count (CBC — focus on Hematocrit, Hemoglobin, and Platelets)',
		'glicemia_insulina': 'Fasting Glucose, Fasting Insulin, and HOMA-IR Index',
		'hba1c': 'Glycated Hemoglobin (HbA1c)',
		'lipidograma': 'Total Cholesterol, HDL, LDL, VLDL, and Triglycerides',
		'apob_lpa': 'Apolipoprotein B (ApoB) and Lipoprotein(a) [Lp(a) — once in a lifetime]',
		'hepatico': 'AST (SGOT), ALT (SGPT), GGT, Alkaline Phosphatase, and Bilirubin',
		'renal': 'Urea (BUN), Creatinine, eGFR, Urinalysis, and Urine Albumin/Creatinine Ratio',
		'cistatina_c': 'Cystatin C (optional — recommended for high muscle mass or elevated Creatinine)',
		'eletrolitos': 'Electrolytes (Sodium, Potassium, Magnesium, and Total Calcium)',
		'inflamatorios': 'High-Sensitivity CRP (hs-CRP), Ferritin, Homocysteine, Uric Acid, and CPK',
		'hormonios_base_fem': 'Total Testosterone (LC-MS/MS if available), Free Testosterone (calculated), SHBG, Albumin, Estradiol (E2), Prolactin, LH, FSH, DHT (when indicated), TSH, Free T4, and Free T3 (when indicated)',
		'hormonios_base_masc': 'Total/Free Testosterone (or calculated), SHBG, Albumin, Estradiol (E2), Prolactin, LH and FSH (when indicated), DHT (when indicated), TSH, Free T4, and Free T3 (when indicated)',
		'vitaminas': 'Vitamins & Minerals (25-OH Vitamin D, Vitamin B12, Folate, and Zinc)',
		'pa_mapa': 'Systolic & Diastolic Blood Pressure (Home monitoring / 24h ABPM)',
		'cardio_base': 'Resting ECG, Transthoracic Echocardiogram, and Stress Test',
		'usg_abdome': 'Full Abdominal Ultrasound',
		'bioimpedancia_dexa': 'Bioimpedance or Body Composition DEXA',
		'amilase_lipase': 'Amylase and Lipase (Pancreas)',
		'cobre_zinco': 'Serum Copper, Ceruloplasmin, and Serum Zinc',
		'igf1': 'IGF-1 (Somatomedin C)',
		'ferro_serico': 'Serum Iron',
		'espermograma': 'Semen Analysis (optional / fertility)',
		'psa': 'Total PSA (Free PSA only if Total is elevated)',
		'urologico_prostata': 'Urological exam and Prostate/Urinary Tract Ultrasound',
		'escore_calcio': 'Coronary Calcium Score / Coronary CT Angiography (at medical discretion)',
		'doppler_carotidas': 'Carotid and Vertebral Artery Doppler',
		'dexa_ossea': 'Bone Densitometry (DEXA)',
		'colonoscopia': 'Colonoscopy (or Fecal Occult Blood Test)',
		'ferro_transferrina': 'Serum Iron and Transferrin Saturation Index',
		'hormonios_fem': 'Progesterone, DHEA-S, and Androstenedione',
		'beta_hcg': 'Beta-hCG (pregnancy screening)',
		'usg_pelvica_mamas': 'Pelvic/Transvaginal Ultrasound and Breast Ultrasound',
		'papanicolau': 'Pap Smear (Cervical Screening)',
		'mamografia': 'Bilateral Mammography',
		'totg_75g': 'Oral Glucose Tolerance Test (75g OGTT / Glucose & Insulin Curve)',
		'fibroscan': 'Liver Elastography (FibroScan)',
		'polissonografia': 'Polysomnography (sleep apnea screening)',
		'proteinas_pre_albumina': 'Total Protein & Fractions + Prealbumin',
	};
	@override late final _Translations$lab_engine$relatorio$en relatorio = _Translations$lab_engine$relatorio$en._(_root);
}

// Path: interferencias
class _Translations$interferencias$en extends Translations$interferencias$pt {
	_Translations$interferencias$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get secao_relatorio => '⚠️ DETECTED MEDICATION INTERFERENCES:';
	@override String get orais_perfil_label => 'Continuous Oral Medications / Adjuvants';
	@override String get orais_perfil_hint => 'E.g.: Finasteride 1mg, Dutasteride, Biotin, Metformin, Creatine...';
	@override String get orais_perfil_helper => 'Used to detect lab exam interferences (e.g., Finasteride × PSA).';
	@override String get psa_5ar_titulo => 'PSA Interference (5-Alpha-Reductase Inhibitor)';
	@override String psa_5ar_msg({required Object substancia}) => '${substancia} lowers serum PSA by ~50% after ~6 months (false-negative risk). Values must be adjusted (typically doubled) and tracked against nadir. Always inform your doctor.';
	@override String get tremb_e2_titulo => 'Estradiol Interference (Immunoassay)';
	@override String tremb_e2_msg({required Object substancia}) => '${substancia} may cause false-positive high Estradiol (E2) on standard immunoassays (ECLIA/CMIA). Prefer LC-MS/MS testing and inform your doctor.';
	@override String get nandro_testo_titulo => 'Total Testosterone Interference';
	@override String nandro_testo_msg({required Object substancia}) => '${substancia} may cross-react in standard Total Testosterone immunoassays. Consider LC-MS/MS if clinical discrepancy occurs.';
	@override String get biotina_titulo => 'Thyroid & Hormone Interference (Biotin)';
	@override String biotina_msg({required Object substancia}) => 'High-dose ${substancia} can cause falsely low TSH and falsely high Free T4. Pause 48–72h before blood draw and inform the lab.';
	@override String get creatina_titulo => 'Physiological Creatinine Elevation';
	@override String creatina_msg({required Object substancia}) => '${substancia} and high muscle mass can raise Creatinine without true kidney injury. Cross-check with Cystatin C.';
	@override String get metformina_titulo => 'Vitamin B12 & Contrast Caution';
	@override String metformina_msg({required Object substancia}) => 'Long-term ${substancia} may deplete Vitamin B12 and requires medical guidance regarding temporary pause before iodinated contrast imaging (e.g., Coronary CT Angiography).';
}

// Path: exames.nomes
class _Translations$exames$nomes$en extends Translations$exames$nomes$pt {
	_Translations$exames$nomes$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get hemo => 'Complete Blood Count (CBC)';
	@override String get marcadores => 'Inflammatory Markers (CRP and Ferritin)';
	@override String get lipidico => 'Lipid Profile (Total Chol., HDL, LDL, VLDL, Triglycerides)';
	@override String get figado => 'Liver Function (AST, ALT, GGT)';
	@override String get rim => 'Kidney Function (Urea and Creatinine)';
	@override String get cpk => 'Muscle Damage (CPK)';
	@override String get testo => 'Total and Free Testosterone';
	@override String get e2 => 'Estradiol (E2)';
	@override String get shbg => 'SHBG';
	@override String get dht => 'DHT (Dihydrotestosterone)';
	@override String get prolactina => 'Prolactin';
	@override String get tireoide => 'Thyroid (TSH and Free T4)';
	@override String get psa => 'Total and Free PSA (Prostate)';
	@override String get glicemia => 'Fasting Blood Glucose';
	@override String get insulina => 'Basal Insulin';
	@override String get hba1c => 'Glycated Hemoglobin (HbA1c)';
}

// Path: pro.features
class _Translations$pro$features$en extends Translations$pro$features$pt {
	_Translations$pro$features$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get unlimitedMeds => 'Unlimited medications, cycles & Safe Mix';
	@override String get labEngine => 'Full Lab Exams Engine (90/180/365d) & doctor report';
	@override String get clinicalEvolution => 'Unlimited Clinical Evolution & comparison charts';
	@override String get simulator => 'Full Pharmacokinetic Cycle Simulator';
	@override String get aiAssistant => 'AI Clinical Assistant (up to 150 queries/month)';
	@override String get bloodPressure => 'Blood Pressure Diary (HBPM) with charts & medical report';
}

// Path: pro.softPaywall
class _Translations$pro$softPaywall$en extends Translations$pro$softPaywall$pt {
	_Translations$pro$softPaywall$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get badge => 'PRO FEATURE';
	@override String get cta => 'Unlock PRO';
	@override String get later => 'Not now';
}

// Path: lab_engine.relatorio
class _Translations$lab_engine$relatorio$en extends Translations$lab_engine$relatorio$pt {
	_Translations$lab_engine$relatorio$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get cabecalho => 'LAB EXAM SUGGESTION';
	@override String get subcabecalho => 'Generated by Injectables Control App';
	@override String get sec_lab => '1. LAB TESTS';
	@override String get sec_proto => '2. PROTOCOL SPECIFICS';
	@override String get sec_pond => '3. WEIGHT & METABOLIC PROFILE';
	@override String get sec_cardio => '4. CARDIOLOGY';
	@override String get sec_img => '5. IMAGING & SCREENING';
	@override String get orientacoes_titulo => 'COLLECTION & FOLLOW-UP GUIDELINES:';
	@override String get orient_1 => '• 8 to 12 hours fasting (as instructed by the lab).';
	@override String get orient_2 => '• Trough collection: draw blood on injection day, BEFORE injecting.';
	@override String get orient_3 => '• Avoid intense training 24–48h prior (prevents false CPK and AST/ALT spikes).';
	@override String get orient_4 => '• Inform the lab of all hormones, medications, and supplements in use.';
	@override String get orient_5 => '• During continuous testosterone use, LH and FSH remain suppressed and only need to be ordered when clinically indicated.';
	@override String get ciclo_titulo => 'MENSTRUAL CYCLE WINDOW (FEMALE PROFILE):';
	@override String get ciclo_1 => '• LH, FSH, and Estradiol: between days 2 and 5 of the cycle (follicular phase).';
	@override String get ciclo_2 => '• Progesterone: about 7 days before expected menstruation (luteal phase).';
	@override String get ciclo_3 => '• Note: normal lab results do not eliminate the risk of irreversible virilizing effects (voice deepening, clitoral enlargement, alopecia).';
	@override String get angio_titulo => 'SPECIFIC PREPARATION — CORONARY CT ANGIOGRAPHY:';
	@override String get angio_1 => '• Requires recent Creatinine prior to the exam (renal safety for iodinated contrast).';
	@override String get angio_2 => '• 4-hour fasting (different from the 8–12h blood test fast).';
	@override String get angio_3 => '• Zero caffeine, pre-workouts, energy drinks, or stimulants for 24h prior (keeps heart rate low for image clarity).';
	@override String get angio_4 => '• Inform your doctor about contrast allergies or metformin use.';
	@override String get aviso_final => 'Notice: Informational list for medical discussion. Acute symptoms require immediate evaluation without waiting for the 45 or 90-day window.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'notificacoes.titulo_injecao' => 'Injection Day! 💉',
			'notificacoes.corpo_injecao' => ({required Object medicamento, required Object local}) => 'Today is the day to inject ${medicamento} (${local}).',
			'erros.sem_internet' => 'Please check your internet connection and try again.',
			'erros.falha_app' => 'Failed to start the application',
			'login.titulo' => 'Injectables Control',
			'login.email' => 'Email',
			'login.senha' => 'Password',
			'login.entrar' => 'LOGIN',
			'login.criar_conta' => 'CREATE NEW ACCOUNT',
			'login.esqueci_senha' => 'Forgot my password',
			'perfil.titulo' => 'My Profile',
			'perfil.idioma' => 'Language',
			'perfil.dados_biologicos' => 'Biological Data',
			'perfil.descricao_biologicos' => 'This information is essential for the app to cross-reference your age, biological sex, and weight, generating accurate and safe clinical blood panels.',
			'perfil.nome' => 'Full Name',
			'perfil.peso' => 'Weight (kg)',
			'perfil.sexo' => 'Biological Sex',
			'perfil.data_nascimento' => 'Date of Birth (DD/MM/YYYY)',
			'perfil.btn_salvar' => 'SAVE PROFILE',
			'perfil.msg_sucesso' => 'Profile saved successfully!',
			'perfil.msg_erro' => 'Error saving: ',
			'perfil.erro_sexo' => 'Please select your biological sex.',
			'perfil.erro_data' => 'Enter a valid date of birth (DD/MM/YYYY).',
			'guia.titulo' => 'Guide and Terms of Use',
			'guia.aviso_scroll' => '⬇️ Scroll to the bottom to enable acceptance.',
			'guia.texto_aceite' => 'I declare that I have read the instructions, am aware of the medical risks, and accept the Terms of Responsibility and Exemption.',
			'guia.btn_aceitar' => 'I UNDERSTAND AND ACCEPT',
			'guia.msg_sucesso' => 'Terms accepted and registered. Access granted!',
			'guia.msg_erro' => 'Error registering: ',
			'guia.tooltip_sair' => 'Exit App',
			'dashboard.titulo' => 'Treatment',
			'dashboard.resumo_clinico' => 'Clinical Summary',
			'dashboard.proxima_aplicacao' => 'Next Injection',
			'dashboard.ultima_aplicacao' => 'Last Injection',
			'dashboard.gerir_medicamentos' => 'MANAGE MEDICATIONS',
			'dashboard.nenhuma_aplicacao' => 'No future injections scheduled.',
			'dashboard.nenhum_historico' => 'No injection history.',
			'dashboard.peptidedb_subtitulo' => 'Clinical database of 117 compounds, mixtures, and AI assistant.',
			'setup.titulo' => 'Medication Database',
			'setup.btn_novo' => 'NEW',
			'setup.nenhum_medicamento' => 'No medications configured.',
			'setup.simulador_titulo' => 'Cycle Simulator',
			'setup.simulador_subtitulo' => 'Plan your protocols and visualize blood release.',
			'formulario.titulo_novo' => 'New Medication',
			'formulario.titulo_editar' => 'Edit Medication',
			'formulario.btn_atualizar' => 'UPDATE MEDICATION',
			'formulario.btn_guardar' => 'SAVE MEDICATION',
			'formulario.btn_arquivar' => 'END TREATMENT (ARCHIVE)',
			'formulario.campo_mix' => 'Selected Mix',
			'formulario.campo_medicamento' => 'Medication (Type)',
			'formulario.campo_catalogo' => 'Catalog (Search...)',
			'formulario.btn_novo_catalogo' => 'NEW',
			'formulario.btn_abrir_catalogo' => 'CATALOG',
			'formulario.btn_criar_mix' => 'CREATE MIX',
			'formulario.modo_mix_titulo' => 'MIX MODE ACTIVATED',
			'formulario.modo_mix_editar' => 'You can change Interval, Syringe, and Sites freely. To change base DOSES, click DISMANTLE MIX.',
			'formulario.modo_mix_novo' => 'Interval, Syringe, and Region were imported automatically.',
			'formulario.campo_intervalo' => 'Interval (days)',
			'formulario.qtd_curto' => 'Qty. Vials',
			'formulario.vol_curto' => 'Vol. (mL)',
			'formulario.conc_curto' => 'Conc. (mg/mL)',
			'formulario.campo_dose_semanal' => 'Weekly Dose',
			'formulario.campo_unidade' => 'Unit',
			'formulario.resultado_dose' => 'Calculated Dose per Injection:',
			'formulario.resultado_vazio' => 'Waiting for values...',
			'formulario.campo_seringa' => 'Syringe (IU)',
			'formulario.campo_locais' => 'Rotation Sites',
			'formulario.campo_data' => 'Start Date',
			'formulario.campo_hora' => 'Injection Time',
			'formulario.freq_intervalo' => 'Interval (Days)',
			'formulario.freq_dias_semana' => 'Days of the Week',
			'formulario.dias_semana."1"' => 'Mon',
			'formulario.dias_semana."2"' => 'Tue',
			'formulario.dias_semana."3"' => 'Wed',
			'formulario.dias_semana."4"' => 'Thu',
			'formulario.dias_semana."5"' => 'Fri',
			'formulario.dias_semana."6"' => 'Sat',
			'formulario.dias_semana."7"' => 'Sun',
			'cronograma.titulo' => ({required Object nome}) => 'Schedule: ${nome}',
			'cronograma.btn_gerar_novo' => 'GENERATE NEW CYCLE',
			'cronograma.nenhum_gerado' => 'No schedule generated yet.',
			'cronograma.btn_gerar' => 'GENERATE SCHEDULE',
			'cronograma.info_seringa' => ({required Object seringa, required Object intervalo}) => 'Syringe: ${seringa} IU | Interval: ${intervalo} days',
			'guia_conteudo.termos_titulo' => '⚖️ TERMS OF RESPONSIBILITY & PRIVACY',
			'guia_conteudo.termos_texto' => 'By using Injectables Control, the user declares to be fully aware that:\n\n1. The user assumes TOTAL and exclusive responsibility for the doses, mixtures (Mix), vial balances, and protocols generated.\n2. CodeVibe Studio is NOT responsible for filling errors or miscalculations generated by incorrect data.\n3. The "Lab Panel", "Clinical Progress" (alerts, color-coded tables, and charts), "Blood Pressure Diary (HBPM)" (SBC 2025 reference bands and averages), "Cycle Simulator", "PeptideDB BR" (catalog and Mixtures & Alerts), and "AI Clinical Assistant" are strictly informational, educational, and mathematical support tools. They DO NOT constitute medical diagnosis, prescription, or advice. Imaging exams involving radiation or iodinated contrast (such as Coronary CT Angiography) depend exclusively on a medical order and prior renal function and allergy evaluation.\n4. Privacy & AI Processing: Your health records are stored privately with individual access isolation and are never sold or shared with third parties. When using the AI Clinical Assistant, only the query text is transmitted encrypted to external servers (Vercel and Google Gemini API) solely to generate the response. Although the app automatically masks sensitive identifiers (IDs, phone numbers, and emails), entering identifiable patient data in queries is prohibited. You can edit or delete your records at any time.\n5. PRO Plan & Subscriptions: Advanced features may require a PRO subscription or lifetime purchase. Billing, automatic renewals, cancellations, and refunds are managed exclusively by Google Play Store under its policies.\n6. The user exempts the creators from any clinical complication arising from the use of this organizational tool.',
			'guia_conteudo.aviso_titulo' => '🚨 IMPORTANT MEDICAL WARNING',
			'guia_conteudo.aviso_texto' => 'This application is exclusively a logistical and mathematical support tool. IT DOES NOT REPLACE MEDICAL ADVICE.\n\n• The app does not prescribe or recommend treatments.\n• If any marker appears out of range in Clinical Progress or your Blood Pressure Diary (HBPM) average is elevated, bring the report to your doctor for evaluation.\n• In case of severely elevated blood pressure (e.g., ≥ 180×110 mmHg), chest pain, shortness of breath, extreme pain, fever, intense redness, or any discomfort, SEEK AN EMERGENCY ROOM IMMEDIATELY.\n• Never start, titrate, or change dosages without the knowledge and authorization of your healthcare professional.',
			'guia_conteudo.higiene_titulo' => '🧼 HYGIENE AND ASEPSIS',
			'guia_conteudo.higiene_texto' => 'Lack of hygiene can cause serious infections and abscesses. Strictly follow:\n\n• Wash hands with soap and water before touching materials.\n• Clean the vial rubber with cotton and 70% Alcohol.\n• Cleanse the skin with 70% Alcohol and let it air dry before puncturing.\n• Use ONLY sterile, single-use (disposable) syringes and needles.\n• Dispose of sharps in a suitable rigid container.',
			'guia_conteudo.como_usar_titulo' => '📱 HOW TO USE THE APP',
			'guia_conteudo.como_usar_texto' => '• Home (Clinical Summary): Dynamic priority highlights your Next and Last Injection at the top, moving exam alerts up only when action is needed.\n\n• Medication Database & Smart Schedule: Register your vials, rotation sites, and generate cycles by Full Vial, Weeks, Months, or Injections. When generating a new cycle, the app automatically deducts already applied volume, letting you continue the current vial (ideal for dose titration) or start a new vial.\n\n• Clinical Progress & Blood Pressure (HBPM): Log blood tests, bioimpedance/body measurements, and daily blood pressure readings (Systolic, Diastolic, Pulse, and oral medications). Track clinical alerts, weekly averages, trend charts, and share clean reports via email or copy for your doctor.\n\n• Calculators & Cycle Simulator: Use the Reconstitution Assistant, Virtual Syringe, and Pharmacokinetic Simulator to visualize theoretical release curves.\n\n• Safe Mix: Group compatible compounds in the same syringe with automatic volume summation.\n\n• PeptideDB BR, Mixtures & AI Assistant: Browse technical sheets for peptides and hormones (evidence, pharmacokinetics, protocols, and reconstitution with a direct shortcut to the calculator), check deterministic interaction alerts between compounds, and ask technical questions using the AI Clinical Assistant (never enter patient data).',
			'guia_conteudo.cerebro_titulo' => '🧬 ANALYTICAL BRAIN & EXAMS',
			'guia_conteudo.cerebro_texto' => 'The app features a predictive safety engine (Engine 2.0):\n\n• Biometric Profile: Cross-references biological sex, age, weight, and active protocol to suggest relevant exams for medical discussion (avoiding redundant tests), with direct email or copy options.\n\n• Smart Frequency (Baseline, 90, 180, and 365 days): Organizes exams by real validity — including once-in-a-lifetime Lp(a), optional Cystatin C for high muscle mass athletes, and cardiology/imaging screening (such as Coronary CT Angiography every 3–5 years at medical discretion). Completed exams are automatically hidden while still valid.\n\n• Preparation Protocols: Provides the blood Pre-Exam Checklist (Fasting, Training Pause/CPK, Pelvic Rest), Menstrual Cycle windows for female profiles, and specific preparation for CT Angiography (recent Creatinine, 4h fasting, and 24h caffeine-free). \n\n• Drug-Lab Interferences: By listing your Continuous Oral Medications / Adjuvants in the Treatment tab (such as Finasteride, Dutasteride, Biotin, Creatine, or Metformin), the app cross-references them with your injectables to flag potential false positives or false negatives in lab results (e.g., PSA reduction by 5-alpha-reductase inhibitors or immunoassay cross-reactivity). These alerts are educational and do not replace medical advice—always inform your physician and lab of all substances in use.',
			'guia_conteudo.notificacoes_titulo' => '🔔 NATIVE NOTIFICATION ENGINE',
			'guia_conteudo.notificacoes_texto' => 'To ensure maximum performance and save battery, our engine adopts a silent architecture:\n\n• Anti-Spam Queue: Recent devices limit alarms per app. Therefore, the app automatically schedules the next 60 injections and refreshes the queue as you mark doses completed.\n\n• Android Tip: To prevent OS delays or blocks, keep Battery set to "Unrestricted" and "Alarms & reminders" allowed in Settings → Apps → Injectables Control.',
			'guia_conteudo.seringas_titulo' => '💉 SYRINGES AND NEEDLES GUIDE',
			'guia_conteudo.seringas_subtitulo' => 'Understand the proper material for each application:',
			'guia_conteudo.seringas_btn' => 'View Needles and Syringes',
			'guia_conteudo.seringas_texto1' => '💉 RECOMMENDED NEEDLES:',
			'guia_conteudo.seringas_texto2' => '• Subcutaneous (SC - Fat): Short and thin needles, e.g., 13x0.45mm or 13x0.3mm (brown/gray). Applied at a 90° or 45° angle depending on adipose tissue.\n• Intramuscular (IM - Muscle): Long needles to reach the muscle, e.g., 25x0.7mm or 30x0.7mm (black/blue) and for larger volumes 25x0.8mm (green). Apply at a 90° angle.',
			'guia_conteudo.seringas_texto3' => '🧪 SYRINGES AND SCALES:',
			'guia_conteudo.seringas_texto4' => '• Insulin Syringes (100 IU = 1 mL): Detailed scale. 10 IU equals 0.1 mL. Ideal for highly precise subcutaneous microdoses.\n• 3 mL or 5 mL Syringes: Used for intramuscular applications requiring a larger volume of diluent or oil.',
			'guia_conteudo.mapas_titulo' => '🗺️ APPLICATION SITES MAP',
			'guia_conteudo.mapas_alerta_titulo' => 'CLINICAL UPDATE (IM)',
			'guia_conteudo.mapas_alerta_texto' => '✅ The Ventrogluteal is now considered the gold standard and safest site for intramuscular injections, being completely free of large vessels and nerves.\n\n❌ The old "Dorsogluteal" (upper outer quadrant) is being abandoned in current clinical practice. It poses a high risk of sciatic nerve injury and has more risks than benefits.',
			'guia_conteudo.mapas_subtitulo' => 'Click on the region to view exact locations and rotate properly:',
			'guia_conteudo.mapas_btn1' => 'Belly Points (8 Points)',
			'guia_conteudo.mapas_btn2' => 'Flank Points (9 Points)',
			'guia_conteudo.mapas_btn3' => 'Gluteal Points (Ventro/Dorso)',
			'guia_conteudo.mapas_btn4' => 'Thigh Points (Vastus Lateralis)',
			'guia_conteudo.mapas_btn5' => 'Deltoid Points (Arm)',
			'guia_conteudo.dicionario_titulo' => '📖 GYM & CLINICAL DICTIONARY',
			'guia_conteudo.dicionario_subtitulo' => 'The dialect of gyms and treatments, translated directly:',
			'guia_conteudo.dic_cat1' => '💪 ABOUT THE SHAPE (BODY)',
			'guia_conteudo.dic_cat2' => '🏋️ ABOUT TRAINING',
			'guia_conteudo.dic_cat3' => '🥦 ABOUT DIET',
			'guia_conteudo.dic_cat4' => '💉 ABOUT INJECTABLES & "ADDITIVES"',
			'biometria.motivo' => 'Unlock to access your clinical data',
			'biometria.erro_cancelado' => 'Biometrics canceled. Try again or use the App password.',
			'biometria.erro_sensor' => 'Biometric sensor error.',
			'biometria.titulo' => 'Application Locked',
			'biometria.subtitulo' => 'Protecting your clinical history...',
			'biometria.btn_biometria' => 'USE BIOMETRICS',
			'biometria.btn_senha' => 'ACCESS WITH APP PASSWORD',
			'visualizador.erro_imagem' => 'Image not found.',
			'geral.sim' => 'Yes',
			'geral.nao' => 'No',
			'geral.ok' => 'OK',
			'geral.cancelar' => 'Cancel',
			'calculadora.titulo' => 'Injectables Calculator',
			'calculadora.limpar' => 'Clear All',
			'calculadora.aviso' => '⚠️ Educational tool. Confirm doses with a healthcare professional.',
			'calculadora.volume' => 'Vial Volume (mL)',
			'calculadora.concentracao' => 'Concentration',
			'calculadora.assistente' => 'Reconstitution Assistant',
			'calculadora.dose_semanal' => 'Weekly Dose',
			'calculadora.intervalo' => 'Interval (days)',
			'calculadora.unidade' => 'Unit',
			'calculadora.seringa' => 'Syringe (IU)',
			'calculadora.resultados' => 'Results',
			'calculadora.selecoes_vazias' => 'Make the selections above to calculate the amount of fluid to draw for the desired dose.',
			'calculadora.res_para_dose' => 'For the dose of ',
			'calculadora.res_aspire' => ', draw the syringe content to: ',
			'calculadora.res_ou' => ' mL or ',
			'calculadora.res_unidades' => ' units.',
			'calculadora.res_conc' => 'Reconstituted vial concentration:\n',
			'calculadora.res_contem' => 'The vial contains ',
			'calculadora.res_doses' => ' doses',
			'calculadora.res_de' => ' of ',
			'calculadora.res_cada' => ' each.',
			'calculadora.diluicao_titulo' => 'Dilution Calculator',
			'calculadora.diluicao_desc' => 'Do you want to calculate the reconstitution or find out the concentration of a vial?\n\nThis will automatically calculate the Concentration by crossing the Total Mass of the substance with the amount of liquid.',
			'calculadora.diluicao_aviso_po' => 'Use only for powder/lyophilized vials (e.g., 10 mg peptides that require dilution). If the vial already comes ready with a concentration per mL (e.g., 250 mg/mL), click No and type directly in Conc. (mg/mL).',
			'calculadora.alerta_volume_seringa' => ({required Object vol, required Object max}) => 'Volume (${vol} mL) exceeds the selected syringe capacity (${max} mL).',
			'calculadora.passo1' => 'Calculation\nSTEP 1 OF 2:',
			'calculadora.passo1_label' => 'Total Substance (mg)',
			'calculadora.passo1_hint' => 'Ex: 5 (for 5mg vials)',
			'calculadora.passo2' => 'Calculation\nSTEP 2 OF 2:',
			'calculadora.passo2_label' => 'Liquid Volume (mL)',
			'calculadora.passo2_hint' => 'How many total mL are in the vial?',
			'calculadora.msg_sucesso' => 'Dilution calculated successfully!',
			'calculadora.msg_invalido' => 'Invalid values.',
			'calculadora.simulador_titulo' => 'Release Simulator (Pharmacokinetics)',
			'calculadora.simulador_desc' => 'Test: 2 injections of 250mg of Enanthate (Day 0 and Day 7)',
			'calculadora.substancia_pesquisar' => 'Substance (Search...)',
			'calculadora.simulador_resumo' => ({required Object dose, required Object substancia, required Object dias}) => 'Simulation: ${dose} of ${substancia} every ${dias} day(s) (35 days)',
			'calculadora.simulador_vazio_desc' => 'Fill in the fields above to view the release curve.',
			'calculadora.simulador_vazio_box' => 'Fill in the fields above to generate the release curve.',
			'simulador.titulo' => 'Cycle Simulator',
			'simulador.subtitulo' => 'Build your protocol',
			'simulador.nome_ciclo' => 'Cycle Name (optional)',
			'simulador.duracao' => 'Duration',
			'simulador.semanas' => ({required Object s}) => '${s} weeks',
			'simulador.composto_title' => 'Compound(s)',
			'simulador.composto_n' => ({required Object n}) => 'Compound #${n}',
			'simulador.remover' => 'Remove Compound',
			'simulador.dose' => 'Dose (mg)',
			'simulador.categoria' => 'Category',
			'simulador.selecione' => 'Select compound',
			'simulador.esquema' => 'Dosing schedule (Schedule)',
			'simulador.freq_1' => 'Daily',
			'simulador.freq_2' => 'Every other day',
			'simulador.freq_3' => 'Every 3 days',
			'simulador.freq_4' => 'Every 4 days',
			'simulador.freq_5' => 'Every 5 days',
			'simulador.freq_7' => 'Every 7 days (1x/wk)',
			'simulador.freq_14' => 'Every 14 days',
			'simulador.de_sem' => 'From (Week)',
			'simulador.ate_sem' => 'To (Week)',
			'simulador.semana_n' => ({required Object s}) => 'Week ${s}',
			'simulador.btn_trama' => 'Simulate',
			'simulador.btn_adicionar' => 'Add Compound',
			'simulador.btn_reiniciar' => 'Reset',
			'simulador.grafico_titulo' => 'Daily Active Drug Release (mg)',
			'simulador.grafico_nota' => 'Note: The line represents the effective milligrams released into the blood each day, applying the superposition principle (accumulation) and the ester weight.',
			'dashboard_alertas.atencao_coleta' => ({required Object dias}) => 'Attention! Collection in ${dias} day(s)',
			'dashboard_alertas.texto_protecao' => 'Your biometric protection period has started. Open the clinical checklist so you don\'t invalidate the results.',
			'dashboard_alertas.btn_abrir_checklist' => 'OPEN CLINICAL CHECKLIST',
			'dashboard_alertas.coleta_agendada' => 'Scheduled Collection',
			'dashboard_alertas.texto_exames' => ({required Object dias, required Object data}) => 'You have exams scheduled for ${dias} days from now (${data}).',
			'dashboard_alertas.btn_ver_painel' => 'VIEW PANEL AND RESCHEDULE',
			'dashboard_alertas.label_mix' => 'Mix: ',
			'dashboard_alertas.label_data' => 'Date: ',
			'dashboard_alertas.label_local' => 'Site: ',
			'dashboard_alertas.label_dose' => 'Dose: ',
			'regioes.selecione' => 'Select Sites',
			'regioes.nenhum' => 'None',
			'regioes.selecionados' => ({required Object qtd}) => '${qtd} selected',
			'regioes.confirmar' => 'CONFIRM',
			'regioes.cancelar' => 'Cancel',
			'regioes.ventro_gluteo' => 'Ventrogluteal (IM)',
			'regioes.vasto_lateral' => 'Vastus Lateralis (IM)',
			'regioes.deltoide' => 'Deltoid (IM)',
			'regioes.gluteo_superior' => 'Dorsogluteal (IM)',
			'regioes.barriga' => 'Belly (SC)',
			'regioes.flanco' => 'Flank (SC)',
			'regioes.perna_anterior' => 'Anterior Thigh (SC)',
			'regioes.braco_triceps' => 'Triceps (SC)',
			'formulario_extras.dialogo_rotulo_titulo' => 'Safe Filling',
			'formulario_extras.dialogo_rotulo_desc' => 'Do you want to use the automatic Label Calculator?\n\nThis prevents errors in the conversion of medications such as Tirzepatide or Semaglutide.',
			'formulario_extras.seringa_30' => '30 IU (0.3 mL)',
			'formulario_extras.seringa_50' => '50 IU (0.5 mL)',
			'formulario_extras.seringa_100' => '100 IU (1 mL)',
			'formulario_extras.seringa_3ml' => '3 mL Syringe',
			'formulario_extras.seringa_5ml' => '5 mL Syringe',
			'formulario_extras.assistente' => 'Assistant',
			'exames.checklist_titulo' => 'Pre-Exam Protocol',
			'exames.checklist_subtitulo' => 'Confirm the rules below to avoid false positives in your hormonal results.',
			'exames.item1_tit' => '1. Strict Fasting (8 to 12h)',
			'exames.item1_desc' => 'Mandatory for Basal Insulin and Glycemia. Max 14h. Drink plenty of water, it\'s allowed!',
			'exames.item2_tit' => '2. Training Pause (48h)',
			'exames.item2_desc' => 'Suspend weightlifting. Micro-lesions falsely elevate CPK, Creatinine, and AST.',
			'exames.item3_tit' => '3. Pelvic Rest (72h)',
			'exames.item3_desc' => 'No ejaculation (avoids false Prolactin and PSA peaks). Do not ride motorcycles or bicycles.',
			'exames.item3_tit_fem' => '3. Menstrual Cycle Window',
			'exames.item3_desc_fem' => 'LH, FSH, and Estradiol: between days 2 and 5 of the cycle (follicular phase). Progesterone: about 7 days before expected menstruation (luteal phase).',
			'exames.item4_tit' => '4. Liver Protection (72h)',
			'exames.item4_desc' => 'Zero alcohol to avoid acute peaks in GGT, Triglycerides, and systemic inflammation.',
			'exames.item5_tit' => '5. Collection Time',
			'exames.item5_desc' => 'Strict collection between 07h and 09h AM to catch Testosterone, TSH, and Prolactin at their basal peak.',
			'exames.item6_tit' => '6. Cycle Fidelity',
			'exames.item6_desc' => 'Do not pause or delay injections in the app. The exam must reflect real hormonal kinetics.',
			'exames.btn_confirmar' => 'CONFIRM CHECKLIST',
			'exames.painel_titulo' => 'Laboratory Suggestion',
			'exames.painel_subtitulo' => 'Personalized panel cross-referencing biological sex, age, weight, and active protocol.',
			'exames.btn_agendar' => 'SCHEDULE COLLECTION DATE',
			'exames.btn_ja_fiz' => 'I ALREADY DID THE COLLECTION',
			'exames.btn_copiar_medico' => 'COPY LIST FOR DOCTOR',
			'exames.btn_enviar_email' => 'SEND TO MY EMAIL',
			'exames.msg_selecione_bloco' => 'Select at least one exam section.',
			'exames.email_assunto' => 'Lab Exam Suggestion - Injectables Control',
			'exames.msg_copiado' => 'List copied! Paste it into a message or take it to your appointment.',
			'exames.aviso_clinico' => 'Notice: Informational suggestion for medical discussion. Does not replace professional evaluation; intervals may be adjusted by your doctor.',
			'exames.sec_laboratoriais' => 'Lab Tests',
			'exames.sec_protocolo' => 'Protocol Specifics',
			'exames.sec_ponderal' => 'Weight & Metabolic Profile',
			'exames.sec_cardiologicos' => 'Cardiology',
			'exames.sec_imagem' => 'Imaging & Screening',
			'exames.primeiro_exame' => '1st Exam',
			'exames.periodicidade' => 'Frequency',
			'exames.nomes.hemo' => 'Complete Blood Count (CBC)',
			'exames.nomes.marcadores' => 'Inflammatory Markers (CRP and Ferritin)',
			'exames.nomes.lipidico' => 'Lipid Profile (Total Chol., HDL, LDL, VLDL, Triglycerides)',
			'exames.nomes.figado' => 'Liver Function (AST, ALT, GGT)',
			'exames.nomes.rim' => 'Kidney Function (Urea and Creatinine)',
			'exames.nomes.cpk' => 'Muscle Damage (CPK)',
			'exames.nomes.testo' => 'Total and Free Testosterone',
			'exames.nomes.e2' => 'Estradiol (E2)',
			'exames.nomes.shbg' => 'SHBG',
			'exames.nomes.dht' => 'DHT (Dihydrotestosterone)',
			'exames.nomes.prolactina' => 'Prolactin',
			'exames.nomes.tireoide' => 'Thyroid (TSH and Free T4)',
			'exames.nomes.psa' => 'Total and Free PSA (Prostate)',
			'exames.nomes.glicemia' => 'Fasting Blood Glucose',
			'exames.nomes.insulina' => 'Basal Insulin',
			'exames.nomes.hba1c' => 'Glycated Hemoglobin (HbA1c)',
			'complementos.intervalo_cada' => ({required Object dias}) => 'Interval: Every ${dias} days',
			'complementos.masculino' => 'Male',
			'complementos.feminino' => 'Female',
			'complementos.selecione_erro' => 'Select',
			'complementos.seringa_intervalo' => ({required Object seringa, required Object dias}) => 'Syringe: ${seringa} IU | Interval: ${dias} days',
			'navegacao.inicio' => 'Home',
			'navegacao.tratamento' => 'Treatment',
			'navegacao.ferramentas' => 'Tools',
			'navegacao.perfil' => 'Profile',
			'evolucao.titulo' => 'Clinical Progress',
			'evolucao.card_subtitulo' => 'Lab history, alerts, bioimpedance, and charts.',
			'evolucao.aba_alertas' => 'Alerts',
			'evolucao.aba_tabela' => 'Table',
			'evolucao.aba_graficos' => 'Charts',
			'evolucao.btn_registrar' => 'Log Entry',
			'evolucao.btn_salvar' => 'SAVE RECORD',
			'evolucao.modal_novo' => 'New Clinical Record',
			'evolucao.modal_editar' => 'Edit Clinical Record',
			'evolucao.tipo_sangue' => 'Blood Test',
			'evolucao.tipo_corpo' => 'Bioimpedance / Body',
			'evolucao.data_registro' => 'Record Date',
			'evolucao.instrucao_laudo' => 'Fill in only the markers present in your lab report:',
			'evolucao.obs_opcional' => 'Notes (optional)',
			'evolucao.sem_resultados' => 'No results logged yet',
			'evolucao.sem_resultados_desc' => 'Tap the button below to log your first blood test or bioimpedance and track your progress.',
			'evolucao.tudo_na_faixa' => 'Last Exam: All Within Range',
			'evolucao.ultima_bio' => 'Latest Bioimpedance',
			'evolucao.historico_titulo' => 'Record History',
			'evolucao.sem_categoria' => 'No records in this category.',
			'evolucao.escolha_marcador' => 'Select Marker to View',
			'evolucao.sem_dados_marcador' => 'No data logged for this marker.',
			'evolucao.tooltip_email' => 'Send report to my email',
			'evolucao.tooltip_copiar' => 'Copy report for doctor',
			'evolucao.msg_copiado' => 'Report copied! Paste it into a message or bring it to your appointment.',
			'evolucao.msg_salvo' => 'Record saved successfully!',
			'evolucao.msg_excluido' => 'Record deleted successfully!',
			'evolucao.excluir_titulo' => 'Delete Record',
			'evolucao.excluir_desc' => 'Are you sure you want to delete this clinical record? This action cannot be undone.',
			'evolucao.btn_excluir' => 'Delete',
			'evolucao.alertas_titulo' => ({required Object qtd}) => '${qtd} Marker(s) for Medical Evaluation',
			'evolucao.label_data' => ({required Object data}) => 'Date: ${data}',
			'evolucao.protocolo_data' => ({required Object protocolo}) => 'Protocol on date: ${protocolo}',
			'evolucao.ref_leve_medico' => ({required Object faixa}) => 'Ref: ${faixa} — Share with your doctor.',
			'evolucao.hist_exame' => ({required Object data}) => 'Lab Exam • ${data}',
			'evolucao.hist_marcadores' => ({required Object qtd}) => '${qtd} marker(s) logged',
			'evolucao.hist_corpo' => ({required Object data}) => 'Body • ${data}',
			'evolucao.hist_medidas' => 'Body measurements',
			'evolucao.col_marcador' => 'Marker',
			'evolucao.grafico_ref' => ({required Object sexo, required Object faixa}) => 'Reference range (${sexo}): ${faixa}. The green area indicates the expected range.',
			'evolucao.helper_glicose' => ' • Use fasting glucose only (not eAG from HbA1c)',
			'evolucao.helper_hba1c' => ' • Enter value in % (HbA1c)',
			'evolucao.erro_sem_medida' => 'Enter at least one measurement.',
			'evolucao.erro_sem_resultado' => 'Enter at least one lab result.',
			'evolucao.email_assunto' => 'Clinical Progress Report - Injectables Control',
			'evolucao.rel_titulo' => 'CLINICAL PROGRESS REPORT',
			'evolucao.rel_perfil' => ({required Object sexo, required Object idade}) => 'Profile: ${sexo} | ${idade} years old',
			'evolucao.rel_atencao' => ({required Object data}) => '⚠️ POINTS OF ATTENTION (${data}):',
			'evolucao.rel_critico' => 'CRITICAL',
			'evolucao.rel_alerta' => 'ATTENTION',
			'evolucao.rel_ultimos_exames' => '🧪 LATEST LAB EXAMS:',
			'evolucao.rel_protocolo_ativo' => ({required Object protocolo}) => 'Active protocol: ${protocolo}',
			'evolucao.rel_ultima_bio' => ({required Object data}) => '📏 LATEST BIOIMPEDANCE / MEASUREMENTS (${data}):',
			'evolucao.rel_aviso' => 'Notice: Report generated to support medical consultation. Does not replace professional evaluation.',
			'cronograma_modal.titulo' => 'Schedule Period',
			'cronograma_modal.frasco_atual' => ({required Object vol}) => 'Current vial (${vol} mL)',
			'cronograma_modal.frasco_novo' => ({required Object vol}) => 'New vial (${vol} mL)',
			'cronograma_modal.op_frasco' => 'Full vial',
			'cronograma_modal.op_frasco_sub' => 'Until balance runs out',
			'cronograma_modal.op_semanas' => 'By Weeks',
			'cronograma_modal.op_semanas_sub' => 'E.g.: 4 or 8 weeks',
			'cronograma_modal.op_meses' => 'By Months',
			'cronograma_modal.op_meses_sub' => 'E.g.: 3 months',
			'cronograma_modal.op_injecoes' => 'By Injections',
			'cronograma_modal.op_injecoes_sub' => 'Exact number of doses',
			'cronograma_modal.lbl_semanas' => 'Weeks',
			'cronograma_modal.lbl_meses' => 'Months',
			'cronograma_modal.lbl_injecoes' => 'Injections',
			'cronograma_modal.btn_gerar_uma' => 'GENERATE 1 INJECTION',
			'cronograma_modal.btn_gerar_varias' => ({required Object qtd}) => 'GENERATE ${qtd} INJECTIONS',
			'cronograma_modal.btn_informe_qtd' => 'ENTER QUANTITY',
			'pro.title' => 'Controle de Injetáveis PRO',
			'pro.subtitle' => 'Unlimited protocols, clinical intelligence, and complete safety in one place.',
			'pro.badgeBestValue' => 'BEST VALUE • 50% OFF',
			'pro.trialBadge' => '7-day free trial',
			'pro.earlyAdopterBanner' => 'You\'re a Founding Member! Free PRO access unlocked for 30 days.',
			'pro.planAnnual' => 'Annual',
			'pro.planMonthly' => 'Monthly',
			'pro.planLifetime' => 'Lifetime',
			'pro.perYear' => '/year',
			'pro.perMonth' => '/month',
			'pro.oneTime' => 'one-time payment',
			'pro.ctaSubscribe' => 'Continue',
			'pro.ctaStartTrial' => 'Start 7-day free trial',
			'pro.restorePurchases' => 'Restore purchases',
			'pro.restoredSuccess' => 'Subscription restored successfully!',
			'pro.restoredEmpty' => 'No active subscription found on this Google account.',
			'pro.purchaseSuccess' => 'Welcome to PRO! All features are now unlocked.',
			'pro.purchaseError' => 'Could not complete the purchase. Please try again.',
			'pro.loadingPlans' => 'Loading plans...',
			'pro.plansUnavailable' => 'Plans unavailable right now. Check your connection.',
			'pro.legalNotice' => 'Subscription automatically renews unless canceled at least 24 hours before the end of the current period in Google Play Store settings.',
			'pro.features.unlimitedMeds' => 'Unlimited medications, cycles & Safe Mix',
			'pro.features.labEngine' => 'Full Lab Exams Engine (90/180/365d) & doctor report',
			'pro.features.clinicalEvolution' => 'Unlimited Clinical Evolution & comparison charts',
			'pro.features.simulator' => 'Full Pharmacokinetic Cycle Simulator',
			'pro.features.aiAssistant' => 'AI Clinical Assistant (up to 150 queries/month)',
			'pro.features.bloodPressure' => 'Blood Pressure Diary (HBPM) with charts & medical report',
			'pro.softPaywall.badge' => 'PRO FEATURE',
			'pro.softPaywall.cta' => 'Unlock PRO',
			'pro.softPaywall.later' => 'Not now',
			'pressao.titulo' => 'Blood Pressure (HBPM)',
			'pressao.card_subtitulo' => 'Track daily BP (HBPM), pulse, and oral medications.',
			'pressao.ultima_medicao' => ({required Object pas, required Object pad, required Object bpm, required Object data}) => 'Latest: ${pas}×${pad} mmHg${bpm} (${data})',
			'pressao.btn_medir' => 'Log BP',
			'pressao.modal_novo' => 'New Blood Pressure Reading',
			'pressao.modal_editar' => 'Edit Blood Pressure Reading',
			'pressao.data' => 'Date',
			'pressao.hora' => 'Time',
			'pressao.sistolica' => 'Systolic',
			'pressao.diastolica' => 'Diastolic',
			'pressao.pulso' => 'Pulse',
			'pressao.momento_titulo' => 'Reading Context',
			'pressao.momentos.jejum' => 'Waking up (Fasting)',
			'pressao.momentos.tarde' => 'Afternoon / Post-protocol',
			'pressao.momentos.noite' => 'Evening',
			'pressao.momentos.pos_treino' => 'Post-workout',
			'pressao.momentos.sintomatico' => 'Symptomatic',
			'pressao.orais_label' => 'Oral Medications / Supplements (optional)',
			'pressao.orais_hint' => 'E.g.: Clenbuterol 40mcg, T4 100mcg...',
			'pressao.obs_label' => 'Notes (optional)',
			'pressao.obs_hint' => 'E.g.: 4h after dose, mild headache...',
			'pressao.btn_salvar' => 'SAVE READING',
			'pressao.erro_valores' => 'Enter valid Systolic and Diastolic values.',
			'pressao.msg_salvo' => 'Reading saved successfully!',
			'pressao.msg_excluido' => 'Reading deleted successfully!',
			'pressao.excluir_titulo' => 'Delete Reading',
			'pressao.excluir_desc' => 'Are you sure you want to delete this blood pressure reading? This action cannot be undone.',
			'pressao.media_titulo' => ({required Object dias, required Object qtd}) => 'Average over last ${dias} days (${qtd} readings)',
			'pressao.alerta_mrpa' => 'Home average above 130×80 mmHg (HBPM target). Share your history with your doctor.',
			'pressao.grafico_pro_titulo' => 'Trend Chart (Systolic × Diastolic)',
			'pressao.grafico_pro_sub' => 'PRO feature — view 7, 14, 30, and 90-day trends.',
			'pressao.grafico_minimo' => 'Log at least 2 readings in this period to view the chart.',
			'pressao.sem_medicoes' => 'No readings in the last days',
			'pressao.sem_medicoes_desc' => 'Log your blood pressure upon waking (fasting) and 4–6h later to track your protocol response.',
			'pressao.historico_titulo' => 'Reading History',
			'pressao.orais_prefix' => 'Oral: ',
			'pressao.tooltip_email' => 'Send report by email',
			'pressao.tooltip_copiar' => 'Copy medical report',
			'pressao.msg_copiado' => 'Blood pressure report copied!',
			'pressao.class_normal' => 'Normal BP',
			'pressao.class_pre' => 'Pre-hypertension',
			'pressao.class_est1' => 'Hypertension Stage 1',
			'pressao.class_est2' => 'Hypertension Stage 2',
			'pressao.class_est3' => 'Hypertension Stage 3',
			'clinico.acompanhamento' => 'Tracking',
			'clinico.alerta_critico_alto' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} critically high (${valor} ${unidade}). Bring this result for medical evaluation.',
			'clinico.alerta_critico_baixo' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} critically low (${valor} ${unidade}). Bring this result for medical evaluation.',
			'clinico.alerta_atencao_alto' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} above reference range (${valor} ${unidade}). Follow up with your doctor.',
			'clinico.alerta_atencao_baixo' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} below reference range (${valor} ${unidade}). Follow up with your doctor.',
			'clinico.alerta_normal' => 'Within reference range.',
			'clinico.categorias.seguranca' => 'Safety & Blood',
			'clinico.categorias.figadoRins' => 'Liver & Kidneys',
			'clinico.categorias.lipidios' => 'Lipids & Inflammation',
			'clinico.categorias.hormonal' => 'Hormonal',
			'clinico.categorias.metabolico' => 'Metabolic',
			'clinico.categorias.bioimpedancia' => 'Body & Bioimpedance',
			'clinico.categorias.medidas' => 'Body Measurements',
			'clinico.marcadores.hematocrito' => 'Hematocrit',
			'clinico.marcadores.hemoglobina' => 'Hemoglobin',
			'clinico.marcadores.tgo' => 'AST (SGOT)',
			'clinico.marcadores.tgp' => 'ALT (SGPT)',
			'clinico.marcadores.ggt' => 'GGT (Gamma-GT)',
			'clinico.marcadores.ureia' => 'Urea (BUN)',
			'clinico.marcadores.creatinina' => 'Creatinine',
			'clinico.marcadores.cpk' => 'CPK (Creatine Kinase)',
			'clinico.marcadores.cistatina_c' => 'Cystatin C',
			'clinico.marcadores.acido_urico' => 'Uric Acid',
			'clinico.marcadores.colesterol_total' => 'Total Cholesterol',
			'clinico.marcadores.hdl' => 'HDL Cholesterol',
			'clinico.marcadores.ldl' => 'LDL Cholesterol',
			'clinico.marcadores.vldl' => 'VLDL Cholesterol',
			'clinico.marcadores.triglicerideos' => 'Triglycerides',
			'clinico.marcadores.apob' => 'Apolipoprotein B (ApoB)',
			'clinico.marcadores.pcr_us' => 'hs-CRP (High-Sensitivity)',
			'clinico.marcadores.ferritina' => 'Ferritin',
			'clinico.marcadores.ferro_serico' => 'Serum Iron',
			'clinico.marcadores.testosterona_total' => 'Total Testosterone',
			'clinico.marcadores.testosterona_livre' => 'Free Testosterone',
			'clinico.marcadores.dht' => 'DHT (Dihydrotestosterone)',
			'clinico.marcadores.estradiol' => 'Estradiol (E2)',
			'clinico.marcadores.progesterona' => 'Progesterone',
			'clinico.marcadores.shbg' => 'SHBG',
			'clinico.marcadores.prolactina' => 'Prolactin',
			'clinico.marcadores.tsh' => 'TSH',
			'clinico.marcadores.t4_livre' => 'Free T4',
			'clinico.marcadores.psa_total' => 'Total PSA',
			'clinico.marcadores.psa_livre' => 'Free PSA',
			'clinico.marcadores.glicemia' => 'Fasting Glucose',
			'clinico.marcadores.insulina' => 'Fasting Insulin',
			'clinico.marcadores.hba1c' => 'HbA1c (Glycated Hemogl.)',
			'clinico.marcadores.igf1' => 'IGF-1 (Somatomedin C)',
			'clinico.marcadores.vitamina_d' => 'Vitamin D (25-OH)',
			'clinico.marcadores.vitamina_b12' => 'Vitamin B12',
			'clinico.marcadores.peso_kg' => 'Body Weight',
			'clinico.marcadores.massa_magra_kg' => 'Lean Mass',
			'clinico.marcadores.bf_percent' => 'Body Fat (BF%)',
			'clinico.marcadores.gordura_visceral' => 'Visceral Fat',
			'clinico.marcadores.cintura_cm' => 'Waist / Abdomen',
			'clinico.marcadores.torax_cm' => 'Chest',
			'clinico.marcadores.braco_cm' => 'Arm',
			'clinico.marcadores.coxa_cm' => 'Thigh',
			'lab_engine.exames.hemograma' => 'Complete Blood Count (CBC — focus on Hematocrit, Hemoglobin, and Platelets)',
			'lab_engine.exames.glicemia_insulina' => 'Fasting Glucose, Fasting Insulin, and HOMA-IR Index',
			'lab_engine.exames.hba1c' => 'Glycated Hemoglobin (HbA1c)',
			'lab_engine.exames.lipidograma' => 'Total Cholesterol, HDL, LDL, VLDL, and Triglycerides',
			'lab_engine.exames.apob_lpa' => 'Apolipoprotein B (ApoB) and Lipoprotein(a) [Lp(a) — once in a lifetime]',
			'lab_engine.exames.hepatico' => 'AST (SGOT), ALT (SGPT), GGT, Alkaline Phosphatase, and Bilirubin',
			'lab_engine.exames.renal' => 'Urea (BUN), Creatinine, eGFR, Urinalysis, and Urine Albumin/Creatinine Ratio',
			'lab_engine.exames.cistatina_c' => 'Cystatin C (optional — recommended for high muscle mass or elevated Creatinine)',
			'lab_engine.exames.eletrolitos' => 'Electrolytes (Sodium, Potassium, Magnesium, and Total Calcium)',
			'lab_engine.exames.inflamatorios' => 'High-Sensitivity CRP (hs-CRP), Ferritin, Homocysteine, Uric Acid, and CPK',
			'lab_engine.exames.hormonios_base_fem' => 'Total Testosterone (LC-MS/MS if available), Free Testosterone (calculated), SHBG, Albumin, Estradiol (E2), Prolactin, LH, FSH, DHT (when indicated), TSH, Free T4, and Free T3 (when indicated)',
			'lab_engine.exames.hormonios_base_masc' => 'Total/Free Testosterone (or calculated), SHBG, Albumin, Estradiol (E2), Prolactin, LH and FSH (when indicated), DHT (when indicated), TSH, Free T4, and Free T3 (when indicated)',
			'lab_engine.exames.vitaminas' => 'Vitamins & Minerals (25-OH Vitamin D, Vitamin B12, Folate, and Zinc)',
			'lab_engine.exames.pa_mapa' => 'Systolic & Diastolic Blood Pressure (Home monitoring / 24h ABPM)',
			'lab_engine.exames.cardio_base' => 'Resting ECG, Transthoracic Echocardiogram, and Stress Test',
			'lab_engine.exames.usg_abdome' => 'Full Abdominal Ultrasound',
			'lab_engine.exames.bioimpedancia_dexa' => 'Bioimpedance or Body Composition DEXA',
			'lab_engine.exames.amilase_lipase' => 'Amylase and Lipase (Pancreas)',
			'lab_engine.exames.cobre_zinco' => 'Serum Copper, Ceruloplasmin, and Serum Zinc',
			'lab_engine.exames.igf1' => 'IGF-1 (Somatomedin C)',
			'lab_engine.exames.ferro_serico' => 'Serum Iron',
			'lab_engine.exames.espermograma' => 'Semen Analysis (optional / fertility)',
			'lab_engine.exames.psa' => 'Total PSA (Free PSA only if Total is elevated)',
			'lab_engine.exames.urologico_prostata' => 'Urological exam and Prostate/Urinary Tract Ultrasound',
			'lab_engine.exames.escore_calcio' => 'Coronary Calcium Score / Coronary CT Angiography (at medical discretion)',
			_ => null,
		} ?? switch (path) {
			'lab_engine.exames.doppler_carotidas' => 'Carotid and Vertebral Artery Doppler',
			'lab_engine.exames.dexa_ossea' => 'Bone Densitometry (DEXA)',
			'lab_engine.exames.colonoscopia' => 'Colonoscopy (or Fecal Occult Blood Test)',
			'lab_engine.exames.ferro_transferrina' => 'Serum Iron and Transferrin Saturation Index',
			'lab_engine.exames.hormonios_fem' => 'Progesterone, DHEA-S, and Androstenedione',
			'lab_engine.exames.beta_hcg' => 'Beta-hCG (pregnancy screening)',
			'lab_engine.exames.usg_pelvica_mamas' => 'Pelvic/Transvaginal Ultrasound and Breast Ultrasound',
			'lab_engine.exames.papanicolau' => 'Pap Smear (Cervical Screening)',
			'lab_engine.exames.mamografia' => 'Bilateral Mammography',
			'lab_engine.exames.totg_75g' => 'Oral Glucose Tolerance Test (75g OGTT / Glucose & Insulin Curve)',
			'lab_engine.exames.fibroscan' => 'Liver Elastography (FibroScan)',
			'lab_engine.exames.polissonografia' => 'Polysomnography (sleep apnea screening)',
			'lab_engine.exames.proteinas_pre_albumina' => 'Total Protein & Fractions + Prealbumin',
			'lab_engine.relatorio.cabecalho' => 'LAB EXAM SUGGESTION',
			'lab_engine.relatorio.subcabecalho' => 'Generated by Injectables Control App',
			'lab_engine.relatorio.sec_lab' => '1. LAB TESTS',
			'lab_engine.relatorio.sec_proto' => '2. PROTOCOL SPECIFICS',
			'lab_engine.relatorio.sec_pond' => '3. WEIGHT & METABOLIC PROFILE',
			'lab_engine.relatorio.sec_cardio' => '4. CARDIOLOGY',
			'lab_engine.relatorio.sec_img' => '5. IMAGING & SCREENING',
			'lab_engine.relatorio.orientacoes_titulo' => 'COLLECTION & FOLLOW-UP GUIDELINES:',
			'lab_engine.relatorio.orient_1' => '• 8 to 12 hours fasting (as instructed by the lab).',
			'lab_engine.relatorio.orient_2' => '• Trough collection: draw blood on injection day, BEFORE injecting.',
			'lab_engine.relatorio.orient_3' => '• Avoid intense training 24–48h prior (prevents false CPK and AST/ALT spikes).',
			'lab_engine.relatorio.orient_4' => '• Inform the lab of all hormones, medications, and supplements in use.',
			'lab_engine.relatorio.orient_5' => '• During continuous testosterone use, LH and FSH remain suppressed and only need to be ordered when clinically indicated.',
			'lab_engine.relatorio.ciclo_titulo' => 'MENSTRUAL CYCLE WINDOW (FEMALE PROFILE):',
			'lab_engine.relatorio.ciclo_1' => '• LH, FSH, and Estradiol: between days 2 and 5 of the cycle (follicular phase).',
			'lab_engine.relatorio.ciclo_2' => '• Progesterone: about 7 days before expected menstruation (luteal phase).',
			'lab_engine.relatorio.ciclo_3' => '• Note: normal lab results do not eliminate the risk of irreversible virilizing effects (voice deepening, clitoral enlargement, alopecia).',
			'lab_engine.relatorio.angio_titulo' => 'SPECIFIC PREPARATION — CORONARY CT ANGIOGRAPHY:',
			'lab_engine.relatorio.angio_1' => '• Requires recent Creatinine prior to the exam (renal safety for iodinated contrast).',
			'lab_engine.relatorio.angio_2' => '• 4-hour fasting (different from the 8–12h blood test fast).',
			'lab_engine.relatorio.angio_3' => '• Zero caffeine, pre-workouts, energy drinks, or stimulants for 24h prior (keeps heart rate low for image clarity).',
			'lab_engine.relatorio.angio_4' => '• Inform your doctor about contrast allergies or metformin use.',
			'lab_engine.relatorio.aviso_final' => 'Notice: Informational list for medical discussion. Acute symptoms require immediate evaluation without waiting for the 45 or 90-day window.',
			'interferencias.secao_relatorio' => '⚠️ DETECTED MEDICATION INTERFERENCES:',
			'interferencias.orais_perfil_label' => 'Continuous Oral Medications / Adjuvants',
			'interferencias.orais_perfil_hint' => 'E.g.: Finasteride 1mg, Dutasteride, Biotin, Metformin, Creatine...',
			'interferencias.orais_perfil_helper' => 'Used to detect lab exam interferences (e.g., Finasteride × PSA).',
			'interferencias.psa_5ar_titulo' => 'PSA Interference (5-Alpha-Reductase Inhibitor)',
			'interferencias.psa_5ar_msg' => ({required Object substancia}) => '${substancia} lowers serum PSA by ~50% after ~6 months (false-negative risk). Values must be adjusted (typically doubled) and tracked against nadir. Always inform your doctor.',
			'interferencias.tremb_e2_titulo' => 'Estradiol Interference (Immunoassay)',
			'interferencias.tremb_e2_msg' => ({required Object substancia}) => '${substancia} may cause false-positive high Estradiol (E2) on standard immunoassays (ECLIA/CMIA). Prefer LC-MS/MS testing and inform your doctor.',
			'interferencias.nandro_testo_titulo' => 'Total Testosterone Interference',
			'interferencias.nandro_testo_msg' => ({required Object substancia}) => '${substancia} may cross-react in standard Total Testosterone immunoassays. Consider LC-MS/MS if clinical discrepancy occurs.',
			'interferencias.biotina_titulo' => 'Thyroid & Hormone Interference (Biotin)',
			'interferencias.biotina_msg' => ({required Object substancia}) => 'High-dose ${substancia} can cause falsely low TSH and falsely high Free T4. Pause 48–72h before blood draw and inform the lab.',
			'interferencias.creatina_titulo' => 'Physiological Creatinine Elevation',
			'interferencias.creatina_msg' => ({required Object substancia}) => '${substancia} and high muscle mass can raise Creatinine without true kidney injury. Cross-check with Cystatin C.',
			'interferencias.metformina_titulo' => 'Vitamin B12 & Contrast Caution',
			'interferencias.metformina_msg' => ({required Object substancia}) => 'Long-term ${substancia} may deplete Vitamin B12 and requires medical guidance regarding temporary pause before iodinated contrast imaging (e.g., Coronary CT Angiography).',
			_ => null,
		};
	}
}
