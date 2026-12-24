///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'translations.g.dart';

// Path: <root>
typedef TranslationsPt = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$notificacoes$pt notificacoes = Translations$notificacoes$pt.internal(_root);
	late final Translations$erros$pt erros = Translations$erros$pt.internal(_root);
	late final Translations$login$pt login = Translations$login$pt.internal(_root);
	late final Translations$perfil$pt perfil = Translations$perfil$pt.internal(_root);
	late final Translations$guia$pt guia = Translations$guia$pt.internal(_root);
	late final Translations$dashboard$pt dashboard = Translations$dashboard$pt.internal(_root);
	late final Translations$setup$pt setup = Translations$setup$pt.internal(_root);
	late final Translations$formulario$pt formulario = Translations$formulario$pt.internal(_root);
	late final Translations$cronograma$pt cronograma = Translations$cronograma$pt.internal(_root);
	late final Translations$guia_conteudo$pt guia_conteudo = Translations$guia_conteudo$pt.internal(_root);
	late final Translations$biometria$pt biometria = Translations$biometria$pt.internal(_root);
	late final Translations$visualizador$pt visualizador = Translations$visualizador$pt.internal(_root);
	late final Translations$geral$pt geral = Translations$geral$pt.internal(_root);
	late final Translations$calculadora$pt calculadora = Translations$calculadora$pt.internal(_root);
	late final Translations$simulador$pt simulador = Translations$simulador$pt.internal(_root);
	late final Translations$dashboard_alertas$pt dashboard_alertas = Translations$dashboard_alertas$pt.internal(_root);
	late final Translations$regioes$pt regioes = Translations$regioes$pt.internal(_root);
	late final Translations$formulario_extras$pt formulario_extras = Translations$formulario_extras$pt.internal(_root);
	late final Translations$exames$pt exames = Translations$exames$pt.internal(_root);
	late final Translations$complementos$pt complementos = Translations$complementos$pt.internal(_root);
	late final Translations$navegacao$pt navegacao = Translations$navegacao$pt.internal(_root);
	late final Translations$evolucao$pt evolucao = Translations$evolucao$pt.internal(_root);
	late final Translations$cronograma_modal$pt cronograma_modal = Translations$cronograma_modal$pt.internal(_root);
	late final Translations$pro$pt pro = Translations$pro$pt.internal(_root);
	late final Translations$pressao$pt pressao = Translations$pressao$pt.internal(_root);
	late final Translations$clinico$pt clinico = Translations$clinico$pt.internal(_root);
	late final Translations$lab_engine$pt lab_engine = Translations$lab_engine$pt.internal(_root);
	late final Translations$interferencias$pt interferencias = Translations$interferencias$pt.internal(_root);
	late final Translations$cyclePlanner$pt cyclePlanner = Translations$cyclePlanner$pt.internal(_root);
}

// Path: notificacoes
class Translations$notificacoes$pt {
	Translations$notificacoes$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Dia de Injeção! 💉'
	String get titulo_injecao => 'Dia de Injeção! 💉';

	/// pt: 'Hoje é dia de aplicar ${medicamento} (${local}).'
	String corpo_injecao({required Object medicamento, required Object local}) => 'Hoje é dia de aplicar ${medicamento} (${local}).';
}

// Path: erros
class Translations$erros$pt {
	Translations$erros$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Verifique a sua ligação à internet e tente novamente.'
	String get sem_internet => 'Verifique a sua ligação à internet e tente novamente.';

	/// pt: 'Falha ao iniciar o aplicativo'
	String get falha_app => 'Falha ao iniciar o aplicativo';
}

// Path: login
class Translations$login$pt {
	Translations$login$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Controle de Injetáveis'
	String get titulo => 'Controle de Injetáveis';

	/// pt: 'Email'
	String get email => 'Email';

	/// pt: 'Palavra-passe'
	String get senha => 'Palavra-passe';

	/// pt: 'ENTRAR'
	String get entrar => 'ENTRAR';

	/// pt: 'CRIAR NOVA CONTA'
	String get criar_conta => 'CRIAR NOVA CONTA';

	/// pt: 'Esqueci minha senha'
	String get esqueci_senha => 'Esqueci minha senha';
}

// Path: perfil
class Translations$perfil$pt {
	Translations$perfil$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Meu Perfil'
	String get titulo => 'Meu Perfil';

	/// pt: 'Idioma / Language'
	String get idioma => 'Idioma / Language';

	/// pt: 'Dados Biológicos'
	String get dados_biologicos => 'Dados Biológicos';

	/// pt: 'Estas informações são essenciais para que o aplicativo cruze a sua idade, sexo biológico e peso, gerando painéis de exames clínicos precisos e totalmente seguros.'
	String get descricao_biologicos => 'Estas informações são essenciais para que o aplicativo cruze a sua idade, sexo biológico e peso, gerando painéis de exames clínicos precisos e totalmente seguros.';

	/// pt: 'Nome Completo'
	String get nome => 'Nome Completo';

	/// pt: 'Peso (kg)'
	String get peso => 'Peso (kg)';

	/// pt: 'Sexo Biológico'
	String get sexo => 'Sexo Biológico';

	/// pt: 'Data de Nascimento (DD/MM/AAAA)'
	String get data_nascimento => 'Data de Nascimento (DD/MM/AAAA)';

	/// pt: 'SALVAR PERFIL'
	String get btn_salvar => 'SALVAR PERFIL';

	/// pt: 'Perfil salvo com sucesso!'
	String get msg_sucesso => 'Perfil salvo com sucesso!';

	/// pt: 'Erro ao salvar: '
	String get msg_erro => 'Erro ao salvar: ';

	/// pt: 'Por favor, selecione o sexo biológico.'
	String get erro_sexo => 'Por favor, selecione o sexo biológico.';

	/// pt: 'Digite uma data de nascimento válida (DD/MM/AAAA).'
	String get erro_data => 'Digite uma data de nascimento válida (DD/MM/AAAA).';
}

// Path: guia
class Translations$guia$pt {
	Translations$guia$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Guia e Termos de Uso'
	String get titulo => 'Guia e Termos de Uso';

	/// pt: '⬇️ Role a tela até o final para habilitar o aceite.'
	String get aviso_scroll => '⬇️ Role a tela até o final para habilitar o aceite.';

	/// pt: 'Declaro que li as instruções, estou ciente dos riscos médicos e aceito os Termos de Responsabilidade e Isenção.'
	String get texto_aceite => 'Declaro que li as instruções, estou ciente dos riscos médicos e aceito os Termos de Responsabilidade e Isenção.';

	/// pt: 'ESTOU CIENTE E ACEITO'
	String get btn_aceitar => 'ESTOU CIENTE E ACEITO';

	/// pt: 'Termos aceitos e registrados. Uso liberado!'
	String get msg_sucesso => 'Termos aceitos e registrados. Uso liberado!';

	/// pt: 'Erro ao registrar: '
	String get msg_erro => 'Erro ao registrar: ';

	/// pt: 'Sair do App'
	String get tooltip_sair => 'Sair do App';
}

// Path: dashboard
class Translations$dashboard$pt {
	Translations$dashboard$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Tratamento'
	String get titulo => 'Tratamento';

	/// pt: 'Resumo Clínico'
	String get resumo_clinico => 'Resumo Clínico';

	/// pt: 'Próxima Aplicação'
	String get proxima_aplicacao => 'Próxima Aplicação';

	/// pt: 'Última Aplicação'
	String get ultima_aplicacao => 'Última Aplicação';

	/// pt: 'GERIR MEDICAMENTOS'
	String get gerir_medicamentos => 'GERIR MEDICAMENTOS';

	/// pt: 'Nenhuma aplicação futura agendada.'
	String get nenhuma_aplicacao => 'Nenhuma aplicação futura agendada.';

	/// pt: 'Nenhum histórico de aplicações.'
	String get nenhum_historico => 'Nenhum histórico de aplicações.';

	/// pt: 'Base clínica de 117 compostos, misturas e assistente IA.'
	String get peptidedb_subtitulo => 'Base clínica de 117 compostos, misturas e assistente IA.';
}

// Path: setup
class Translations$setup$pt {
	Translations$setup$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Banco de Medicamentos'
	String get titulo => 'Banco de Medicamentos';

	/// pt: 'NOVO'
	String get btn_novo => 'NOVO';

	/// pt: 'Nenhum medicamento configurado.'
	String get nenhum_medicamento => 'Nenhum medicamento configurado.';

	/// pt: 'Simulador de Ciclos'
	String get simulador_titulo => 'Simulador de Ciclos';

	/// pt: 'Planeie os seus protocolos e visualize a libertação no sangue.'
	String get simulador_subtitulo => 'Planeie os seus protocolos e visualize a libertação no sangue.';
}

// Path: formulario
class Translations$formulario$pt {
	Translations$formulario$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Novo Medicamento'
	String get titulo_novo => 'Novo Medicamento';

	/// pt: 'Editar Medicamento'
	String get titulo_editar => 'Editar Medicamento';

	/// pt: 'ATUALIZAR MEDICAMENTO'
	String get btn_atualizar => 'ATUALIZAR MEDICAMENTO';

	/// pt: 'GUARDAR MEDICAMENTO'
	String get btn_guardar => 'GUARDAR MEDICAMENTO';

	/// pt: 'ENCERRAR TRATAMENTO (ARQUIVAR)'
	String get btn_arquivar => 'ENCERRAR TRATAMENTO (ARQUIVAR)';

	/// pt: 'Mix Selecionado'
	String get campo_mix => 'Mix Selecionado';

	/// pt: 'Medicamento (Digitar)'
	String get campo_medicamento => 'Medicamento (Digitar)';

	/// pt: 'Catálogo (Pesquisar...)'
	String get campo_catalogo => 'Catálogo (Pesquisar...)';

	/// pt: 'NOVO'
	String get btn_novo_catalogo => 'NOVO';

	/// pt: 'CATÁLOGO'
	String get btn_abrir_catalogo => 'CATÁLOGO';

	/// pt: 'CRIAR MIX'
	String get btn_criar_mix => 'CRIAR MIX';

	/// pt: 'MODO MIX ATIVADO'
	String get modo_mix_titulo => 'MODO MIX ATIVADO';

	/// pt: 'Pode alterar o Intervalo, Seringa e Locais livremente. Para alterar as DOSES base, clique em DESMEMBRAR MIX.'
	String get modo_mix_editar => 'Pode alterar o Intervalo, Seringa e Locais livremente. Para alterar as DOSES base, clique em DESMEMBRAR MIX.';

	/// pt: 'O Intervalo, Seringa e Região foram importados automaticamente.'
	String get modo_mix_novo => 'O Intervalo, Seringa e Região foram importados automaticamente.';

	/// pt: 'Intervalo (dias)'
	String get campo_intervalo => 'Intervalo (dias)';

	/// pt: 'Qtd. Frascos'
	String get qtd_curto => 'Qtd. Frascos';

	/// pt: 'Vol. (mL)'
	String get vol_curto => 'Vol. (mL)';

	/// pt: 'Conc. (mg/mL)'
	String get conc_curto => 'Conc. (mg/mL)';

	/// pt: 'Dose Semanal'
	String get campo_dose_semanal => 'Dose Semanal';

	/// pt: 'Unidade'
	String get campo_unidade => 'Unidade';

	/// pt: 'Dose Calculada por Aplicação:'
	String get resultado_dose => 'Dose Calculada por Aplicação:';

	/// pt: 'Aguardando valores...'
	String get resultado_vazio => 'Aguardando valores...';

	/// pt: 'Seringa (UI)'
	String get campo_seringa => 'Seringa (UI)';

	/// pt: 'Locais do Rodízio'
	String get campo_locais => 'Locais do Rodízio';

	/// pt: 'Data de Início'
	String get campo_data => 'Data de Início';

	/// pt: 'Hora da Aplicação'
	String get campo_hora => 'Hora da Aplicação';

	/// pt: 'Intervalo (Dias)'
	String get freq_intervalo => 'Intervalo (Dias)';

	/// pt: 'Dias da Semana'
	String get freq_dias_semana => 'Dias da Semana';

	Map<String, String> get dias_semana => {
		'1': 'Seg',
		'2': 'Ter',
		'3': 'Qua',
		'4': 'Qui',
		'5': 'Sex',
		'6': 'Sáb',
		'7': 'Dom',
	};
}

// Path: cronograma
class Translations$cronograma$pt {
	Translations$cronograma$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Cronograma: ${nome}'
	String titulo({required Object nome}) => 'Cronograma: ${nome}';

	/// pt: 'GERAR NOVO CICLO'
	String get btn_gerar_novo => 'GERAR NOVO CICLO';

	/// pt: 'Nenhum cronograma gerado ainda.'
	String get nenhum_gerado => 'Nenhum cronograma gerado ainda.';

	/// pt: 'GERAR CRONOGRAMA'
	String get btn_gerar => 'GERAR CRONOGRAMA';

	/// pt: 'Seringa: ${seringa} UI | Intervalo: ${intervalo} dias'
	String info_seringa({required Object seringa, required Object intervalo}) => 'Seringa: ${seringa} UI | Intervalo: ${intervalo} dias';
}

// Path: guia_conteudo
class Translations$guia_conteudo$pt {
	Translations$guia_conteudo$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: '⚖️ TERMOS DE RESPONSABILIDADE E PRIVACIDADE'
	String get termos_titulo => '⚖️ TERMOS DE RESPONSABILIDADE E PRIVACIDADE';

	/// pt: 'Ao utilizar o Controle de Injetáveis, o usuário declara estar plenamente ciente de que: 1. O usuário assume TOTAL e exclusiva responsabilidade pelas doses, misturas (Mix), saldos de frasco e protocolos gerados. 2. A CodeVibe Studio NÃO se responsabiliza por erros de preenchimento ou cálculos equivocados gerados por dados incorretos. 3. O "Painel de Exames", a "Evolução Clínica" (alertas, semáforo e gráficos), o "Diário de Pressão Arterial (MRPA)" (classificações SBC 2025 e médias), o "Planejador e Simulador de Ciclos", o módulo "PeptideDB BR" (catálogo e Misturas & Alertas) e o "Assistente Clínico IA" são ferramentas exclusivamente informativas, educacionais e matemáticas de apoio à análise. NÃO têm valor de diagnóstico, prescrição ou aconselhamento médico. Exames de imagem com radiação ou contraste iodado (como Angiotomografia) dependem exclusivamente de pedido médico e avaliação prévia de função renal e alergias. 4. Privacidade (LGPD) e Uso de IA: Seus dados sensíveis de saúde (incluindo planejamentos de ciclo, exames, medidas e aferições de pressão) são armazenados de forma privada vinculados à sua conta, com isolamento individual de acesso (RLS) no Supabase, e não são vendidos ou compartilhados com terceiros. Ao utilizar o Assistente Clínico IA, apenas o texto da consulta é enviado de forma criptografada a servidores externos (Vercel e API Google Gemini) exclusivamente para geração da resposta. Embora o aplicativo mascare automaticamente CPFs, telefones e e-mails, é vedada a inserção de dados identificáveis de pacientes nas consultas. Você pode editar ou excluir seus registros e planejamentos a qualquer momento no aplicativo. 5. Plano PRO e Assinaturas (Freemium): No Planejador e Simulador de Ciclos, o perfil, as sugestões, a simulação, a curva de exposição e o risco básico são gratuitos; recursos avançados — como estimativa de testosterona sérica, Mapa Corporal de Risco, Central Clínica (5 abas) e salvar/carregar planejamentos na nuvem — exigem assinatura PRO ou compra vitalícia. Cobranças, renovações automáticas, cancelamentos e reembolsos no Android são gerenciados exclusivamente pela Google Play Store conforme suas políticas. 6. O usuário isenta os criadores de qualquer complicação clínica decorrente do uso desta ferramenta organizacional. 7. Planejador e Simulador de Ciclos: As simulações farmacocinéticas (incluindo GLP-1/incretinas como Tirzepatida, Semaglutida e Retatrutida — composto investigacional em estudo clínico —, além de HGH e hCG), curvas de liberação pico-vale, escala pré-clínica Vida/Hershberger, estimativas de testosterona sérica (LC-MS/MS vs. ECLIA), índices heurísticos, Mapa Corporal de Risco e Central Clínica (fichas, exames, aplicações, TPC e riscos) têm caráter estritamente educativo e informativo, não substituindo avaliação médica nem exames laboratoriais.'
	String get termos_texto => 'Ao utilizar o Controle de Injetáveis, o usuário declara estar plenamente ciente de que:\n\n1. O usuário assume TOTAL e exclusiva responsabilidade pelas doses, misturas (Mix), saldos de frasco e protocolos gerados.\n2. A CodeVibe Studio NÃO se responsabiliza por erros de preenchimento ou cálculos equivocados gerados por dados incorretos.\n3. O "Painel de Exames", a "Evolução Clínica" (alertas, semáforo e gráficos), o "Diário de Pressão Arterial (MRPA)" (classificações SBC 2025 e médias), o "Planejador e Simulador de Ciclos", o módulo "PeptideDB BR" (catálogo e Misturas & Alertas) e o "Assistente Clínico IA" são ferramentas exclusivamente informativas, educacionais e matemáticas de apoio à análise. NÃO têm valor de diagnóstico, prescrição ou aconselhamento médico. Exames de imagem com radiação ou contraste iodado (como Angiotomografia) dependem exclusivamente de pedido médico e avaliação prévia de função renal e alergias.\n4. Privacidade (LGPD) e Uso de IA: Seus dados sensíveis de saúde (incluindo planejamentos de ciclo, exames, medidas e aferições de pressão) são armazenados de forma privada vinculados à sua conta, com isolamento individual de acesso (RLS) no Supabase, e não são vendidos ou compartilhados com terceiros. Ao utilizar o Assistente Clínico IA, apenas o texto da consulta é enviado de forma criptografada a servidores externos (Vercel e API Google Gemini) exclusivamente para geração da resposta. Embora o aplicativo mascare automaticamente CPFs, telefones e e-mails, é vedada a inserção de dados identificáveis de pacientes nas consultas. Você pode editar ou excluir seus registros e planejamentos a qualquer momento no aplicativo.\n5. Plano PRO e Assinaturas (Freemium): No Planejador e Simulador de Ciclos, o perfil, as sugestões, a simulação, a curva de exposição e o risco básico são gratuitos; recursos avançados — como estimativa de testosterona sérica, Mapa Corporal de Risco, Central Clínica (5 abas) e salvar/carregar planejamentos na nuvem — exigem assinatura PRO ou compra vitalícia. Cobranças, renovações automáticas, cancelamentos e reembolsos no Android são gerenciados exclusivamente pela Google Play Store conforme suas políticas.\n6. O usuário isenta os criadores de qualquer complicação clínica decorrente do uso desta ferramenta organizacional.\n7. Planejador e Simulador de Ciclos: As simulações farmacocinéticas (incluindo GLP-1/incretinas como Tirzepatida, Semaglutida e Retatrutida — composto investigacional em estudo clínico —, além de HGH e hCG), curvas de liberação pico-vale, escala pré-clínica Vida/Hershberger, estimativas de testosterona sérica (LC-MS/MS vs. ECLIA), índices heurísticos, Mapa Corporal de Risco e Central Clínica (fichas, exames, aplicações, TPC e riscos) têm caráter estritamente educativo e informativo, não substituindo avaliação médica nem exames laboratoriais.';

	/// pt: '🚨 AVISO MÉDICO IMPORTANTE'
	String get aviso_titulo => '🚨 AVISO MÉDICO IMPORTANTE';

	/// pt: 'Este aplicativo é exclusivamente uma ferramenta de apoio logístico e matemático. ELE NÃO SUBSTITUI A ORIENTAÇÃO MÉDICA. • O aplicativo não receita, não prescreve e não recomenda tratamentos. • Diante de qualquer marcador alterado na Evolução Clínica ou média elevada no Diário de Pressão Arterial (MRPA), leve o relatório ao seu médico para avaliação. • Em caso de pressão muito elevada (ex.: ≥ 180×110 mmHg), dor no peito, falta de ar, dor extrema, febre, vermelhidão intensa ou qualquer mal-estar, PROCURE UMA EMERGÊNCIA HOSPITALAR IMEDIATAMENTE. • Nunca inicie, titule ou altere dosagens sem o conhecimento e autorização do seu profissional de saúde.'
	String get aviso_texto => 'Este aplicativo é exclusivamente uma ferramenta de apoio logístico e matemático. ELE NÃO SUBSTITUI A ORIENTAÇÃO MÉDICA.\n\n• O aplicativo não receita, não prescreve e não recomenda tratamentos.\n• Diante de qualquer marcador alterado na Evolução Clínica ou média elevada no Diário de Pressão Arterial (MRPA), leve o relatório ao seu médico para avaliação.\n• Em caso de pressão muito elevada (ex.: ≥ 180×110 mmHg), dor no peito, falta de ar, dor extrema, febre, vermelhidão intensa ou qualquer mal-estar, PROCURE UMA EMERGÊNCIA HOSPITALAR IMEDIATAMENTE.\n• Nunca inicie, titule ou altere dosagens sem o conhecimento e autorização do seu profissional de saúde.';

	/// pt: '🧼 HIGIENE E ASSEPSIA'
	String get higiene_titulo => '🧼 HIGIENE E ASSEPSIA';

	/// pt: 'A falta de higiene pode causar infecções graves e abcessos. Siga rigorosamente: • Lave as mãos com água e sabão antes de tocar nos materiais. • Limpe a borracha do bujão com algodão e Álcool 70%. • Faça a assepsia da pele com Álcool 70% e deixe secar naturalmente antes de perfurar. • Utilize APENAS seringas e agulhas estéreis, de uso único (descartáveis). • Descarte o material perfurocortante em recipiente rígido adequado (Descarpack).'
	String get higiene_texto => 'A falta de higiene pode causar infecções graves e abcessos. Siga rigorosamente:\n\n• Lave as mãos com água e sabão antes de tocar nos materiais.\n• Limpe a borracha do bujão com algodão e Álcool 70%.\n• Faça a assepsia da pele com Álcool 70% e deixe secar naturalmente antes de perfurar.\n• Utilize APENAS seringas e agulhas estéreis, de uso único (descartáveis).\n• Descarte o material perfurocortante em recipiente rígido adequado (Descarpack).';

	/// pt: '📱 COMO USAR O APLICATIVO'
	String get como_usar_titulo => '📱 COMO USAR O APLICATIVO';

	/// pt: '• Início (Resumo Clínico): Prioridade dinâmica que destaca sua Próxima e Última Aplicação no topo, subindo alertas de exame apenas quando exigirem ação. • Banco de Medicamentos e Cronograma Inteligente: Cadastre seus frascos, locais de rodízio e gere ciclos por Frasco inteiro, Semanas, Meses ou Injeções. Ao gerar um novo ciclo, o app desconta automaticamente o volume já aplicado, permitindo continuar no frasco atual (ideal para titulação de dose) ou iniciar um frasco novo. • Evolução Clínica e Pressão Arterial (MRPA): Registre exames de sangue, bioimpedância/medidas e aferições diárias de pressão arterial (Sistólica, Diastólica, Pulso e medicações orais). Acompanhe alertas (Diretriz SBC 2025), médias semanais, gráficos evolutivos e envie relatórios limpos por e-mail ou cópia para o seu médico. • Calculadoras: Use o Assistente de Reconstituição e a Seringa Virtual para apoiar cálculos de volume e diluição. • Mix Seguro: Agrupe compostos compatíveis na mesma seringa com soma automática de volumes. • PeptideDB BR, Misturas & Assistente IA: Consulte fichas técnicas de peptídeos e hormônios (evidência, farmacocinética, protocolos e reconstituição com atalho direto para a calculadora), verifique alertas de interação entre compostos e tire dúvidas técnicas com o Assistente Clínico IA (sem inserir dados de pacientes). • Planejador e Simulador de Ciclos: Unificado na aba Tratamento, permite configurar perfil (IM/SC, sexo e peso), aplicar sugestões por objetivo e simular curvas pico-vale (incluindo GLP-1/incretinas, HGH e hCG). No plano gratuito você acessa a simulação, o gráfico de exposição e a análise de risco básica; no plano PRO desbloqueia estimativa de testosterona sérica (LC-MS/MS vs. ECLIA), Mapa Corporal de Risco, Central Clínica (5 abas) e salvar/carregar planejamentos na nuvem.'
	String get como_usar_texto => '• Início (Resumo Clínico): Prioridade dinâmica que destaca sua Próxima e Última Aplicação no topo, subindo alertas de exame apenas quando exigirem ação.\n\n• Banco de Medicamentos e Cronograma Inteligente: Cadastre seus frascos, locais de rodízio e gere ciclos por Frasco inteiro, Semanas, Meses ou Injeções. Ao gerar um novo ciclo, o app desconta automaticamente o volume já aplicado, permitindo continuar no frasco atual (ideal para titulação de dose) ou iniciar um frasco novo.\n\n• Evolução Clínica e Pressão Arterial (MRPA): Registre exames de sangue, bioimpedância/medidas e aferições diárias de pressão arterial (Sistólica, Diastólica, Pulso e medicações orais). Acompanhe alertas (Diretriz SBC 2025), médias semanais, gráficos evolutivos e envie relatórios limpos por e-mail ou cópia para o seu médico.\n\n• Calculadoras: Use o Assistente de Reconstituição e a Seringa Virtual para apoiar cálculos de volume e diluição.\n\n• Mix Seguro: Agrupe compostos compatíveis na mesma seringa com soma automática de volumes.\n\n• PeptideDB BR, Misturas & Assistente IA: Consulte fichas técnicas de peptídeos e hormônios (evidência, farmacocinética, protocolos e reconstituição com atalho direto para a calculadora), verifique alertas de interação entre compostos e tire dúvidas técnicas com o Assistente Clínico IA (sem inserir dados de pacientes).\n\n• Planejador e Simulador de Ciclos: Unificado na aba Tratamento, permite configurar perfil (IM/SC, sexo e peso), aplicar sugestões por objetivo e simular curvas pico-vale (incluindo GLP-1/incretinas, HGH e hCG). No plano gratuito você acessa a simulação, o gráfico de exposição e a análise de risco básica; no plano PRO desbloqueia estimativa de testosterona sérica (LC-MS/MS vs. ECLIA), Mapa Corporal de Risco, Central Clínica (5 abas) e salvar/carregar planejamentos na nuvem.';

	/// pt: '🧬 CÉREBRO ANALÍTICO E EXAMES'
	String get cerebro_titulo => '🧬 CÉREBRO ANALÍTICO E EXAMES';

	/// pt: 'O aplicativo possui um Motor Preditivo de segurança (Motor 2.0): • Perfil Biométrico: Cruza sexo biológico, idade, peso e protocolo ativo para sugerir exames relevantes para discussão médica (evitando pedidos redundantes), com envio direto por e-mail ou cópia. • Periodicidade Inteligente (Baseline, 90, 180 e 365 dias): Divide os exames por validade real — incluindo Lp(a) 1x na vida, Cistatina C opcional para atletas com alta massa muscular e rastreio cardiológico/imagem (como Angiotomografia a cada 3–5 anos sob critério médico). Ao confirmar a coleta, o histórico oculta automaticamente o que ainda está vigente. • Protocolos de Preparo: Libera o Checklist Pré-Exame de sangue (Jejum, Pausa nos Treinos/CPK, Repouso Pélvico), janelas do Ciclo Menstrual para o perfil feminino e preparo específico para Angiotomografia (Creatinina recente, jejum de 4h e 24h sem cafeína). • Interferências Medicamentosas em Exames: Ao cadastrar suas Medicações Orais / Adjuvantes Contínuos na aba Tratamento (como Finasterida, Dutasterida, Biotina, Creatina ou Metformina), o app cruza esses dados com seus injetáveis para alertar sobre possíveis falsos positivos ou falsos negativos em exames laboratoriais (ex.: redução do PSA por inibidores da 5-alfa-redutase ou interferência de imunoensaios). Esses avisos são educativos e não substituem a avaliação médica — informe sempre todas as substâncias em uso ao seu médico e ao laboratório.'
	String get cerebro_texto => 'O aplicativo possui um Motor Preditivo de segurança (Motor 2.0):\n\n• Perfil Biométrico: Cruza sexo biológico, idade, peso e protocolo ativo para sugerir exames relevantes para discussão médica (evitando pedidos redundantes), com envio direto por e-mail ou cópia.\n\n• Periodicidade Inteligente (Baseline, 90, 180 e 365 dias): Divide os exames por validade real — incluindo Lp(a) 1x na vida, Cistatina C opcional para atletas com alta massa muscular e rastreio cardiológico/imagem (como Angiotomografia a cada 3–5 anos sob critério médico). Ao confirmar a coleta, o histórico oculta automaticamente o que ainda está vigente.\n\n• Protocolos de Preparo: Libera o Checklist Pré-Exame de sangue (Jejum, Pausa nos Treinos/CPK, Repouso Pélvico), janelas do Ciclo Menstrual para o perfil feminino e preparo específico para Angiotomografia (Creatinina recente, jejum de 4h e 24h sem cafeína). \n\n• Interferências Medicamentosas em Exames: Ao cadastrar suas Medicações Orais / Adjuvantes Contínuos na aba Tratamento (como Finasterida, Dutasterida, Biotina, Creatina ou Metformina), o app cruza esses dados com seus injetáveis para alertar sobre possíveis falsos positivos ou falsos negativos em exames laboratoriais (ex.: redução do PSA por inibidores da 5-alfa-redutase ou interferência de imunoensaios). Esses avisos são educativos e não substituem a avaliação médica — informe sempre todas as substâncias em uso ao seu médico e ao laboratório.';

	/// pt: '🔔 MOTOR DE NOTIFICAÇÕES NATIVAS'
	String get notificacoes_titulo => '🔔 MOTOR DE NOTIFICAÇÕES NATIVAS';

	/// pt: 'Para garantir o máximo desempenho e poupar a bateria, o nosso motor adota arquitetura silenciosa: • Fila Anti-Spam: Aparelhos recentes limitam alarmes por aplicativo. Por isso, o app agenda automaticamente as próximas 60 aplicações e renova a fila conforme você marca as doses concluídas. • Dica para Android: Para evitar atrasos ou bloqueios do sistema, mantenha em Configurações → Aplicativos → Controle de Injetáveis a Bateria como "Irrestrito" e "Alarmes e lembretes" permitidos.'
	String get notificacoes_texto => 'Para garantir o máximo desempenho e poupar a bateria, o nosso motor adota arquitetura silenciosa:\n\n• Fila Anti-Spam: Aparelhos recentes limitam alarmes por aplicativo. Por isso, o app agenda automaticamente as próximas 60 aplicações e renova a fila conforme você marca as doses concluídas.\n\n• Dica para Android: Para evitar atrasos ou bloqueios do sistema, mantenha em Configurações → Aplicativos → Controle de Injetáveis a Bateria como "Irrestrito" e "Alarmes e lembretes" permitidos.';

	/// pt: '💉 GUIA DE SERINGAS E AGULHAS'
	String get seringas_titulo => '💉 GUIA DE SERINGAS E AGULHAS';

	/// pt: 'Entenda o material adequado para cada aplicação:'
	String get seringas_subtitulo => 'Entenda o material adequado para cada aplicação:';

	/// pt: 'Visualizar Agulhas e Seringas'
	String get seringas_btn => 'Visualizar Agulhas e Seringas';

	/// pt: '💉 AGULHAS RECOMENDADAS:'
	String get seringas_texto1 => '💉 AGULHAS RECOMENDADAS:';

	/// pt: '• Subcutânea (SC - Gordura): Agulhas curtas e finas, ex: 13x0.45mm ou 13x0.3mm (marrom/cinza). Aplicada em ângulo de 90° ou 45° dependendo do tecido adiposo. • Intramuscular (IM - Músculo): Agulhas longas para alcançar o músculo, ex: 25x0.7mm ou 30x0.7mm (preta/azul) e para volumes maiores 25x0.8mm (verde). Aplicar em ângulo de 90°.'
	String get seringas_texto2 => '• Subcutânea (SC - Gordura): Agulhas curtas e finas, ex: 13x0.45mm ou 13x0.3mm (marrom/cinza). Aplicada em ângulo de 90° ou 45° dependendo do tecido adiposo.\n• Intramuscular (IM - Músculo): Agulhas longas para alcançar o músculo, ex: 25x0.7mm ou 30x0.7mm (preta/azul) e para volumes maiores 25x0.8mm (verde). Aplicar em ângulo de 90°.';

	/// pt: '🧪 SERINGAS E ESCALAS:'
	String get seringas_texto3 => '🧪 SERINGAS E ESCALAS:';

	/// pt: '• Seringas de Insulina (100 UI = 1 mL): Escala detalhada. 10 UI equivalem a 0.1 mL. Ideal para microdoses subcutâneas de alta precisão. • Seringas de 3 mL ou 5 mL: Usadas para aplicações intramusculares que requerem maior volume de diluente ou óleo.'
	String get seringas_texto4 => '• Seringas de Insulina (100 UI = 1 mL): Escala detalhada. 10 UI equivalem a 0.1 mL. Ideal para microdoses subcutâneas de alta precisão.\n• Seringas de 3 mL ou 5 mL: Usadas para aplicações intramusculares que requerem maior volume de diluente ou óleo.';

	/// pt: '🗺️ MAPA DE PONTOS DE APLICAÇÃO'
	String get mapas_titulo => '🗺️ MAPA DE PONTOS DE APLICAÇÃO';

	/// pt: 'ATUALIZAÇÃO CLÍNICA (IM)'
	String get mapas_alerta_titulo => 'ATUALIZAÇÃO CLÍNICA (IM)';

	/// pt: '✅ O Ventro Glúteo é hoje considerado o padrão-ouro e o local mais seguro para injeções intramusculares, por estar totalmente livre de grandes vasos e nervos. ❌ O antigo "Dorso Glúteo" (quadrante superior externo) está a ser abandonado na prática clínica atual. Ele oferece alto risco de lesão do nervo ciático e apresenta mais riscos do que benefícios.'
	String get mapas_alerta_texto => '✅ O Ventro Glúteo é hoje considerado o padrão-ouro e o local mais seguro para injeções intramusculares, por estar totalmente livre de grandes vasos e nervos.\n\n❌ O antigo "Dorso Glúteo" (quadrante superior externo) está a ser abandonado na prática clínica atual. Ele oferece alto risco de lesão do nervo ciático e apresenta mais riscos do que benefícios.';

	/// pt: 'Clique na região para visualizar os locais exatos e fazer o rodízio correto:'
	String get mapas_subtitulo => 'Clique na região para visualizar os locais exatos e fazer o rodízio correto:';

	/// pt: 'Pontos da Barriga (8 Pontos)'
	String get mapas_btn1 => 'Pontos da Barriga (8 Pontos)';

	/// pt: 'Pontos dos Flancos (9 Pontos)'
	String get mapas_btn2 => 'Pontos dos Flancos (9 Pontos)';

	/// pt: 'Pontos dos Glúteos (Ventro Glúteo / Dorso)'
	String get mapas_btn3 => 'Pontos dos Glúteos (Ventro Glúteo / Dorso)';

	/// pt: 'Pontos da Coxa (Vasto Lateral)'
	String get mapas_btn4 => 'Pontos da Coxa (Vasto Lateral)';

	/// pt: 'Pontos do Deltoide (Braço)'
	String get mapas_btn5 => 'Pontos do Deltoide (Braço)';

	/// pt: '📖 DICIONÁRIO MAROMBA E CLÍNICO'
	String get dicionario_titulo => '📖 DICIONÁRIO MAROMBA E CLÍNICO';

	/// pt: 'O dialeto das academias e dos tratamentos, traduzido de forma direta:'
	String get dicionario_subtitulo => 'O dialeto das academias e dos tratamentos, traduzido de forma direta:';

	/// pt: '💪 SOBRE O SHAPE (CORPO)'
	String get dic_cat1 => '💪 SOBRE O SHAPE (CORPO)';

	/// pt: '🏋️ SOBRE O TREINO'
	String get dic_cat2 => '🏋️ SOBRE O TREINO';

	/// pt: '🥦 SOBRE A DIETA'
	String get dic_cat3 => '🥦 SOBRE A DIETA';

	/// pt: '💉 SOBRE OS INJETÁVEIS E "ADITIVOS"'
	String get dic_cat4 => '💉 SOBRE OS INJETÁVEIS E "ADITIVOS"';
}

// Path: biometria
class Translations$biometria$pt {
	Translations$biometria$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Desbloqueie para aceder aos seus dados clínicos'
	String get motivo => 'Desbloqueie para aceder aos seus dados clínicos';

	/// pt: 'Biometria cancelada. Tente novamente ou use a senha do App.'
	String get erro_cancelado => 'Biometria cancelada. Tente novamente ou use a senha do App.';

	/// pt: 'Erro no sensor biométrico.'
	String get erro_sensor => 'Erro no sensor biométrico.';

	/// pt: 'Aplicativo Bloqueado'
	String get titulo => 'Aplicativo Bloqueado';

	/// pt: 'Protegendo o seu histórico clínico...'
	String get subtitulo => 'Protegendo o seu histórico clínico...';

	/// pt: 'USAR BIOMETRIA'
	String get btn_biometria => 'USAR BIOMETRIA';

	/// pt: 'ACESSAR COM SENHA DO APP'
	String get btn_senha => 'ACESSAR COM SENHA DO APP';
}

// Path: visualizador
class Translations$visualizador$pt {
	Translations$visualizador$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Imagem não encontrada.'
	String get erro_imagem => 'Imagem não encontrada.';
}

// Path: geral
class Translations$geral$pt {
	Translations$geral$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Sim'
	String get sim => 'Sim';

	/// pt: 'Não'
	String get nao => 'Não';

	/// pt: 'OK'
	String get ok => 'OK';

	/// pt: 'Cancelar'
	String get cancelar => 'Cancelar';
}

// Path: calculadora
class Translations$calculadora$pt {
	Translations$calculadora$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Calculadora de Injetáveis'
	String get titulo => 'Calculadora de Injetáveis';

	/// pt: 'Limpar Tudo'
	String get limpar => 'Limpar Tudo';

	/// pt: '⚠️ Ferramenta educativa. Confirme doses com um profissional de saúde.'
	String get aviso => '⚠️ Ferramenta educativa. Confirme doses com um profissional de saúde.';

	/// pt: 'Volume Frasco (mL)'
	String get volume => 'Volume Frasco (mL)';

	/// pt: 'Concentração'
	String get concentracao => 'Concentração';

	/// pt: 'Assistente de Reconstituição'
	String get assistente => 'Assistente de Reconstituição';

	/// pt: 'Dose Semanal'
	String get dose_semanal => 'Dose Semanal';

	/// pt: 'Intervalo (dias)'
	String get intervalo => 'Intervalo (dias)';

	/// pt: 'Unidade'
	String get unidade => 'Unidade';

	/// pt: 'Seringa (UI)'
	String get seringa => 'Seringa (UI)';

	/// pt: 'Resultados'
	String get resultados => 'Resultados';

	/// pt: 'Faça as seleções acima para calcular a quantidade de fluido aspirado para a dose desejada.'
	String get selecoes_vazias => 'Faça as seleções acima para calcular a quantidade de fluido aspirado para a dose desejada.';

	/// pt: 'Para a dose de '
	String get res_para_dose => 'Para a dose de ';

	/// pt: ', aspire o conteúdo da seringa até: '
	String get res_aspire => ', aspire o conteúdo da seringa até: ';

	/// pt: ' mL ou '
	String get res_ou => ' mL ou ';

	/// pt: ' unidades.'
	String get res_unidades => ' unidades.';

	/// pt: 'Concentração do frasco reconstituído: '
	String get res_conc => 'Concentração do frasco reconstituído:\n';

	/// pt: 'O frasco contém '
	String get res_contem => 'O frasco contém ';

	/// pt: ' doses'
	String get res_doses => ' doses';

	/// pt: ' de '
	String get res_de => ' de ';

	/// pt: ' cada.'
	String get res_cada => ' cada.';

	/// pt: 'Calculadora de Diluição'
	String get diluicao_titulo => 'Calculadora de Diluição';

	/// pt: 'Deseja calcular a reconstituição ou descobrir a concentração de um frasco? Isto calculará automaticamente a Concentração cruzando a Massa Total da substância com a quantidade de líquido.'
	String get diluicao_desc => 'Deseja calcular a reconstituição ou descobrir a concentração de um frasco?\n\nIsto calculará automaticamente a Concentração cruzando a Massa Total da substância com a quantidade de líquido.';

	/// pt: 'Use apenas para frascos em pó/liofilizados (ex: peptídeos de 10 mg que precisam de diluição). Se o frasco já vem pronto com a concentração por mL (ex: 250 mg/mL), clique em Não e digite direto em Conc. (mg/mL).'
	String get diluicao_aviso_po => 'Use apenas para frascos em pó/liofilizados (ex: peptídeos de 10 mg que precisam de diluição). Se o frasco já vem pronto com a concentração por mL (ex: 250 mg/mL), clique em Não e digite direto em Conc. (mg/mL).';

	/// pt: 'Volume (${vol} mL) excede a capacidade da seringa selecionada (${max} mL).'
	String alerta_volume_seringa({required Object vol, required Object max}) => 'Volume (${vol} mL) excede a capacidade da seringa selecionada (${max} mL).';

	/// pt: 'Cálculo PASSO 1 DE 2:'
	String get passo1 => 'Cálculo\nPASSO 1 DE 2:';

	/// pt: 'Total da Substância (mg)'
	String get passo1_label => 'Total da Substância (mg)';

	/// pt: 'Ex: 5 (para frascos de 5mg)'
	String get passo1_hint => 'Ex: 5 (para frascos de 5mg)';

	/// pt: 'Cálculo PASSO 2 DE 2:'
	String get passo2 => 'Cálculo\nPASSO 2 DE 2:';

	/// pt: 'Volume do Líquido (mL)'
	String get passo2_label => 'Volume do Líquido (mL)';

	/// pt: 'Quantos mL totais tem o frasco?'
	String get passo2_hint => 'Quantos mL totais tem o frasco?';

	/// pt: 'Diluição calculada com sucesso!'
	String get msg_sucesso => 'Diluição calculada com sucesso!';

	/// pt: 'Valores inválidos.'
	String get msg_invalido => 'Valores inválidos.';

	/// pt: 'Simulador de Liberação (Farmacocinética)'
	String get simulador_titulo => 'Simulador de Liberação (Farmacocinética)';

	/// pt: 'Teste: 2 injeções de 250mg de Enantato (Dia 0 e Dia 7)'
	String get simulador_desc => 'Teste: 2 injeções de 250mg de Enantato (Dia 0 e Dia 7)';

	/// pt: 'Substância (Pesquisar...)'
	String get substancia_pesquisar => 'Substância (Pesquisar...)';

	/// pt: 'Simulação: ${dose} de ${substancia} a cada ${dias} dia(s) (35 dias)'
	String simulador_resumo({required Object dose, required Object substancia, required Object dias}) => 'Simulação: ${dose} de ${substancia} a cada ${dias} dia(s) (35 dias)';

	/// pt: 'Preencha os campos acima para visualizar a curva de liberação.'
	String get simulador_vazio_desc => 'Preencha os campos acima para visualizar a curva de liberação.';

	/// pt: 'Preencha os campos acima para gerar a curva de liberação.'
	String get simulador_vazio_box => 'Preencha os campos acima para gerar a curva de liberação.';
}

// Path: simulador
class Translations$simulador$pt {
	Translations$simulador$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Simulador de Ciclos'
	String get titulo => 'Simulador de Ciclos';

	/// pt: 'Elabore o seu protocolo'
	String get subtitulo => 'Elabore o seu protocolo';

	/// pt: 'Nome do Ciclo (opcional)'
	String get nome_ciclo => 'Nome do Ciclo (opcional)';

	/// pt: 'Duração'
	String get duracao => 'Duração';

	/// pt: '${s} semanas'
	String semanas({required Object s}) => '${s} semanas';

	/// pt: 'Composto(s)'
	String get composto_title => 'Composto(s)';

	/// pt: 'Composto #${n}'
	String composto_n({required Object n}) => 'Composto #${n}';

	/// pt: 'Remover Composto'
	String get remover => 'Remover Composto';

	/// pt: 'Dose (mg)'
	String get dose => 'Dose (mg)';

	/// pt: 'Categoria'
	String get categoria => 'Categoria';

	/// pt: 'Selecione o composto'
	String get selecione => 'Selecione o composto';

	/// pt: 'Esquema de dosagem (Agendar)'
	String get esquema => 'Esquema de dosagem (Agendar)';

	/// pt: 'Diariamente'
	String get freq_1 => 'Diariamente';

	/// pt: 'Um dia sim, um dia não'
	String get freq_2 => 'Um dia sim, um dia não';

	/// pt: 'A cada 3 dias'
	String get freq_3 => 'A cada 3 dias';

	/// pt: 'A cada 4 dias'
	String get freq_4 => 'A cada 4 dias';

	/// pt: 'A cada 5 dias'
	String get freq_5 => 'A cada 5 dias';

	/// pt: 'A cada 7 dias (1x/sem)'
	String get freq_7 => 'A cada 7 dias (1x/sem)';

	/// pt: 'A cada 14 dias'
	String get freq_14 => 'A cada 14 dias';

	/// pt: 'De (Semana)'
	String get de_sem => 'De (Semana)';

	/// pt: 'Até (Semana)'
	String get ate_sem => 'Até (Semana)';

	/// pt: 'Semana ${s}'
	String semana_n({required Object s}) => 'Semana ${s}';

	/// pt: 'Simular'
	String get btn_trama => 'Simular';

	/// pt: 'Adicionar Composto'
	String get btn_adicionar => 'Adicionar Composto';

	/// pt: 'Reiniciar'
	String get btn_reiniciar => 'Reiniciar';

	/// pt: 'Liberação Diária de Fármaco Ativo (mg)'
	String get grafico_titulo => 'Liberação Diária de Fármaco Ativo (mg)';

	/// pt: 'Nota: A linha representa a miligramagem efetiva libertada no sangue a cada dia, aplicando o princípio da superposição (acúmulo) e o peso do éster.'
	String get grafico_nota => 'Nota: A linha representa a miligramagem efetiva libertada no sangue a cada dia, aplicando o princípio da superposição (acúmulo) e o peso do éster.';
}

// Path: dashboard_alertas
class Translations$dashboard_alertas$pt {
	Translations$dashboard_alertas$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Atenção! Coleta em ${dias} dia(s)'
	String atencao_coleta({required Object dias}) => 'Atenção! Coleta em ${dias} dia(s)';

	/// pt: 'O seu período de proteção biométrica começou. Abra o checklist clínico para não invalidar os resultados.'
	String get texto_protecao => 'O seu período de proteção biométrica começou. Abra o checklist clínico para não invalidar os resultados.';

	/// pt: 'ABRIR CHECKLIST CLÍNICO'
	String get btn_abrir_checklist => 'ABRIR CHECKLIST CLÍNICO';

	/// pt: 'Coleta Agendada'
	String get coleta_agendada => 'Coleta Agendada';

	/// pt: 'Você possui exames agendados para daqui a ${dias} dias (${data}).'
	String texto_exames({required Object dias, required Object data}) => 'Você possui exames agendados para daqui a ${dias} dias (${data}).';

	/// pt: 'VER PAINEL E REAGENDAR'
	String get btn_ver_painel => 'VER PAINEL E REAGENDAR';

	/// pt: 'Mix: '
	String get label_mix => 'Mix: ';

	/// pt: 'Data: '
	String get label_data => 'Data: ';

	/// pt: 'Local: '
	String get label_local => 'Local: ';

	/// pt: 'Dose: '
	String get label_dose => 'Dose: ';
}

// Path: regioes
class Translations$regioes$pt {
	Translations$regioes$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Selecione os Locais'
	String get selecione => 'Selecione os Locais';

	/// pt: 'Nenhum'
	String get nenhum => 'Nenhum';

	/// pt: '${qtd} selecionado(s)'
	String selecionados({required Object qtd}) => '${qtd} selecionado(s)';

	/// pt: 'CONFIRMAR'
	String get confirmar => 'CONFIRMAR';

	/// pt: 'Cancelar'
	String get cancelar => 'Cancelar';

	/// pt: 'Ventro Glúteo (IM)'
	String get ventro_gluteo => 'Ventro Glúteo (IM)';

	/// pt: 'Vasto Lateral (IM)'
	String get vasto_lateral => 'Vasto Lateral (IM)';

	/// pt: 'Deltoide (IM)'
	String get deltoide => 'Deltoide (IM)';

	/// pt: 'Glúteo Superior (IM)'
	String get gluteo_superior => 'Glúteo Superior (IM)';

	/// pt: 'Barriga (SC)'
	String get barriga => 'Barriga (SC)';

	/// pt: 'Flanco (SC)'
	String get flanco => 'Flanco (SC)';

	/// pt: 'Perna Anterior (SC)'
	String get perna_anterior => 'Perna Anterior (SC)';

	/// pt: 'Braço Tríceps (SC)'
	String get braco_triceps => 'Braço Tríceps (SC)';
}

// Path: formulario_extras
class Translations$formulario_extras$pt {
	Translations$formulario_extras$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Preenchimento Seguro'
	String get dialogo_rotulo_titulo => 'Preenchimento Seguro';

	/// pt: 'Deseja usar a Calculadora automática de Rótulo? Isso evita erros na conversão de medicamentos como a Tirzepatida ou Semaglutida.'
	String get dialogo_rotulo_desc => 'Deseja usar a Calculadora automática de Rótulo?\n\nIsso evita erros na conversão de medicamentos como a Tirzepatida ou Semaglutida.';

	/// pt: '30 UI (0.3 mL)'
	String get seringa_30 => '30 UI (0.3 mL)';

	/// pt: '50 UI (0.5 mL)'
	String get seringa_50 => '50 UI (0.5 mL)';

	/// pt: '100 UI (1 mL)'
	String get seringa_100 => '100 UI (1 mL)';

	/// pt: 'Seringa 3 mL'
	String get seringa_3ml => 'Seringa 3 mL';

	/// pt: 'Seringa 5 mL'
	String get seringa_5ml => 'Seringa 5 mL';

	/// pt: 'Assistente'
	String get assistente => 'Assistente';
}

// Path: exames
class Translations$exames$pt {
	Translations$exames$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Protocolo Pré-Exame'
	String get checklist_titulo => 'Protocolo Pré-Exame';

	/// pt: 'Confirme as regras abaixo para evitar falsos positivos nos seus resultados hormonais.'
	String get checklist_subtitulo => 'Confirme as regras abaixo para evitar falsos positivos nos seus resultados hormonais.';

	/// pt: '1. Jejum Estrito (8 a 12h)'
	String get item1_tit => '1. Jejum Estrito (8 a 12h)';

	/// pt: 'Obrigatório para Insulina Basal e Glicemia. Máximo 14h. Beba bastante água, está liberada!'
	String get item1_desc => 'Obrigatório para Insulina Basal e Glicemia. Máximo 14h. Beba bastante água, está liberada!';

	/// pt: '2. Pausa nos Treinos (48h)'
	String get item2_tit => '2. Pausa nos Treinos (48h)';

	/// pt: 'Suspenda a musculação. Microlesões elevam falsamente a CPK (dano muscular), Creatinina e TGO (AST).'
	String get item2_desc => 'Suspenda a musculação. Microlesões elevam falsamente a CPK (dano muscular), Creatinina e TGO (AST).';

	/// pt: '3. Repouso Pélvico (72h)'
	String get item3_tit => '3. Repouso Pélvico (72h)';

	/// pt: 'Sem ejaculação (evita picos falsos de Prolactina e PSA). Não ande de moto, bicicleta ou cavalo.'
	String get item3_desc => 'Sem ejaculação (evita picos falsos de Prolactina e PSA). Não ande de moto, bicicleta ou cavalo.';

	/// pt: '3. Janela do Ciclo Menstrual'
	String get item3_tit_fem => '3. Janela do Ciclo Menstrual';

	/// pt: 'LH, FSH e Estradiol: entre o 2º e o 5º dia do ciclo (fase folicular). Progesterona: cerca de 7 dias antes da menstruação esperada (fase lútea).'
	String get item3_desc_fem => 'LH, FSH e Estradiol: entre o 2º e o 5º dia do ciclo (fase folicular). Progesterona: cerca de 7 dias antes da menstruação esperada (fase lútea).';

	/// pt: '4. Proteção Hepática (72h)'
	String get item4_tit => '4. Proteção Hepática (72h)';

	/// pt: 'Zero álcool para não gerar picos agudos de Gama-GT, Triglicerídeos e inflamação sistêmica (PCR).'
	String get item4_desc => 'Zero álcool para não gerar picos agudos de Gama-GT, Triglicerídeos e inflamação sistêmica (PCR).';

	/// pt: '5. Horário da Coleta'
	String get item5_tit => '5. Horário da Coleta';

	/// pt: 'Coleta estrita entre 07h e 09h da manhã para pegar Testosterona, TSH e Prolactina no pico basal.'
	String get item5_desc => 'Coleta estrita entre 07h e 09h da manhã para pegar Testosterona, TSH e Prolactina no pico basal.';

	/// pt: '6. Fidelidade ao Ciclo'
	String get item6_tit => '6. Fidelidade ao Ciclo';

	/// pt: 'Não pause ou atrase as injeções no app. O exame deve refletir a cinética hormonal real do corpo.'
	String get item6_desc => 'Não pause ou atrase as injeções no app. O exame deve refletir a cinética hormonal real do corpo.';

	/// pt: 'CONFIRMAR CHECKLIST'
	String get btn_confirmar => 'CONFIRMAR CHECKLIST';

	/// pt: 'Sugestão de Laboratório'
	String get painel_titulo => 'Sugestão de Laboratório';

	/// pt: 'Lista personalizada cruzando sexo biológico, idade, peso e protocolo ativo.'
	String get painel_subtitulo => 'Lista personalizada cruzando sexo biológico, idade, peso e protocolo ativo.';

	/// pt: 'AGENDAR DATA DA COLETA'
	String get btn_agendar => 'AGENDAR DATA DA COLETA';

	/// pt: 'JÁ FIZ A COLETA NO LABORATÓRIO'
	String get btn_ja_fiz => 'JÁ FIZ A COLETA NO LABORATÓRIO';

	/// pt: 'COPIAR LISTA PARA O MÉDICO'
	String get btn_copiar_medico => 'COPIAR LISTA PARA O MÉDICO';

	/// pt: 'ENVIAR PARA MEU E-MAIL'
	String get btn_enviar_email => 'ENVIAR PARA MEU E-MAIL';

	/// pt: 'Selecione pelo menos um bloco de exames.'
	String get msg_selecione_bloco => 'Selecione pelo menos um bloco de exames.';

	/// pt: 'Sugestão de Exames - Controle de Injetáveis'
	String get email_assunto => 'Sugestão de Exames - Controle de Injetáveis';

	/// pt: 'Lista copiada! Cole no WhatsApp ou leve na consulta.'
	String get msg_copiado => 'Lista copiada! Cole no WhatsApp ou leve na consulta.';

	/// pt: 'Aviso: Sugestão informativa para discussão médica. Não substitui prescrição profissional; intervalos podem ser ajustados pelo seu médico.'
	String get aviso_clinico => 'Aviso: Sugestão informativa para discussão médica. Não substitui prescrição profissional; intervalos podem ser ajustados pelo seu médico.';

	/// pt: 'Laboratoriais'
	String get sec_laboratoriais => 'Laboratoriais';

	/// pt: 'Específicos do Protocolo'
	String get sec_protocolo => 'Específicos do Protocolo';

	/// pt: 'Perfil Ponderal e Metabólico'
	String get sec_ponderal => 'Perfil Ponderal e Metabólico';

	/// pt: 'Cardiológicos'
	String get sec_cardiologicos => 'Cardiológicos';

	/// pt: 'Imagem e Rastreamento'
	String get sec_imagem => 'Imagem e Rastreamento';

	/// pt: '1º Exame'
	String get primeiro_exame => '1º Exame';

	/// pt: 'Periodicidade'
	String get periodicidade => 'Periodicidade';

	late final Translations$exames$nomes$pt nomes = Translations$exames$nomes$pt.internal(_root);
}

// Path: complementos
class Translations$complementos$pt {
	Translations$complementos$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Intervalo: A cada ${dias} dias'
	String intervalo_cada({required Object dias}) => 'Intervalo: A cada ${dias} dias';

	/// pt: 'Masculino'
	String get masculino => 'Masculino';

	/// pt: 'Feminino'
	String get feminino => 'Feminino';

	/// pt: 'Selecione'
	String get selecione_erro => 'Selecione';

	/// pt: 'Seringa: ${seringa} UI | Intervalo: ${dias} dias'
	String seringa_intervalo({required Object seringa, required Object dias}) => 'Seringa: ${seringa} UI | Intervalo: ${dias} dias';
}

// Path: navegacao
class Translations$navegacao$pt {
	Translations$navegacao$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Início'
	String get inicio => 'Início';

	/// pt: 'Tratamento'
	String get tratamento => 'Tratamento';

	/// pt: 'Ferramentas'
	String get ferramentas => 'Ferramentas';

	/// pt: 'Perfil'
	String get perfil => 'Perfil';
}

// Path: evolucao
class Translations$evolucao$pt {
	Translations$evolucao$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Evolução Clínica'
	String get titulo => 'Evolução Clínica';

	/// pt: 'Histórico de exames, alertas, bioimpedância e gráficos.'
	String get card_subtitulo => 'Histórico de exames, alertas, bioimpedância e gráficos.';

	/// pt: 'Alertas'
	String get aba_alertas => 'Alertas';

	/// pt: 'Tabela'
	String get aba_tabela => 'Tabela';

	/// pt: 'Gráficos'
	String get aba_graficos => 'Gráficos';

	/// pt: 'Registrar'
	String get btn_registrar => 'Registrar';

	/// pt: 'SALVAR REGISTRO'
	String get btn_salvar => 'SALVAR REGISTRO';

	/// pt: 'Novo Registro Clínico'
	String get modal_novo => 'Novo Registro Clínico';

	/// pt: 'Editar Registro Clínico'
	String get modal_editar => 'Editar Registro Clínico';

	/// pt: 'Exame de Sangue'
	String get tipo_sangue => 'Exame de Sangue';

	/// pt: 'Bioimpedância / Medidas'
	String get tipo_corpo => 'Bioimpedância / Medidas';

	/// pt: 'Data do Registro'
	String get data_registro => 'Data do Registro';

	/// pt: 'Preencha apenas os marcadores presentes no seu laudo:'
	String get instrucao_laudo => 'Preencha apenas os marcadores presentes no seu laudo:';

	/// pt: 'Observações (opcional)'
	String get obs_opcional => 'Observações (opcional)';

	/// pt: 'Nenhum resultado registrado ainda'
	String get sem_resultados => 'Nenhum resultado registrado ainda';

	/// pt: 'Toque no botão abaixo para registrar seu primeiro exame de sangue ou bioimpedância e acompanhar sua evolução.'
	String get sem_resultados_desc => 'Toque no botão abaixo para registrar seu primeiro exame de sangue ou bioimpedância e acompanhar sua evolução.';

	/// pt: 'Último Exame: Tudo na Faixa'
	String get tudo_na_faixa => 'Último Exame: Tudo na Faixa';

	/// pt: 'Última Bioimpedância'
	String get ultima_bio => 'Última Bioimpedância';

	/// pt: 'Histórico de Registros'
	String get historico_titulo => 'Histórico de Registros';

	/// pt: 'Sem registros nesta categoria.'
	String get sem_categoria => 'Sem registros nesta categoria.';

	/// pt: 'Escolha o Marcador para Visualizar'
	String get escolha_marcador => 'Escolha o Marcador para Visualizar';

	/// pt: 'Nenhum dado registrado para este marcador.'
	String get sem_dados_marcador => 'Nenhum dado registrado para este marcador.';

	/// pt: 'Enviar relatório para meu e-mail'
	String get tooltip_email => 'Enviar relatório para meu e-mail';

	/// pt: 'Copiar relatório para o médico'
	String get tooltip_copiar => 'Copiar relatório para o médico';

	/// pt: 'Relatório copiado! Cole no WhatsApp ou leve na consulta.'
	String get msg_copiado => 'Relatório copiado! Cole no WhatsApp ou leve na consulta.';

	/// pt: 'Registro salvo com sucesso!'
	String get msg_salvo => 'Registro salvo com sucesso!';

	/// pt: 'Registro excluído com sucesso!'
	String get msg_excluido => 'Registro excluído com sucesso!';

	/// pt: 'Excluir Registro'
	String get excluir_titulo => 'Excluir Registro';

	/// pt: 'Tem certeza que deseja excluir este registro clínico? Esta ação não pode ser desfeita.'
	String get excluir_desc => 'Tem certeza que deseja excluir este registro clínico? Esta ação não pode ser desfeita.';

	/// pt: 'Excluir'
	String get btn_excluir => 'Excluir';

	/// pt: '${qtd} Marcador(es) para Avaliação Médica'
	String alertas_titulo({required Object qtd}) => '${qtd} Marcador(es) para Avaliação Médica';

	/// pt: 'Data: ${data}'
	String label_data({required Object data}) => 'Data: ${data}';

	/// pt: 'Protocolo na data: ${protocolo}'
	String protocolo_data({required Object protocolo}) => 'Protocolo na data: ${protocolo}';

	/// pt: 'Ref: ${faixa} — Leve ao seu médico.'
	String ref_leve_medico({required Object faixa}) => 'Ref: ${faixa} — Leve ao seu médico.';

	/// pt: 'Exame • ${data}'
	String hist_exame({required Object data}) => 'Exame • ${data}';

	/// pt: '${qtd} marcador(es) registrado(s)'
	String hist_marcadores({required Object qtd}) => '${qtd} marcador(es) registrado(s)';

	/// pt: 'Corpo • ${data}'
	String hist_corpo({required Object data}) => 'Corpo • ${data}';

	/// pt: 'Medidas corporais'
	String get hist_medidas => 'Medidas corporais';

	/// pt: 'Marcador'
	String get col_marcador => 'Marcador';

	/// pt: 'Faixa de referência (${sexo}): ${faixa}. A área verde no fundo indica a zona esperada.'
	String grafico_ref({required Object sexo, required Object faixa}) => 'Faixa de referência (${sexo}): ${faixa}. A área verde no fundo indica a zona esperada.';

	/// pt: ' • Use apenas a coleta em jejum (não a Glicemia Estimada da HbA1c)'
	String get helper_glicose => ' • Use apenas a coleta em jejum (não a Glicemia Estimada da HbA1c)';

	/// pt: ' • Informe o valor em % (HbA1c)'
	String get helper_hba1c => ' • Informe o valor em % (HbA1c)';

	/// pt: 'Preencha pelo menos uma medida.'
	String get erro_sem_medida => 'Preencha pelo menos uma medida.';

	/// pt: 'Preencha pelo menos um resultado.'
	String get erro_sem_resultado => 'Preencha pelo menos um resultado.';

	/// pt: 'Relatório de Evolução Clínica - Controle de Injetáveis'
	String get email_assunto => 'Relatório de Evolução Clínica - Controle de Injetáveis';

	/// pt: 'RELATÓRIO DE EVOLUÇÃO CLÍNICA'
	String get rel_titulo => 'RELATÓRIO DE EVOLUÇÃO CLÍNICA';

	/// pt: 'Perfil: ${sexo} | ${idade} anos'
	String rel_perfil({required Object sexo, required Object idade}) => 'Perfil: ${sexo} | ${idade} anos';

	/// pt: '⚠️ PONTOS DE ATENÇÃO (${data}):'
	String rel_atencao({required Object data}) => '⚠️ PONTOS DE ATENÇÃO (${data}):';

	/// pt: 'CRÍTICO'
	String get rel_critico => 'CRÍTICO';

	/// pt: 'ATENÇÃO'
	String get rel_alerta => 'ATENÇÃO';

	/// pt: '🧪 ÚLTIMOS EXAMES LABORATORIAIS:'
	String get rel_ultimos_exames => '🧪 ÚLTIMOS EXAMES LABORATORIAIS:';

	/// pt: 'Protocolo ativo: ${protocolo}'
	String rel_protocolo_ativo({required Object protocolo}) => 'Protocolo ativo: ${protocolo}';

	/// pt: '📏 ÚLTIMA BIOIMPEDÂNCIA / MEDIDAS (${data}):'
	String rel_ultima_bio({required Object data}) => '📏 ÚLTIMA BIOIMPEDÂNCIA / MEDIDAS (${data}):';

	/// pt: 'Aviso: Relatório gerado para apoio à consulta médica. Não substitui avaliação profissional.'
	String get rel_aviso => 'Aviso: Relatório gerado para apoio à consulta médica. Não substitui avaliação profissional.';
}

// Path: cronograma_modal
class Translations$cronograma_modal$pt {
	Translations$cronograma_modal$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Período do Cronograma'
	String get titulo => 'Período do Cronograma';

	/// pt: 'Frasco atual ($vol mL)'
	String frasco_atual({required Object vol}) => 'Frasco atual (${vol} mL)';

	/// pt: 'Frasco novo ($vol mL)'
	String frasco_novo({required Object vol}) => 'Frasco novo (${vol} mL)';

	/// pt: 'Frasco inteiro'
	String get op_frasco => 'Frasco inteiro';

	/// pt: 'Até acabar o saldo'
	String get op_frasco_sub => 'Até acabar o saldo';

	/// pt: 'Por Semanas'
	String get op_semanas => 'Por Semanas';

	/// pt: 'Ex: 4 ou 8 semanas'
	String get op_semanas_sub => 'Ex: 4 ou 8 semanas';

	/// pt: 'Por Meses'
	String get op_meses => 'Por Meses';

	/// pt: 'Ex: 3 meses'
	String get op_meses_sub => 'Ex: 3 meses';

	/// pt: 'Por Injeções'
	String get op_injecoes => 'Por Injeções';

	/// pt: 'Qtd. exata de doses'
	String get op_injecoes_sub => 'Qtd. exata de doses';

	/// pt: 'Semanas'
	String get lbl_semanas => 'Semanas';

	/// pt: 'Meses'
	String get lbl_meses => 'Meses';

	/// pt: 'Injeções'
	String get lbl_injecoes => 'Injeções';

	/// pt: 'GERAR 1 APLICAÇÃO'
	String get btn_gerar_uma => 'GERAR 1 APLICAÇÃO';

	/// pt: 'GERAR $qtd APLICAÇÕES'
	String btn_gerar_varias({required Object qtd}) => 'GERAR ${qtd} APLICAÇÕES';

	/// pt: 'INFORME A QUANTIDADE'
	String get btn_informe_qtd => 'INFORME A QUANTIDADE';
}

// Path: pro
class Translations$pro$pt {
	Translations$pro$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Controle de Injetáveis PRO'
	String get title => 'Controle de Injetáveis PRO';

	/// pt: 'Protocolos ilimitados, inteligência clínica e segurança total em um só lugar.'
	String get subtitle => 'Protocolos ilimitados, inteligência clínica e segurança total em um só lugar.';

	/// pt: 'MAIS POPULAR • 50% OFF'
	String get badgeBestValue => 'MAIS POPULAR • 50% OFF';

	/// pt: '7 dias grátis'
	String get trialBadge => '7 dias grátis';

	/// pt: 'Você é um Fundador! Acesso PRO liberado gratuitamente por 30 dias.'
	String get earlyAdopterBanner => 'Você é um Fundador! Acesso PRO liberado gratuitamente por 30 dias.';

	/// pt: 'Anual'
	String get planAnnual => 'Anual';

	/// pt: 'Mensal'
	String get planMonthly => 'Mensal';

	/// pt: 'Vitalício'
	String get planLifetime => 'Vitalício';

	/// pt: '/ano'
	String get perYear => '/ano';

	/// pt: '/mês'
	String get perMonth => '/mês';

	/// pt: 'pagamento único'
	String get oneTime => 'pagamento único';

	/// pt: 'Começar agora'
	String get ctaSubscribe => 'Começar agora';

	/// pt: 'Testar 7 dias grátis'
	String get ctaStartTrial => 'Testar 7 dias grátis';

	/// pt: 'Restaurar compras'
	String get restorePurchases => 'Restaurar compras';

	/// pt: 'Assinatura restaurada com sucesso!'
	String get restoredSuccess => 'Assinatura restaurada com sucesso!';

	/// pt: 'Nenhuma assinatura ativa encontrada nesta conta Google.'
	String get restoredEmpty => 'Nenhuma assinatura ativa encontrada nesta conta Google.';

	/// pt: 'Bem-vindo ao PRO! Todos os recursos foram liberados.'
	String get purchaseSuccess => 'Bem-vindo ao PRO! Todos os recursos foram liberados.';

	/// pt: 'Não foi possível concluir a compra. Tente novamente.'
	String get purchaseError => 'Não foi possível concluir a compra. Tente novamente.';

	/// pt: 'Carregando planos...'
	String get loadingPlans => 'Carregando planos...';

	/// pt: 'Planos indisponíveis no momento. Verifique sua conexão.'
	String get plansUnavailable => 'Planos indisponíveis no momento. Verifique sua conexão.';

	/// pt: 'A assinatura renova automaticamente, exceto se cancelada até 24h antes do fim do período atual nas configurações da Google Play Store.'
	String get legalNotice => 'A assinatura renova automaticamente, exceto se cancelada até 24h antes do fim do período atual nas configurações da Google Play Store.';

	late final Translations$pro$features$pt features = Translations$pro$features$pt.internal(_root);
	late final Translations$pro$softPaywall$pt softPaywall = Translations$pro$softPaywall$pt.internal(_root);
}

// Path: pressao
class Translations$pressao$pt {
	Translations$pressao$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Pressão Arterial (MRPA)'
	String get titulo => 'Pressão Arterial (MRPA)';

	/// pt: 'Acompanhe sua PA diária (MRPA), pulso e medicações orais.'
	String get card_subtitulo => 'Acompanhe sua PA diária (MRPA), pulso e medicações orais.';

	/// pt: 'Última: ${pas}×${pad} mmHg${bpm} (${data})'
	String ultima_medicao({required Object pas, required Object pad, required Object bpm, required Object data}) => 'Última: ${pas}×${pad} mmHg${bpm} (${data})';

	/// pt: 'Medir Pressão'
	String get btn_medir => 'Medir Pressão';

	/// pt: 'Nova Medição de Pressão'
	String get modal_novo => 'Nova Medição de Pressão';

	/// pt: 'Editar Medição de Pressão'
	String get modal_editar => 'Editar Medição de Pressão';

	/// pt: 'Data'
	String get data => 'Data';

	/// pt: 'Hora'
	String get hora => 'Hora';

	/// pt: 'Sistólica'
	String get sistolica => 'Sistólica';

	/// pt: 'Diastólica'
	String get diastolica => 'Diastólica';

	/// pt: 'Pulso'
	String get pulso => 'Pulso';

	/// pt: 'Momento da Aferição'
	String get momento_titulo => 'Momento da Aferição';

	Map<String, String> get momentos => {
		'jejum': 'Ao acordar (Jejum)',
		'tarde': 'Tarde / Pós-protocolo',
		'noite': 'Noite',
		'pos_treino': 'Pós-treino',
		'sintomatico': 'Sintomático',
	};

	/// pt: 'Medicações Orais / Suplementos (opcional)'
	String get orais_label => 'Medicações Orais / Suplementos (opcional)';

	/// pt: 'Ex: Clembuterol 40mcg, T4 100mcg...'
	String get orais_hint => 'Ex: Clembuterol 40mcg, T4 100mcg...';

	/// pt: 'Observações (opcional)'
	String get obs_label => 'Observações (opcional)';

	/// pt: 'Ex: 4h após dose, leve dor de cabeça...'
	String get obs_hint => 'Ex: 4h após dose, leve dor de cabeça...';

	/// pt: 'SALVAR MEDIÇÃO'
	String get btn_salvar => 'SALVAR MEDIÇÃO';

	/// pt: 'Informe valores válidos de Sistólica e Diastólica.'
	String get erro_valores => 'Informe valores válidos de Sistólica e Diastólica.';

	/// pt: 'Medição registrada com sucesso!'
	String get msg_salvo => 'Medição registrada com sucesso!';

	/// pt: 'Medição excluída com sucesso!'
	String get msg_excluido => 'Medição excluída com sucesso!';

	/// pt: 'Excluir Medição'
	String get excluir_titulo => 'Excluir Medição';

	/// pt: 'Tem certeza que deseja excluir esta medição de pressão arterial? Esta ação não pode ser desfeita.'
	String get excluir_desc => 'Tem certeza que deseja excluir esta medição de pressão arterial? Esta ação não pode ser desfeita.';

	/// pt: 'Média dos últimos ${dias} dias (${qtd} aferições)'
	String media_titulo({required Object dias, required Object qtd}) => 'Média dos últimos ${dias} dias (${qtd} aferições)';

	/// pt: 'Média residencial acima de 130×80 mmHg (meta MRPA — Diretriz SBC 2025). Compartilhe o histórico com seu médico.'
	String get alerta_mrpa => 'Média residencial acima de 130×80 mmHg (meta MRPA — Diretriz SBC 2025). Compartilhe o histórico com seu médico.';

	/// pt: 'Gráfico Evolutivo (Sistólica × Diastólica)'
	String get grafico_pro_titulo => 'Gráfico Evolutivo (Sistólica × Diastólica)';

	/// pt: 'Recurso PRO — visualize tendências de 7, 14, 30 e 90 dias.'
	String get grafico_pro_sub => 'Recurso PRO — visualize tendências de 7, 14, 30 e 90 dias.';

	/// pt: 'Registre pelo menos 2 medições no período para ver o gráfico.'
	String get grafico_minimo => 'Registre pelo menos 2 medições no período para ver o gráfico.';

	/// pt: 'Nenhuma medição nos últimos dias'
	String get sem_medicoes => 'Nenhuma medição nos últimos dias';

	/// pt: 'Registre sua pressão ao acordar (em jejum) e 4h a 6h depois para acompanhar a resposta ao protocolo.'
	String get sem_medicoes_desc => 'Registre sua pressão ao acordar (em jejum) e 4h a 6h depois para acompanhar a resposta ao protocolo.';

	/// pt: 'Histórico de Aferições'
	String get historico_titulo => 'Histórico de Aferições';

	/// pt: 'Orais: '
	String get orais_prefix => 'Orais: ';

	/// pt: 'Enviar relatório por e-mail'
	String get tooltip_email => 'Enviar relatório por e-mail';

	/// pt: 'Copiar relatório médico'
	String get tooltip_copiar => 'Copiar relatório médico';

	/// pt: 'Relatório de pressão copiado!'
	String get msg_copiado => 'Relatório de pressão copiado!';

	/// pt: 'PA Normal'
	String get class_normal => 'PA Normal';

	/// pt: 'Pré-hipertensão'
	String get class_pre => 'Pré-hipertensão';

	/// pt: 'Hipertensão Estágio 1'
	String get class_est1 => 'Hipertensão Estágio 1';

	/// pt: 'Hipertensão Estágio 2'
	String get class_est2 => 'Hipertensão Estágio 2';

	/// pt: 'Hipertensão Estágio 3'
	String get class_est3 => 'Hipertensão Estágio 3';
}

// Path: clinico
class Translations$clinico$pt {
	Translations$clinico$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Acompanhamento'
	String get acompanhamento => 'Acompanhamento';

	/// pt: '${nome} elevado (${valor} ${unidade}). Leve este resultado para avaliação médica.'
	String alerta_critico_alto({required Object nome, required Object valor, required Object unidade}) => '${nome} elevado (${valor} ${unidade}). Leve este resultado para avaliação médica.';

	/// pt: '${nome} muito baixo (${valor} ${unidade}). Leve este resultado para avaliação médica.'
	String alerta_critico_baixo({required Object nome, required Object valor, required Object unidade}) => '${nome} muito baixo (${valor} ${unidade}). Leve este resultado para avaliação médica.';

	/// pt: '${nome} acima da referência (${valor} ${unidade}). Acompanhe com seu médico.'
	String alerta_atencao_alto({required Object nome, required Object valor, required Object unidade}) => '${nome} acima da referência (${valor} ${unidade}). Acompanhe com seu médico.';

	/// pt: '${nome} abaixo da referência (${valor} ${unidade}). Acompanhe com seu médico.'
	String alerta_atencao_baixo({required Object nome, required Object valor, required Object unidade}) => '${nome} abaixo da referência (${valor} ${unidade}). Acompanhe com seu médico.';

	/// pt: 'Dentro da faixa de referência.'
	String get alerta_normal => 'Dentro da faixa de referência.';

	Map<String, String> get categorias => {
		'seguranca': 'Segurança & Sangue',
		'figadoRins': 'Fígado & Rins',
		'lipidios': 'Lipídios & Inflamação',
		'hormonal': 'Hormonal',
		'metabolico': 'Metabólico',
		'bioimpedancia': 'Corpo & Bioimpedância',
		'medidas': 'Medidas Corporais',
	};
	Map<String, String> get marcadores => {
		'hematocrito': 'Hematócrito',
		'hemoglobina': 'Hemoglobina',
		'tgo': 'TGO (AST)',
		'tgp': 'TGP (ALT)',
		'ggt': 'Gama-GT (GGT)',
		'ureia': 'Ureia',
		'creatinina': 'Creatinina',
		'cpk': 'CPK (Creatinofosfoquinase)',
		'cistatina_c': 'Cistatina C',
		'acido_urico': 'Ácido Úrico',
		'colesterol_total': 'Colesterol Total',
		'hdl': 'Colesterol HDL',
		'ldl': 'Colesterol LDL',
		'vldl': 'Colesterol VLDL',
		'triglicerideos': 'Triglicerídeos',
		'apob': 'Apolipoproteína B (ApoB)',
		'pcr_us': 'PCR Ultrassensível',
		'ferritina': 'Ferritina',
		'ferro_serico': 'Ferro Sérico',
		'testosterona_total': 'Testosterona Total',
		'testosterona_livre': 'Testosterona Livre',
		'dht': 'DHT (Dihidrotestosterona)',
		'estradiol': 'Estradiol (E2)',
		'progesterona': 'Progesterona',
		'shbg': 'SHBG',
		'prolactina': 'Prolactina',
		'tsh': 'TSH',
		't4_livre': 'T4 Livre',
		'psa_total': 'PSA Total',
		'psa_livre': 'PSA Livre',
		'glicemia': 'Glicose em Jejum',
		'insulina': 'Insulina Basal',
		'hba1c': 'HbA1c (Hemogl. Glicada)',
		'igf1': 'IGF-1 (Somatomedina C)',
		'vitamina_d': 'Vitamina D (25-OH)',
		'vitamina_b12': 'Vitamina B12',
		'peso_kg': 'Peso Corporal',
		'massa_magra_kg': 'Massa Magra',
		'bf_percent': 'Gordura Corporal (BF)',
		'gordura_visceral': 'Gordura Visceral',
		'cintura_cm': 'Cintura / Abdômen',
		'torax_cm': 'Tórax',
		'braco_cm': 'Braço',
		'coxa_cm': 'Coxa',
	};
}

// Path: lab_engine
class Translations$lab_engine$pt {
	Translations$lab_engine$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	Map<String, String> get exames => {
		'hemograma': 'Hemograma completo (atenção a Hematócrito, Hemoglobina e Plaquetas)',
		'glicemia_insulina': 'Glicose em jejum, Insulina basal e Índice HOMA-IR',
		'hba1c': 'Hemoglobina Glicada (HbA1c)',
		'lipidograma': 'Colesterol Total, HDL, LDL, VLDL e Triglicerídeos',
		'apob_lpa': 'Apolipoproteína B (ApoB) e Lipoproteína(a) [Lp(a) — apenas 1x na vida]',
		'hepatico': 'TGO (AST), TGP (ALT), Gama-GT, Fosfatase Alcalina e Bilirrubinas',
		'renal': 'Ureia, Creatinina, TFGe, Urina tipo 1 (EAS) e Relação Albumina/Creatinina',
		'cistatina_c': 'Cistatina C (opcional — recomendada se alta massa muscular ou Creatinina alterada)',
		'eletrolitos': 'Eletrólitos (Sódio, Potássio, Magnésio e Cálcio total)',
		'inflamatorios': 'PCR ultrassensível (PCR-us), Ferritina, Homocisteína, Ácido Úrico e CPK',
		'hormonios_base_fem': 'Testosterona Total (LC-MS/MS, se possível), Testosterona Livre (calculada), SHBG, Albumina, Estradiol (E2), Prolactina, LH, FSH, DHT (quando indicado), TSH, T4 Livre e T3 Livre (quando indicado)',
		'hormonios_base_masc': 'Testosterona Total/Livre (ou calculada), SHBG, Albumina, Estradiol (E2), Prolactina, LH e FSH (quando indicado), DHT (quando indicado), TSH, T4 Livre e T3 Livre (quando indicado)',
		'vitaminas': 'Vitaminas e Minerais (25-OH Vitamina D, Vitamina B12, Ácido Fólico e Zinco)',
		'pa_mapa': 'Pressão Arterial Sistólica e Diastólica (Aferição domiciliar / MAPA 24h)',
		'cardio_base': 'ECG de repouso, Ecocardiograma transtorácico e Teste Ergométrico',
		'usg_abdome': 'Ultrassonografia de abdome total',
		'bioimpedancia_dexa': 'Bioimpedância ou DEXA corporal',
		'amilase_lipase': 'Amilase e Lipase (Pâncreas)',
		'cobre_zinco': 'Cobre sérico, Ceruloplasmina e Zinco sérico',
		'igf1': 'IGF-1 (Somatomedina C)',
		'ferro_serico': 'Ferro Sérico',
		'espermograma': 'Espermograma (opcional / fertilidade)',
		'psa': 'PSA Total (PSA Livre apenas se Total alterado)',
		'urologico_prostata': 'Exame urológico (toque retal) e USG de próstata/vias urinárias',
		'escore_calcio': 'Escore de Cálcio / Angiotomografia de Coronárias (a critério médico)',
		'doppler_carotidas': 'Doppler de carótidas e vertebrais',
		'dexa_ossea': 'Densitometria óssea (DEXA)',
		'colonoscopia': 'Colonoscopia (ou pesquisa de sangue oculto nas fezes)',
		'ferro_transferrina': 'Ferro Sérico e Índice de Saturação de Transferrina',
		'hormonios_fem': 'Progesterona, DHEA-S e Androstenediona',
		'beta_hcg': 'Beta-hCG (rastreio gestacional)',
		'usg_pelvica_mamas': 'USG pélvica/transvaginal e USG de mamas',
		'papanicolau': 'Papanicolau (Preventivo)',
		'mamografia': 'Mamografia bilateral',
		'totg_75g': 'Teste Oral de Tolerância à Glicose (TOTG 75g / Curva Glicêmica e Insulínica)',
		'fibroscan': 'Elastografia Hepática (FibroScan)',
		'polissonografia': 'Polissonografia (rastreio de apneia do sono)',
		'proteinas_pre_albumina': 'Proteínas Totais e Frações + Pré-albumina',
	};
	late final Translations$lab_engine$relatorio$pt relatorio = Translations$lab_engine$relatorio$pt.internal(_root);
}

// Path: interferencias
class Translations$interferencias$pt {
	Translations$interferencias$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: '⚠️ INTERFERÊNCIAS MEDICAMENTOSAS DETECTADAS:'
	String get secao_relatorio => '⚠️ INTERFERÊNCIAS MEDICAMENTOSAS DETECTADAS:';

	/// pt: 'Medicações Orais / Adjuvantes Contínuos'
	String get orais_perfil_label => 'Medicações Orais / Adjuvantes Contínuos';

	/// pt: 'Ex: Finasterida 1mg, Dutasterida, Biotina, Metformina, Creatina...'
	String get orais_perfil_hint => 'Ex: Finasterida 1mg, Dutasterida, Biotina, Metformina, Creatina...';

	/// pt: 'Usado para detectar interferências em exames (ex: Finasterida × PSA).'
	String get orais_perfil_helper => 'Usado para detectar interferências em exames (ex: Finasterida × PSA).';

	/// pt: 'Interferência no PSA (Inibidor 5-alfa-redutase)'
	String get psa_5ar_titulo => 'Interferência no PSA (Inibidor 5-alfa-redutase)';

	/// pt: '${substancia} reduz o PSA em cerca de 50% após ~6 meses (risco de falso negativo). O valor deve ser corrigido (regra geral: multiplicar por 2) e acompanhado pelo nadir. Informe obrigatoriamente ao seu médico.'
	String psa_5ar_msg({required Object substancia}) => '${substancia} reduz o PSA em cerca de 50% após ~6 meses (risco de falso negativo). O valor deve ser corrigido (regra geral: multiplicar por 2) e acompanhado pelo nadir. Informe obrigatoriamente ao seu médico.';

	/// pt: 'Interferência no Estradiol (Imunoensaio)'
	String get tremb_e2_titulo => 'Interferência no Estradiol (Imunoensaio)';

	/// pt: '${substancia} pode gerar falso positivo elevado de Estradiol (E2) em exames por imunoensaio (ECLIA/CMIA). Prefira dosagem por LC-MS/MS e informe ao médico.'
	String tremb_e2_msg({required Object substancia}) => '${substancia} pode gerar falso positivo elevado de Estradiol (E2) em exames por imunoensaio (ECLIA/CMIA). Prefira dosagem por LC-MS/MS e informe ao médico.';

	/// pt: 'Interferência na Testosterona Total'
	String get nandro_testo_titulo => 'Interferência na Testosterona Total';

	/// pt: '${substancia} pode sofrer reatividade cruzada em imunoensaios de Testosterona Total. Considere LC-MS/MS se houver discrepância clínica.'
	String nandro_testo_msg({required Object substancia}) => '${substancia} pode sofrer reatividade cruzada em imunoensaios de Testosterona Total. Considere LC-MS/MS se houver discrepância clínica.';

	/// pt: 'Interferência em Tireoide e Hormônios (Biotina)'
	String get biotina_titulo => 'Interferência em Tireoide e Hormônios (Biotina)';

	/// pt: '${substancia} em altas doses pode falsear TSH (falso baixo) e T4 Livre (falso alto). Suspenda 48–72h antes da coleta e avise o laboratório.'
	String biotina_msg({required Object substancia}) => '${substancia} em altas doses pode falsear TSH (falso baixo) e T4 Livre (falso alto). Suspenda 48–72h antes da coleta e avise o laboratório.';

	/// pt: 'Elevação Fisiológica de Creatinina'
	String get creatina_titulo => 'Elevação Fisiológica de Creatinina';

	/// pt: '${substancia} e alta massa muscular podem elevar a Creatinina sem lesão renal real. Avalie em conjunto com Cistatina C.'
	String creatina_msg({required Object substancia}) => '${substancia} e alta massa muscular podem elevar a Creatinina sem lesão renal real. Avalie em conjunto com Cistatina C.';

	/// pt: 'Atenção à Vitamina B12 e Contraste'
	String get metformina_titulo => 'Atenção à Vitamina B12 e Contraste';

	/// pt: '${substancia} de uso contínuo pode reduzir a Vitamina B12 e exige orientação médica para pausa antes de exames com contraste iodado (ex: Angiotomografia).'
	String metformina_msg({required Object substancia}) => '${substancia} de uso contínuo pode reduzir a Vitamina B12 e exige orientação médica para pausa antes de exames com contraste iodado (ex: Angiotomografia).';
}

// Path: cyclePlanner
class Translations$cyclePlanner$pt {
	Translations$cyclePlanner$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Planejador e Simulador de Ciclos'
	String get title => 'Planejador e Simulador de Ciclos';

	/// pt: 'Configure seu perfil, explore sugestões, simule curvas (incluindo GLP-1 e peptídeos) e veja análise de risco e central clínica.'
	String get subtitle => 'Configure seu perfil, explore sugestões, simule curvas (incluindo GLP-1 e peptídeos) e veja análise de risco e central clínica.';

	/// pt: 'Simulação farmacocinética e guia clínico educativo. Não substitui orientação médica nem exames laboratoriais.'
	String get educationalNotice => 'Simulação farmacocinética e guia clínico educativo. Não substitui orientação médica nem exames laboratoriais.';

	late final Translations$cyclePlanner$profile$pt profile = Translations$cyclePlanner$profile$pt.internal(_root);
	late final Translations$cyclePlanner$routeInfo$pt routeInfo = Translations$cyclePlanner$routeInfo$pt.internal(_root);
	late final Translations$cyclePlanner$femaleGuideline$pt femaleGuideline = Translations$cyclePlanner$femaleGuideline$pt.internal(_root);
	late final Translations$cyclePlanner$objectives$pt objectives = Translations$cyclePlanner$objectives$pt.internal(_root);
	late final Translations$cyclePlanner$compounds$pt compounds = Translations$cyclePlanner$compounds$pt.internal(_root);
	late final Translations$cyclePlanner$frequencies$pt frequencies = Translations$cyclePlanner$frequencies$pt.internal(_root);
	late final Translations$cyclePlanner$categories$pt categories = Translations$cyclePlanner$categories$pt.internal(_root);
	late final Translations$cyclePlanner$actions$pt actions = Translations$cyclePlanner$actions$pt.internal(_root);
	late final Translations$cyclePlanner$dialogs$pt dialogs = Translations$cyclePlanner$dialogs$pt.internal(_root);
	late final Translations$cyclePlanner$plans$pt plans = Translations$cyclePlanner$plans$pt.internal(_root);
	late final Translations$cyclePlanner$validation$pt validation = Translations$cyclePlanner$validation$pt.internal(_root);
	late final Translations$cyclePlanner$errors$pt errors = Translations$cyclePlanner$errors$pt.internal(_root);
	late final Translations$cyclePlanner$emptyResult$pt emptyResult = Translations$cyclePlanner$emptyResult$pt.internal(_root);
	late final Translations$cyclePlanner$summary$pt summary = Translations$cyclePlanner$summary$pt.internal(_root);
	late final Translations$cyclePlanner$risk$pt risk = Translations$cyclePlanner$risk$pt.internal(_root);
	late final Translations$cyclePlanner$flags$pt flags = Translations$cyclePlanner$flags$pt.internal(_root);
	late final Translations$cyclePlanner$charts$pt charts = Translations$cyclePlanner$charts$pt.internal(_root);
	late final Translations$cyclePlanner$runs$pt runs = Translations$cyclePlanner$runs$pt.internal(_root);
}

// Path: exames.nomes
class Translations$exames$nomes$pt {
	Translations$exames$nomes$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Hemograma Completo'
	String get hemo => 'Hemograma Completo';

	/// pt: 'Marcadores Inflamatórios (PCR e Ferritina)'
	String get marcadores => 'Marcadores Inflamatórios (PCR e Ferritina)';

	/// pt: 'Perfil Lipídico (Colesterol Total, HDL, LDL, VLDL, Triglicerídeos)'
	String get lipidico => 'Perfil Lipídico (Colesterol Total, HDL, LDL, VLDL, Triglicerídeos)';

	/// pt: 'Função Hepática (TGO, TGP, Gama-GT)'
	String get figado => 'Função Hepática (TGO, TGP, Gama-GT)';

	/// pt: 'Função Renal (Ureia e Creatinina)'
	String get rim => 'Função Renal (Ureia e Creatinina)';

	/// pt: 'Dano Muscular (CPK)'
	String get cpk => 'Dano Muscular (CPK)';

	/// pt: 'Testosterona Total e Livre'
	String get testo => 'Testosterona Total e Livre';

	/// pt: 'Estradiol (E2)'
	String get e2 => 'Estradiol (E2)';

	/// pt: 'SHBG'
	String get shbg => 'SHBG';

	/// pt: 'DHT (Di-hidrotestosterona)'
	String get dht => 'DHT (Di-hidrotestosterona)';

	/// pt: 'Prolactina'
	String get prolactina => 'Prolactina';

	/// pt: 'Tireoide (TSH e T4 Livre)'
	String get tireoide => 'Tireoide (TSH e T4 Livre)';

	/// pt: 'PSA Total e Livre (Próstata)'
	String get psa => 'PSA Total e Livre (Próstata)';

	/// pt: 'Glicose em Jejum'
	String get glicemia => 'Glicose em Jejum';

	/// pt: 'Insulina Basal'
	String get insulina => 'Insulina Basal';

	/// pt: 'Hemoglobina Glicada (HbA1c)'
	String get hba1c => 'Hemoglobina Glicada (HbA1c)';
}

// Path: pro.features
class Translations$pro$features$pt {
	Translations$pro$features$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Medicamentos, ciclos ilimitados e Mix Seguro'
	String get unlimitedMeds => 'Medicamentos, ciclos ilimitados e Mix Seguro';

	/// pt: 'Motor completo de Exames (90/180/365d) e relatório médico'
	String get labEngine => 'Motor completo de Exames (90/180/365d) e relatório médico';

	/// pt: 'Evolução Clínica ilimitada com gráficos comparativos'
	String get clinicalEvolution => 'Evolução Clínica ilimitada com gráficos comparativos';

	/// pt: 'Planejador completo (Sérica, Mapa Corporal, Central Clínica e Nuvem)'
	String get simulator => 'Planejador completo (Sérica, Mapa Corporal, Central Clínica e Nuvem)';

	/// pt: 'Assistente Clínico IA (até 150 consultas/mês)'
	String get aiAssistant => 'Assistente Clínico IA (até 150 consultas/mês)';

	/// pt: 'Diário de Pressão Arterial (MRPA) com gráfico e relatório'
	String get bloodPressure => 'Diário de Pressão Arterial (MRPA) com gráfico e relatório';
}

// Path: pro.softPaywall
class Translations$pro$softPaywall$pt {
	Translations$pro$softPaywall$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'RECURSO PRO'
	String get badge => 'RECURSO PRO';

	/// pt: 'Conhecer o Plano PRO'
	String get cta => 'Conhecer o Plano PRO';

	/// pt: 'Agora não'
	String get later => 'Agora não';
}

// Path: lab_engine.relatorio
class Translations$lab_engine$relatorio$pt {
	Translations$lab_engine$relatorio$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'SUGESTÃO DE EXAMES LABORATORIAIS'
	String get cabecalho => 'SUGESTÃO DE EXAMES LABORATORIAIS';

	/// pt: 'Gerado pelo App Controle de Injetáveis'
	String get subcabecalho => 'Gerado pelo App Controle de Injetáveis';

	/// pt: '1. EXAMES LABORATORIAIS'
	String get sec_lab => '1. EXAMES LABORATORIAIS';

	/// pt: '2. ESPECÍFICOS DO PROTOCOLO'
	String get sec_proto => '2. ESPECÍFICOS DO PROTOCOLO';

	/// pt: '3. PERFIL PONDERAL E METABÓLICO'
	String get sec_pond => '3. PERFIL PONDERAL E METABÓLICO';

	/// pt: '4. CARDIOLÓGICOS'
	String get sec_cardio => '4. CARDIOLÓGICOS';

	/// pt: '5. IMAGEM E RASTREAMENTO'
	String get sec_img => '5. IMAGEM E RASTREAMENTO';

	/// pt: 'ORIENTAÇÕES DE COLETA E ACOMPANHAMENTO:'
	String get orientacoes_titulo => 'ORIENTAÇÕES DE COLETA E ACOMPANHAMENTO:';

	/// pt: '• Jejum de 8 a 12 horas (conforme orientação do laboratório).'
	String get orient_1 => '• Jejum de 8 a 12 horas (conforme orientação do laboratório).';

	/// pt: '• Coleta no vale (trough): realizar no dia da aplicação, ANTES de injetar.'
	String get orient_2 => '• Coleta no vale (trough): realizar no dia da aplicação, ANTES de injetar.';

	/// pt: '• Evitar treino intenso nas 24–48h anteriores (evita alteração artificial de CPK e TGO/TGP).'
	String get orient_3 => '• Evitar treino intenso nas 24–48h anteriores (evita alteração artificial de CPK e TGO/TGP).';

	/// pt: '• Informar hormônios, medicamentos e suplementos em uso no momento da coleta.'
	String get orient_4 => '• Informar hormônios, medicamentos e suplementos em uso no momento da coleta.';

	/// pt: '• Em uso contínuo de testosterona, LH e FSH tendem a permanecer suprimidos e podem ser solicitados apenas quando clinicamente indicado.'
	String get orient_5 => '• Em uso contínuo de testosterona, LH e FSH tendem a permanecer suprimidos e podem ser solicitados apenas quando clinicamente indicado.';

	/// pt: 'JANELA DO CICLO MENSTRUAL (PERFIL FEMININO):'
	String get ciclo_titulo => 'JANELA DO CICLO MENSTRUAL (PERFIL FEMININO):';

	/// pt: '• LH, FSH e Estradiol: entre o 2º e o 5º dia do ciclo (fase folicular).'
	String get ciclo_1 => '• LH, FSH e Estradiol: entre o 2º e o 5º dia do ciclo (fase folicular).';

	/// pt: '• Progesterona: cerca de 7 dias antes da menstruação esperada (fase lútea).'
	String get ciclo_2 => '• Progesterona: cerca de 7 dias antes da menstruação esperada (fase lútea).';

	/// pt: '• Atenção: exames normais não eliminam o risco de efeitos virilizantes irreversíveis (alteração vocal, hipertrofia clitoriana, alopecia).'
	String get ciclo_3 => '• Atenção: exames normais não eliminam o risco de efeitos virilizantes irreversíveis (alteração vocal, hipertrofia clitoriana, alopecia).';

	/// pt: 'PREPARO ESPECÍFICO — ANGIOTOMOGRAFIA DE CORONÁRIAS:'
	String get angio_titulo => 'PREPARO ESPECÍFICO — ANGIOTOMOGRAFIA DE CORONÁRIAS:';

	/// pt: '• Exige Creatinina recente antes do exame (segurança renal para contraste iodado).'
	String get angio_1 => '• Exige Creatinina recente antes do exame (segurança renal para contraste iodado).';

	/// pt: '• Jejum de 4 horas (diferente do jejum de 8–12h do sangue).'
	String get angio_2 => '• Jejum de 4 horas (diferente do jejum de 8–12h do sangue).';

	/// pt: '• Zero cafeína, pré-treinos, energéticos ou estimulantes nas 24h anteriores (mantém a FC baixa para nitidez da imagem).'
	String get angio_3 => '• Zero cafeína, pré-treinos, energéticos ou estimulantes nas 24h anteriores (mantém a FC baixa para nitidez da imagem).';

	/// pt: '• Informar ao médico alergias a contraste ou uso de metformina.'
	String get angio_4 => '• Informar ao médico alergias a contraste ou uso de metformina.';

	/// pt: 'Aviso: Lista informativa para discussão médica. Sintomas agudos exigem avaliação imediata sem aguardar a janela de 45 ou 90 dias.'
	String get aviso_final => 'Aviso: Lista informativa para discussão médica. Sintomas agudos exigem avaliação imediata sem aguardar a janela de 45 ou 90 dias.';
}

// Path: cyclePlanner.profile
class Translations$cyclePlanner$profile$pt {
	Translations$cyclePlanner$profile$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Perfil'
	String get title => 'Perfil';

	/// pt: 'Sexo biológico'
	String get sex => 'Sexo biológico';

	/// pt: 'Homem'
	String get male => 'Homem';

	/// pt: 'Mulher'
	String get female => 'Mulher';

	/// pt: 'Tipo de aplicação'
	String get route => 'Tipo de aplicação';

	/// pt: 'Intramuscular (IM)'
	String get im => 'Intramuscular (IM)';

	/// pt: 'Subcutânea (SC)'
	String get sc => 'Subcutânea (SC)';

	/// pt: 'Peso corporal (kg)'
	String get weight => 'Peso corporal (kg)';

	/// pt: 'Data de início'
	String get startDate => 'Data de início';
}

// Path: cyclePlanner.routeInfo
class Translations$cyclePlanner$routeInfo$pt {
	Translations$cyclePlanner$routeInfo$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Modo intramuscular (IM — 90°): absorção muscular padrão com pico mais rápido. Indicado para volumes médios/maiores (1–3 mL) em ventroglúteo, glúteo ou vasto lateral (agulha 21–25G).'
	String get im => 'Modo intramuscular (IM — 90°): absorção muscular padrão com pico mais rápido. Indicado para volumes médios/maiores (1–3 mL) em ventroglúteo, glúteo ou vasto lateral (agulha 21–25G).';

	/// pt: 'Modo subcutâneo (SC — 45°): liberação mais lenta e prolongada (meia-vida aparente ~+22%), suavizando o efeito pico-vale. Indicado para microdoses de até 0,5 mL por ponto (agulha 27–30G).'
	String get sc => 'Modo subcutâneo (SC — 45°): liberação mais lenta e prolongada (meia-vida aparente ~+22%), suavizando o efeito pico-vale. Indicado para microdoses de até 0,5 mL por ponto (agulha 27–30G).';
}

// Path: cyclePlanner.femaleGuideline
class Translations$cyclePlanner$femaleGuideline$pt {
	Translations$cyclePlanner$femaleGuideline$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Diretrizes de segurança para protocolo feminino'
	String get title => 'Diretrizes de segurança para protocolo feminino';

	/// pt: 'Use apenas 1 substância por ciclo, em doses baixas e ciclos curtos (6–8 semanas). NUNCA utilize testosterona injetável, trembolona, Dianabol ou inibidores de aromatase (anastrozol/letrozol). Mulheres não fazem Cruise — faça pausa de 2–3 meses pós-ciclo para o retorno do eixo HPO e da menstruação.'
	String get body => 'Use apenas 1 substância por ciclo, em doses baixas e ciclos curtos (6–8 semanas). NUNCA utilize testosterona injetável, trembolona, Dianabol ou inibidores de aromatase (anastrozol/letrozol). Mulheres não fazem Cruise — faça pausa de 2–3 meses pós-ciclo para o retorno do eixo HPO e da menstruação.';
}

// Path: cyclePlanner.objectives
class Translations$cyclePlanner$objectives$pt {
	Translations$cyclePlanner$objectives$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Sugestões de ciclos por objetivo'
	String get title => 'Sugestões de ciclos por objetivo';

	late final Translations$cyclePlanner$objectives$trt$pt trt = Translations$cyclePlanner$objectives$trt$pt.internal(_root);
	late final Translations$cyclePlanner$objectives$bulking$pt bulking = Translations$cyclePlanner$objectives$bulking$pt.internal(_root);
	late final Translations$cyclePlanner$objectives$cutting$pt cutting = Translations$cyclePlanner$objectives$cutting$pt.internal(_root);
	late final Translations$cyclePlanner$objectives$cruising$pt cruising = Translations$cyclePlanner$objectives$cruising$pt.internal(_root);

	/// pt: 'Mulheres NÃO fazem Cruising / Blast & Cruise devido ao risco de virilização acumulativa irreversível e supressão crônica do eixo HPO.'
	String get noCruisingFemale => 'Mulheres NÃO fazem Cruising / Blast & Cruise devido ao risco de virilização acumulativa irreversível e supressão crônica do eixo HPO.';

	/// pt: 'Nenhuma sugestão disponível para este objetivo.'
	String get noSuggestions => 'Nenhuma sugestão disponível para este objetivo.';

	/// pt: 'Aplicar'
	String get apply => 'Aplicar';
}

// Path: cyclePlanner.compounds
class Translations$cyclePlanner$compounds$pt {
	Translations$cyclePlanner$compounds$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Substâncias / compostos do ciclo (${count})'
	String title({required Object count}) => 'Substâncias / compostos do ciclo (${count})';

	/// pt: 'Composto #${index}'
	String itemTitle({required Object index}) => 'Composto #${index}';

	/// pt: 'Substância / éster'
	String get substance => 'Substância / éster';

	/// pt: 'Dose por aplicação (mg)'
	String get dose => 'Dose por aplicação (mg)';

	/// pt: 'Frequência'
	String get frequency => 'Frequência';

	/// pt: 'Semana início'
	String get startWeek => 'Semana início';

	/// pt: 'Semana fim'
	String get endWeek => 'Semana fim';

	/// pt: 'Aplicar frontload (dobrar a 1ª dose para atingir o nível estável mais rápido)'
	String get frontload => 'Aplicar frontload (dobrar a 1ª dose para atingir o nível estável mais rápido)';

	/// pt: 'Remover'
	String get remove => 'Remover';

	/// pt: 'Adicionar substância ao ciclo'
	String get add => 'Adicionar substância ao ciclo';

	/// pt: 't½ ${days} d'
	String halfLife({required Object days}) => 't½ ${days} d';

	/// pt: 'A:A ${ratio}'
	String ratio({required Object ratio}) => 'A:A ${ratio}';
}

// Path: cyclePlanner.frequencies
class Translations$cyclePlanner$frequencies$pt {
	Translations$cyclePlanner$frequencies$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Todos os dias (ED)'
	String get ed => 'Todos os dias (ED)';

	/// pt: 'Dia sim / dia não (DSDN / EOD)'
	String get eod => 'Dia sim / dia não (DSDN / EOD)';

	/// pt: 'A cada 3 dias (E3D)'
	String get e3d => 'A cada 3 dias (E3D)';

	/// pt: '3x por semana (Seg/Qua/Sex)'
	String get x3Week => '3x por semana (Seg/Qua/Sex)';

	/// pt: '2x por semana (Seg/Qui — E3.5D)'
	String get x2Week => '2x por semana (Seg/Qui — E3.5D)';

	/// pt: 'A cada 4 dias (E4D)'
	String get e4d => 'A cada 4 dias (E4D)';

	/// pt: 'A cada 5 dias (E5D)'
	String get e5d => 'A cada 5 dias (E5D)';

	/// pt: '1x por semana (E7D)'
	String get x1Week => '1x por semana (E7D)';

	/// pt: 'A cada 10 dias (E10D)'
	String get e10d => 'A cada 10 dias (E10D)';

	/// pt: 'A cada 14 dias (E14D)'
	String get e14d => 'A cada 14 dias (E14D)';
}

// Path: cyclePlanner.categories
class Translations$cyclePlanner$categories$pt {
	Translations$cyclePlanner$categories$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Testosteronas (base)'
	String get testosterone => 'Testosteronas (base)';

	/// pt: 'Derivados de DHT (injetáveis)'
	String get dht => 'Derivados de DHT (injetáveis)';

	/// pt: 'Derivados de testosterona'
	String get testosteroneDerivatives => 'Derivados de testosterona';

	/// pt: '19-Nors (nandrolona e trembolona)'
	String get nor19 => '19-Nors (nandrolona e trembolona)';

	/// pt: 'Orais (17-aa e DHT)'
	String get orals => 'Orais (17-aa e DHT)';

	/// pt: 'GH e peptídeos'
	String get peptides => 'GH e peptídeos';
}

// Path: cyclePlanner.actions
class Translations$cyclePlanner$actions$pt {
	Translations$cyclePlanner$actions$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Calcular e simular ciclo'
	String get simulate => 'Calcular e simular ciclo';

	/// pt: 'Limpar'
	String get clear => 'Limpar';

	/// pt: 'Salvar'
	String get save => 'Salvar';

	/// pt: 'Planos salvos'
	String get savedPlans => 'Planos salvos';

	/// pt: 'Cancelar'
	String get cancel => 'Cancelar';

	/// pt: 'Confirmar'
	String get confirm => 'Confirmar';

	/// pt: 'Excluir'
	String get delete => 'Excluir';

	/// pt: 'Tentar novamente'
	String get retry => 'Tentar novamente';
}

// Path: cyclePlanner.dialogs
class Translations$cyclePlanner$dialogs$pt {
	Translations$cyclePlanner$dialogs$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Limpar planejamento?'
	String get clearTitle => 'Limpar planejamento?';

	/// pt: 'Todos os compostos e o resultado atual serão descartados. Planos já salvos não são afetados.'
	String get clearMessage => 'Todos os compostos e o resultado atual serão descartados. Planos já salvos não são afetados.';

	/// pt: 'Excluir planejamento?'
	String get deleteTitle => 'Excluir planejamento?';

	/// pt: 'O plano "${name}" será excluído permanentemente. Esta ação não pode ser desfeita.'
	String deleteMessage({required Object name}) => 'O plano "${name}" será excluído permanentemente. Esta ação não pode ser desfeita.';

	/// pt: 'Salvar planejamento'
	String get saveTitle => 'Salvar planejamento';

	/// pt: 'Nome do plano'
	String get planName => 'Nome do plano';
}

// Path: cyclePlanner.plans
class Translations$cyclePlanner$plans$pt {
	Translations$cyclePlanner$plans$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Planos salvos'
	String get title => 'Planos salvos';

	/// pt: 'Você ainda não salvou nenhum planejamento.'
	String get empty => 'Você ainda não salvou nenhum planejamento.';

	/// pt: 'Plano sem nome'
	String get untitled => 'Plano sem nome';

	/// pt: '${count} compostos'
	String itemsCount({required Object count}) => '${count} compostos';

	/// pt: 'Planejamento salvo.'
	String get saved => 'Planejamento salvo.';

	/// pt: 'Planejamento excluído.'
	String get deleted => 'Planejamento excluído.';

	/// pt: 'Planejamento carregado. Toque em calcular para simular.'
	String get loaded => 'Planejamento carregado. Toque em calcular para simular.';
}

// Path: cyclePlanner.validation
class Translations$cyclePlanner$validation$pt {
	Translations$cyclePlanner$validation$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Obrigatório'
	String get requiredField => 'Obrigatório';

	/// pt: 'Informe um número maior que zero'
	String get positiveNumber => 'Informe um número maior que zero';

	/// pt: 'Informe um número inteiro (mín. 1)'
	String get integer => 'Informe um número inteiro (mín. 1)';

	/// pt: 'A semana final deve ser ≥ inicial'
	String get endBeforeStart => 'A semana final deve ser ≥ inicial';

	/// pt: 'Peso entre 30 e 300 kg'
	String get weightRange => 'Peso entre 30 e 300 kg';

	/// pt: 'Nenhum composto válido para simular. Revise doses e semanas.'
	String get noValidItems => 'Nenhum composto válido para simular. Revise doses e semanas.';

	/// pt: 'Corrija os campos destacados antes de simular.'
	String get fixErrors => 'Corrija os campos destacados antes de simular.';
}

// Path: cyclePlanner.errors
class Translations$cyclePlanner$errors$pt {
	Translations$cyclePlanner$errors$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Ocorreu um erro inesperado.'
	String get generic => 'Ocorreu um erro inesperado.';

	/// pt: 'Não foi possível carregar o catálogo de compostos.'
	String get loadCatalog => 'Não foi possível carregar o catálogo de compostos.';

	/// pt: 'Entre na sua conta para salvar ou carregar planejamentos.'
	String get notAuthenticated => 'Entre na sua conta para salvar ou carregar planejamentos.';

	/// pt: 'Não foi possível salvar o planejamento.'
	String get saveFailed => 'Não foi possível salvar o planejamento.';

	/// pt: 'Não foi possível carregar os planejamentos.'
	String get loadFailed => 'Não foi possível carregar os planejamentos.';

	/// pt: 'Não foi possível excluir o planejamento.'
	String get deleteFailed => 'Não foi possível excluir o planejamento.';
}

// Path: cyclePlanner.emptyResult
class Translations$cyclePlanner$emptyResult$pt {
	Translations$cyclePlanner$emptyResult$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Pronto para simular seu protocolo'
	String get title => 'Pronto para simular seu protocolo';

	/// pt: 'Selecione sexo, via de aplicação e peso, escolha um ciclo sugerido ou monte seu stack e toque em "Calcular e simular ciclo" para gerar a curva farmacocinética, a oscilação pico-vale e os alertas.'
	String get body => 'Selecione sexo, via de aplicação e peso, escolha um ciclo sugerido ou monte seu stack e toque em "Calcular e simular ciclo" para gerar a curva farmacocinética, a oscilação pico-vale e os alertas.';

	/// pt: 'Os parâmetros mudaram desde o último cálculo. Toque em calcular para atualizar.'
	String get stale => 'Os parâmetros mudaram desde o último cálculo. Toque em calcular para atualizar.';
}

// Path: cyclePlanner.summary
class Translations$cyclePlanner$summary$pt {
	Translations$cyclePlanner$summary$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Resumo do ciclo'
	String get title => 'Resumo do ciclo';

	/// pt: 'Perfil / via'
	String get profileRoute => 'Perfil / via';

	/// pt: '${sex} (${weight} kg) — ${route}'
	String profileRouteValue({required Object sex, required Object weight, required Object route}) => '${sex} (${weight} kg) — ${route}';

	/// pt: 'Início / término'
	String get period => 'Início / término';

	/// pt: '${start} até ${end}'
	String periodValue({required Object start, required Object end}) => '${start} até ${end}';

	/// pt: 'Dose semanal total (pico)'
	String get peakWeeklyDose => 'Dose semanal total (pico)';

	/// pt: '${mg} mg (${perKg} mg/kg)'
	String peakWeeklyDoseValue({required Object mg, required Object perKg}) => '${mg} mg (${perKg} mg/kg)';

	/// pt: 'Oscilação pico-vale'
	String get oscillation => 'Oscilação pico-vale';

	/// pt: '± ${pct}%'
	String oscillationValue({required Object pct}) => '± ${pct}%';

	/// pt: 'Total de aplicações'
	String get totalApplications => 'Total de aplicações';

	/// pt: '${injections} injeções / ${orals} doses orais (${total} no total)'
	String totalApplicationsValue({required Object injections, required Object orals, required Object total}) => '${injections} injeções / ${orals} doses orais (${total} no total)';

	/// pt: 'Maior meia-vida'
	String get longestHalfLife => 'Maior meia-vida';

	/// pt: '${name} (${days} dias)'
	String longestHalfLifeValue({required Object name, required Object days}) => '${name} (${days} dias)';

	/// pt: '${name} (${days} dias • SC estendida)'
	String longestHalfLifeScValue({required Object name, required Object days}) => '${name} (${days} dias • SC estendida)';

	/// pt: 'Início estimado da TPC'
	String get tpcStart => 'Início estimado da TPC';

	/// pt: 'Não aplicável (sem supressão hormonal)'
	String get tpcNotApplicable => 'Não aplicável (sem supressão hormonal)';

	/// pt: 'Pós-ciclo / retorno HPO (~${date})'
	String postCycleHpo({required Object date}) => 'Pós-ciclo / retorno HPO (~${date})';

	/// pt: 'Índice de supressão / fígado oral'
	String get indexes => 'Índice de supressão / fígado oral';

	/// pt: 'HPT: ${suppression} | Estresse hepático: ${liver}'
	String indexesValue({required Object suppression, required Object liver}) => 'HPT: ${suppression} | Estresse hepático: ${liver}';

	/// pt: 'Pico de exposição modelada'
	String get peakExposure => 'Pico de exposição modelada';

	/// pt: '${mg} mg ativos estimados'
	String peakExposureValue({required Object mg}) => '${mg} mg ativos estimados';
}

// Path: cyclePlanner.risk
class Translations$cyclePlanner$risk$pt {
	Translations$cyclePlanner$risk$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Nível heurístico de risco e alertas'
	String get title => 'Nível heurístico de risco e alertas';

	/// pt: '${level} — ${score}/100'
	String scoreLabel({required Object level, required Object score}) => '${level} — ${score}/100';

	/// pt: 'Pontuação heurística de triagem educativa; exames de sangue (hemograma, perfil lipídico, enzimas hepáticas, E2, prolactina) e pressão arterial têm peso clínico superior.'
	String get disclaimer => 'Pontuação heurística de triagem educativa; exames de sangue (hemograma, perfil lipídico, enzimas hepáticas, E2, prolactina) e pressão arterial têm peso clínico superior.';

	/// pt: 'Alertas heurísticos'
	String get alertsTitle => 'Alertas heurísticos';

	late final Translations$cyclePlanner$risk$levels$pt levels = Translations$cyclePlanner$risk$levels$pt.internal(_root);
	late final Translations$cyclePlanner$risk$severity$pt severity = Translations$cyclePlanner$risk$severity$pt.internal(_root);
	late final Translations$cyclePlanner$risk$bars$pt bars = Translations$cyclePlanner$risk$bars$pt.internal(_root);
	late final Translations$cyclePlanner$risk$arom$pt arom = Translations$cyclePlanner$risk$arom$pt.internal(_root);
	late final Translations$cyclePlanner$risk$fertility$pt fertility = Translations$cyclePlanner$risk$fertility$pt.internal(_root);
}

// Path: cyclePlanner.flags
class Translations$cyclePlanner$flags$pt {
	Translations$cyclePlanner$flags$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$cyclePlanner$flags$femaleContraindicated$pt femaleContraindicated = Translations$cyclePlanner$flags$femaleContraindicated$pt.internal(_root);
	late final Translations$cyclePlanner$flags$femaleStanozolol$pt femaleStanozolol = Translations$cyclePlanner$flags$femaleStanozolol$pt.internal(_root);
	late final Translations$cyclePlanner$flags$femaleStack$pt femaleStack = Translations$cyclePlanner$flags$femaleStack$pt.internal(_root);
	late final Translations$cyclePlanner$flags$femaleLongDuration$pt femaleLongDuration = Translations$cyclePlanner$flags$femaleLongDuration$pt.internal(_root);
	late final Translations$cyclePlanner$flags$noTestosteroneBase$pt noTestosteroneBase = Translations$cyclePlanner$flags$noTestosteroneBase$pt.internal(_root);
	late final Translations$cyclePlanner$flags$double19Nor$pt double19Nor = Translations$cyclePlanner$flags$double19Nor$pt.internal(_root);
	late final Translations$cyclePlanner$flags$scHighVolume$pt scHighVolume = Translations$cyclePlanner$flags$scHighVolume$pt.internal(_root);
	late final Translations$cyclePlanner$flags$scActive$pt scActive = Translations$cyclePlanner$flags$scActive$pt.internal(_root);
	late final Translations$cyclePlanner$flags$has19Nor$pt has19Nor = Translations$cyclePlanner$flags$has19Nor$pt.internal(_root);
	late final Translations$cyclePlanner$flags$stackedOrals$pt stackedOrals = Translations$cyclePlanner$flags$stackedOrals$pt.internal(_root);
	late final Translations$cyclePlanner$flags$prolongedOral$pt prolongedOral = Translations$cyclePlanner$flags$prolongedOral$pt.internal(_root);
	late final Translations$cyclePlanner$flags$aromHigh$pt aromHigh = Translations$cyclePlanner$flags$aromHigh$pt.internal(_root);
	late final Translations$cyclePlanner$flags$aromMedium$pt aromMedium = Translations$cyclePlanner$flags$aromMedium$pt.internal(_root);
	late final Translations$cyclePlanner$flags$e2Suppression$pt e2Suppression = Translations$cyclePlanner$flags$e2Suppression$pt.internal(_root);
	late final Translations$cyclePlanner$flags$hptSuppressionFemale$pt hptSuppressionFemale = Translations$cyclePlanner$flags$hptSuppressionFemale$pt.internal(_root);
	late final Translations$cyclePlanner$flags$hptSuppressionMale$pt hptSuppressionMale = Translations$cyclePlanner$flags$hptSuppressionMale$pt.internal(_root);
	late final Translations$cyclePlanner$flags$highWeeklyLoad$pt highWeeklyLoad = Translations$cyclePlanner$flags$highWeeklyLoad$pt.internal(_root);
	late final Translations$cyclePlanner$flags$ultraLongHalfLife$pt ultraLongHalfLife = Translations$cyclePlanner$flags$ultraLongHalfLife$pt.internal(_root);
	late final Translations$cyclePlanner$flags$conservative$pt conservative = Translations$cyclePlanner$flags$conservative$pt.internal(_root);
}

// Path: cyclePlanner.charts
class Translations$cyclePlanner$charts$pt {
	Translations$cyclePlanner$charts$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Gráfico de exposição relativa'
	String get exposureTitle => 'Gráfico de exposição relativa';

	/// pt: 'Toque no gráfico para ver os valores. Toque na legenda para mostrar/ocultar curvas.'
	String get exposureHint => 'Toque no gráfico para ver os valores. Toque na legenda para mostrar/ocultar curvas.';

	/// pt: 'Semanas'
	String get weeks => 'Semanas';

	/// pt: 'Exposição relativa (mg modelados)'
	String get exposureAxis => 'Exposição relativa (mg modelados)';

	/// pt: 'Fim do ciclo'
	String get endOfCycle => 'Fim do ciclo';

	/// pt: 'Início TPC'
	String get tpcStart => 'Início TPC';

	/// pt: 'Zoom (semanas ${from}–${to})'
	String zoom({required Object from, required Object to}) => 'Zoom (semanas ${from}–${to})';

	/// pt: 'Restaurar zoom'
	String get resetZoom => 'Restaurar zoom';

	/// pt: 'Exposição total empilhada'
	String get totalStacked => 'Exposição total empilhada';

	/// pt: 'pico ${mg} mg'
	String peakMg({required Object mg}) => 'pico ${mg} mg';

	/// pt: 'Estimativa de testosterona total no exame de sangue (ng/dL)'
	String get serumTitle => 'Estimativa de testosterona total no exame de sangue (ng/dL)';

	/// pt: 'Testosterona total estimada (ng/dL)'
	String get serumAxis => 'Testosterona total estimada (ng/dL)';

	/// pt: 'A estimativa sérica só é exibida quando o ciclo inclui uma base de testosterona.'
	String get serumNoBase => 'A estimativa sérica só é exibida quando o ciclo inclui uma base de testosterona.';

	/// pt: 'Sensibilidade individual'
	String get sensitivityTitle => 'Sensibilidade individual';

	/// pt: 'Ajuste em passos de 10% para calibrar a curva com seus exames reais (−50% menos sensível … +50% mais sensível).'
	String get sensitivityHelp => 'Ajuste em passos de 10% para calibrar a curva com seus exames reais (−50% menos sensível … +50% mais sensível).';

	/// pt: '${pct}%'
	String sensitivityValue({required Object pct}) => '${pct}%';

	/// pt: 'Testosterona real (LC-MS/MS)'
	String get lcms => 'Testosterona real (LC-MS/MS)';

	/// pt: 'Imunoensaio / ECLIA (exame comum)'
	String get immunoassay => 'Imunoensaio / ECLIA (exame comum)';

	/// pt: 'Sem reação cruzada relevante neste protocolo'
	String get noCrossReactivity => 'Sem reação cruzada relevante neste protocolo';

	/// pt: 'Reação cruzada: +${pct}% na média (${names})'
	String crossReactivity({required Object pct, required Object names}) => 'Reação cruzada: +${pct}% na média (${names})';

	/// pt: 'Pico'
	String get peak => 'Pico';

	/// pt: 'Média estável'
	String get stableAverage => 'Média estável';

	/// pt: 'Vale'
	String get trough => 'Vale';

	/// pt: 'Faixa fisiológica (300–900 ng/dL)'
	String get physiologicalRange => 'Faixa fisiológica (300–900 ng/dL)';

	/// pt: 'Variabilidade individual (±20%)'
	String get variability => 'Variabilidade individual (±20%)';

	late final Translations$cyclePlanner$charts$crossLevel$pt crossLevel = Translations$cyclePlanner$charts$crossLevel$pt.internal(_root);
}

// Path: cyclePlanner.runs
class Translations$cyclePlanner$runs$pt {
	Translations$cyclePlanner$runs$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Resumo por composto'
	String get title => 'Resumo por composto';

	/// pt: 'Dose semanal'
	String get weeklyDose => 'Dose semanal';

	/// pt: 'Total no ciclo'
	String get totalDose => 'Total no ciclo';

	/// pt: 'Aplicações'
	String get applications => 'Aplicações';

	/// pt: 'Meia-vida efetiva'
	String get halfLife => 'Meia-vida efetiva';

	/// pt: 'Período'
	String get period => 'Período';

	/// pt: 'Sem. ${start} a ${end}'
	String periodValue({required Object start, required Object end}) => 'Sem. ${start} a ${end}';
}

// Path: cyclePlanner.objectives.trt
class Translations$cyclePlanner$objectives$trt$pt {
	Translations$cyclePlanner$objectives$trt$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'TRT / Reposição'
	String get label => 'TRT / Reposição';

	/// pt: 'Estabilidade hormonal contínua'
	String get desc => 'Estabilidade hormonal contínua';
}

// Path: cyclePlanner.objectives.bulking
class Translations$cyclePlanner$objectives$bulking$pt {
	Translations$cyclePlanner$objectives$bulking$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Bulking / Volume'
	String get label => 'Bulking / Volume';

	/// pt: 'Hipertrofia e ganho de massa'
	String get desc => 'Hipertrofia e ganho de massa';
}

// Path: cyclePlanner.objectives.cutting
class Translations$cyclePlanner$objectives$cutting$pt {
	Translations$cyclePlanner$objectives$cutting$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Cutting / Definição'
	String get label => 'Cutting / Definição';

	/// pt: 'Preservação magra e definição'
	String get desc => 'Preservação magra e definição';
}

// Path: cyclePlanner.objectives.cruising
class Translations$cyclePlanner$objectives$cruising$pt {
	Translations$cyclePlanner$objectives$cruising$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Cruising / Ponte'
	String get label => 'Cruising / Ponte';

	/// pt: 'Manutenção e recuperação de exames'
	String get desc => 'Manutenção e recuperação de exames';
}

// Path: cyclePlanner.risk.levels
class Translations$cyclePlanner$risk$levels$pt {
	Translations$cyclePlanner$risk$levels$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Baixo'
	String get low => 'Baixo';

	/// pt: 'Moderado'
	String get moderate => 'Moderado';

	/// pt: 'Alto'
	String get high => 'Alto';

	/// pt: 'Muito alto'
	String get veryHigh => 'Muito alto';
}

// Path: cyclePlanner.risk.severity
class Translations$cyclePlanner$risk$severity$pt {
	Translations$cyclePlanner$risk$severity$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Crítico'
	String get critical => 'Crítico';

	/// pt: 'Alto'
	String get high => 'Alto';

	/// pt: 'Atenção'
	String get medium => 'Atenção';

	/// pt: 'Info'
	String get low => 'Info';
}

// Path: cyclePlanner.risk.bars
class Translations$cyclePlanner$risk$bars$pt {
	Translations$cyclePlanner$risk$bars$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Supressão HPT (índice ${value})'
	String suppression({required Object value}) => 'Supressão HPT (índice ${value})';

	/// pt: 'Sobrecarga hepática (${value})'
	String liver({required Object value}) => 'Sobrecarga hepática (${value})';

	/// pt: 'Aromatização (${label})'
	String aromatization({required Object label}) => 'Aromatização (${label})';

	/// pt: 'Complexidade (1 composto)'
	String get complexityOne => 'Complexidade (1 composto)';

	/// pt: 'Complexidade (${count} compostos)'
	String complexityMany({required Object count}) => 'Complexidade (${count} compostos)';

	/// pt: 'Fertilidade (${label})'
	String fertility({required Object label}) => 'Fertilidade (${label})';
}

// Path: cyclePlanner.risk.arom
class Translations$cyclePlanner$risk$arom$pt {
	Translations$cyclePlanner$risk$arom$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Nula (não aromatiza)'
	String get none => 'Nula (não aromatiza)';

	/// pt: 'Risco de E2 baixo (antiestrogênico)'
	String get lowE2 => 'Risco de E2 baixo (antiestrogênico)';

	/// pt: 'Muito baixa (modulada por DHT)'
	String get veryLow => 'Muito baixa (modulada por DHT)';

	/// pt: 'Leve'
	String get mild => 'Leve';

	/// pt: 'Moderada / intermediária'
	String get moderate => 'Moderada / intermediária';

	/// pt: 'Alta'
	String get high => 'Alta';

	/// pt: 'Muito alta'
	String get veryHigh => 'Muito alta';
}

// Path: cyclePlanner.risk.fertility
class Translations$cyclePlanner$risk$fertility$pt {
	Translations$cyclePlanner$risk$fertility$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Sem impacto gonadal'
	String get none => 'Sem impacto gonadal';

	/// pt: 'Severo — ${count} compostos 19-Nor'
	String severe({required Object count}) => 'Severo — ${count} compostos 19-Nor';

	/// pt: 'Alto — 19-Nor presente (${name})'
	String high19Nor({required Object name}) => 'Alto — 19-Nor presente (${name})';

	/// pt: 'Moderado-alto (supressão de LH/FSH e espermatogênese)'
	String get modHighMale => 'Moderado-alto (supressão de LH/FSH e espermatogênese)';

	/// pt: 'Moderado-alto (supressão HPO / ovulação)'
	String get modHighFemale => 'Moderado-alto (supressão HPO / ovulação)';

	/// pt: 'Moderado (queda de LH/FSH — acompanhar o eixo)'
	String get modMale => 'Moderado (queda de LH/FSH — acompanhar o eixo)';

	/// pt: 'Moderado (alteração do ciclo menstrual)'
	String get modFemale => 'Moderado (alteração do ciclo menstrual)';

	/// pt: 'Leve a moderado (supressão parcial)'
	String get mild => 'Leve a moderado (supressão parcial)';
}

// Path: cyclePlanner.flags.femaleContraindicated
class Translations$cyclePlanner$flags$femaleContraindicated$pt {
	Translations$cyclePlanner$flags$femaleContraindicated$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Substância contraindicada para mulheres (${names})'
	String title({required Object names}) => 'Substância contraindicada para mulheres (${names})';

	/// pt: 'Conforme a documentação clínica (Guia Feminino), testosterona injetável, trembolona, Dianabol, Hemogenin e Superdrol causam virilização severa e potencialmente irreversível (engrossamento da voz, clitoromegalia, pelos faciais). Evite totalmente.'
	String get desc => 'Conforme a documentação clínica (Guia Feminino), testosterona injetável, trembolona, Dianabol, Hemogenin e Superdrol causam virilização severa e potencialmente irreversível (engrossamento da voz, clitoromegalia, pelos faciais). Evite totalmente.';
}

// Path: cyclePlanner.flags.femaleStanozolol
class Translations$cyclePlanner$flags$femaleStanozolol$pt {
	Translations$cyclePlanner$flags$femaleStanozolol$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Stanozolol em mulheres — alto risco de virilização'
	String get title => 'Stanozolol em mulheres — alto risco de virilização';

	/// pt: 'O Stanozolol apresenta alta taxa de virilização acumulativa, agressividade lipídica e ressecamento articular. É fortemente desaconselhado para o público feminino.'
	String get desc => 'O Stanozolol apresenta alta taxa de virilização acumulativa, agressividade lipídica e ressecamento articular. É fortemente desaconselhado para o público feminino.';
}

// Path: cyclePlanner.flags.femaleStack
class Translations$cyclePlanner$flags$femaleStack$pt {
	Translations$cyclePlanner$flags$femaleStack$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Empilhamento de ${count} substâncias em protocolo feminino'
	String title({required Object count}) => 'Empilhamento de ${count} substâncias em protocolo feminino';

	/// pt: 'Regra de segurança feminina: nunca misture EAAs. Use apenas 1 substância por vez, em doses baixas e ciclos curtos (6–8 semanas), para identificar sinais precoces de virilização.'
	String get desc => 'Regra de segurança feminina: nunca misture EAAs. Use apenas 1 substância por vez, em doses baixas e ciclos curtos (6–8 semanas), para identificar sinais precoces de virilização.';
}

// Path: cyclePlanner.flags.femaleLongDuration
class Translations$cyclePlanner$flags$femaleLongDuration$pt {
	Translations$cyclePlanner$flags$femaleLongDuration$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Duração prolongada para mulheres (${weeks} semanas)'
	String title({required Object weeks}) => 'Duração prolongada para mulheres (${weeks} semanas)';

	/// pt: 'Ciclos femininos costumam ser limitados a 6–8 semanas (máx. 10 em intermediárias) para reduzir a virilização acumulativa e facilitar o retorno do eixo HPO e da menstruação.'
	String get desc => 'Ciclos femininos costumam ser limitados a 6–8 semanas (máx. 10 em intermediárias) para reduzir a virilização acumulativa e facilitar o retorno do eixo HPO e da menstruação.';
}

// Path: cyclePlanner.flags.noTestosteroneBase
class Translations$cyclePlanner$flags$noTestosteroneBase$pt {
	Translations$cyclePlanner$flags$noTestosteroneBase$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Ausência de base de testosterona'
	String get title => 'Ausência de base de testosterona';

	/// pt: 'O protocolo masculino inclui compostos supressivos sem uma base de testosterona. Isso costuma derrubar o estradiol (E2) e o DHT, causando queda de libido, fadiga e ressecamento articular.'
	String get desc => 'O protocolo masculino inclui compostos supressivos sem uma base de testosterona. Isso costuma derrubar o estradiol (E2) e o DHT, causando queda de libido, fadiga e ressecamento articular.';
}

// Path: cyclePlanner.flags.double19Nor
class Translations$cyclePlanner$flags$double19Nor$pt {
	Translations$cyclePlanner$flags$double19Nor$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Combinação de dois 19-Nor (trembolona + nandrolona)'
	String get title => 'Combinação de dois 19-Nor (trembolona + nandrolona)';

	/// pt: 'Misturar trembolona com Deca/NPP amplifica fortemente a elevação de prolactina, a atividade progestogênica, a supressão severa do eixo e os colaterais psicológicos/sexuais.'
	String get desc => 'Misturar trembolona com Deca/NPP amplifica fortemente a elevação de prolactina, a atividade progestogênica, a supressão severa do eixo e os colaterais psicológicos/sexuais.';
}

// Path: cyclePlanner.flags.scHighVolume
class Translations$cyclePlanner$flags$scHighVolume$pt {
	Translations$cyclePlanner$flags$scHighVolume$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Aplicação subcutânea (SC) com volume elevado — atenção a nódulos'
	String get title => 'Aplicação subcutânea (SC) com volume elevado — atenção a nódulos';

	/// pt: 'A via SC desacelera a absorção e reduz picos/vales, porém volumes oleosos altos (>0,5–1 mL por ponto) no subcutâneo aumentam o risco de granulomas/nódulos oleosos. Considere fracionar em microdoses ou aplicar IM (90°) para volumes maiores.'
	String get desc => 'A via SC desacelera a absorção e reduz picos/vales, porém volumes oleosos altos (>0,5–1 mL por ponto) no subcutâneo aumentam o risco de granulomas/nódulos oleosos. Considere fracionar em microdoses ou aplicar IM (90°) para volumes maiores.';
}

// Path: cyclePlanner.flags.scActive
class Translations$cyclePlanner$flags$scActive$pt {
	Translations$cyclePlanner$flags$scActive$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Aplicação subcutânea (SC) ativa — liberação mais lenta e estável'
	String get title => 'Aplicação subcutânea (SC) ativa — liberação mais lenta e estável';

	/// pt: 'A via SC prolonga a meia-vida aparente (~+22%), suaviza oscilações pico-vale e reduz picos agudos de aromatização. Ideal para microdoses de até 0,5 mL por ponto.'
	String get desc => 'A via SC prolonga a meia-vida aparente (~+22%), suaviza oscilações pico-vale e reduz picos agudos de aromatização. Ideal para microdoses de até 0,5 mL por ponto.';
}

// Path: cyclePlanner.flags.has19Nor
class Translations$cyclePlanner$flags$has19Nor$pt {
	Translations$cyclePlanner$flags$has19Nor$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Presença de composto 19-Nor (prolactina e fertilidade)'
	String get title => 'Presença de composto 19-Nor (prolactina e fertilidade)';

	/// pt: 'Você incluiu ${names}. Metabólitos 19-Nor causam supressão prolongada do eixo HPT/fertilidade e podem elevar a prolactina — monitore exames e considere HCG/acompanhamento médico se planejar TPC.'
	String desc({required Object names}) => 'Você incluiu ${names}. Metabólitos 19-Nor causam supressão prolongada do eixo HPT/fertilidade e podem elevar a prolactina — monitore exames e considere HCG/acompanhamento médico se planejar TPC.';
}

// Path: cyclePlanner.flags.stackedOrals
class Translations$cyclePlanner$flags$stackedOrals$pt {
	Translations$cyclePlanner$flags$stackedOrals$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Empilhamento simultâneo de orais 17-aa'
	String get title => 'Empilhamento simultâneo de orais 17-aa';

	/// pt: 'Foram detectados ${count} compostos hepatotóxicos (17-aa) usados ao mesmo tempo. Isso multiplica o estresse hepático (TGO/TGP/GGT) e piora o colesterol (HDL/LDL).'
	String desc({required Object count}) => 'Foram detectados ${count} compostos hepatotóxicos (17-aa) usados ao mesmo tempo. Isso multiplica o estresse hepático (TGO/TGP/GGT) e piora o colesterol (HDL/LDL).';
}

// Path: cyclePlanner.flags.prolongedOral
class Translations$cyclePlanner$flags$prolongedOral$pt {
	Translations$cyclePlanner$flags$prolongedOral$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Uso prolongado de hepatotóxico (${weeks} semanas)'
	String title({required Object weeks}) => 'Uso prolongado de hepatotóxico (${weeks} semanas)';

	/// pt: 'Compostos 17-alfa-alquilados costumam ser limitados a 4–6 semanas para reduzir o risco de colestase e elevação acentuada de enzimas hepáticas.'
	String get desc => 'Compostos 17-alfa-alquilados costumam ser limitados a 4–6 semanas para reduzir o risco de colestase e elevação acentuada de enzimas hepáticas.';
}

// Path: cyclePlanner.flags.aromHigh
class Translations$cyclePlanner$flags$aromHigh$pt {
	Translations$cyclePlanner$flags$aromHigh$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Aromatização ${label} (risco estrogênico elevado)'
	String title({required Object label}) => 'Aromatização ${label} (risco estrogênico elevado)';

	/// pt: 'A combinação de doses aromatizantes eleva fortemente a probabilidade de estradiol (E2) alto, retenção hídrica, hipertensão e sensibilidade mamilar/ginecomastia. Monitore o E2 laboratorialmente antes de considerar ajuste de dose ou IA.'
	String get desc => 'A combinação de doses aromatizantes eleva fortemente a probabilidade de estradiol (E2) alto, retenção hídrica, hipertensão e sensibilidade mamilar/ginecomastia. Monitore o E2 laboratorialmente antes de considerar ajuste de dose ou IA.';
}

// Path: cyclePlanner.flags.aromMedium
class Translations$cyclePlanner$flags$aromMedium$pt {
	Translations$cyclePlanner$flags$aromMedium$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Aromatização ${label} — monitorar estradiol (E2)'
	String title({required Object label}) => 'Aromatização ${label} — monitorar estradiol (E2)';

	/// pt: 'Nesta faixa de dose (${dose} mg/sem), ocorre conversão relevante para estradiol (E2).'
	String desc({required Object dose}) => 'Nesta faixa de dose (${dose} mg/sem), ocorre conversão relevante para estradiol (E2).';

	/// pt: 'Aplicações 1x/semana IM geram picos maiores que aumentam a aromatização — fracionar em 2x/sem ou usar a via SC ajuda a estabilizar o E2.'
	String get hint => 'Aplicações 1x/semana IM geram picos maiores que aumentam a aromatização — fracionar em 2x/sem ou usar a via SC ajuda a estabilizar o E2.';

	/// pt: 'Acompanhe o E2 em exames (relação T/E2 saudável entre 10:1 e 20:1) e os sinais clínicos.'
	String get descEnd => 'Acompanhe o E2 em exames (relação T/E2 saudável entre 10:1 e 20:1) e os sinais clínicos.';
}

// Path: cyclePlanner.flags.e2Suppression
class Translations$cyclePlanner$flags$e2Suppression$pt {
	Translations$cyclePlanner$flags$e2Suppression$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Possível supressão excessiva de estradiol (E2)'
	String get title => 'Possível supressão excessiva de estradiol (E2)';

	/// pt: 'A proporção de derivados de DHT com efeito antiestrogênico (ex.: Primobolan/Masteron) frente à testosterona pode reduzir demais o E2, causando dor articular e baixa libido.'
	String get desc => 'A proporção de derivados de DHT com efeito antiestrogênico (ex.: Primobolan/Masteron) frente à testosterona pode reduzir demais o E2, causando dor articular e baixa libido.';
}

// Path: cyclePlanner.flags.hptSuppressionFemale
class Translations$cyclePlanner$flags$hptSuppressionFemale$pt {
	Translations$cyclePlanner$flags$hptSuppressionFemale$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Supressão do eixo HPO e impacto no ciclo menstrual'
	String get title => 'Supressão do eixo HPO e impacto no ciclo menstrual';

	/// pt: 'O uso de andrógenos exógenos inibe o eixo HPO (LH/FSH/estradiol), podendo atrasar ou interromper a menstruação. Programe pausa de 2–3 meses pós-ciclo e exames hormonais.'
	String get desc => 'O uso de andrógenos exógenos inibe o eixo HPO (LH/FSH/estradiol), podendo atrasar ou interromper a menstruação. Programe pausa de 2–3 meses pós-ciclo e exames hormonais.';
}

// Path: cyclePlanner.flags.hptSuppressionMale
class Translations$cyclePlanner$flags$hptSuppressionMale$pt {
	Translations$cyclePlanner$flags$hptSuppressionMale$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Supressão do eixo HPT e impacto na fertilidade (espermatogênese)'
	String get title => 'Supressão do eixo HPT e impacto na fertilidade (espermatogênese)';

	/// pt: 'Mesmo sem 19-Nors, a administração exógena de testosterona/EAAs zera LH e FSH, reduzindo a produção intratesticular e a contagem espermática (60–90% dos casos em 8–12 sem). Se deseja preservar a fertilidade, discuta HCG com seu médico e planeje a TPC ao término.'
	String get desc => 'Mesmo sem 19-Nors, a administração exógena de testosterona/EAAs zera LH e FSH, reduzindo a produção intratesticular e a contagem espermática (60–90% dos casos em 8–12 sem). Se deseja preservar a fertilidade, discuta HCG com seu médico e planeje a TPC ao término.';
}

// Path: cyclePlanner.flags.highWeeklyLoad
class Translations$cyclePlanner$flags$highWeeklyLoad$pt {
	Translations$cyclePlanner$flags$highWeeklyLoad$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Carga semanal elevada (${dose} mg/sem — ${perKg} mg/kg)'
	String title({required Object dose, required Object perKg}) => 'Carga semanal elevada (${dose} mg/sem — ${perKg} mg/kg)';

	/// pt: 'Doses totais acima de 10 mg/kg/semana aumentam de forma significativa o risco cardiovascular (hematócrito, hipertensão, dislipidemia e remodelamento cardíaco).'
	String get desc => 'Doses totais acima de 10 mg/kg/semana aumentam de forma significativa o risco cardiovascular (hematócrito, hipertensão, dislipidemia e remodelamento cardíaco).';
}

// Path: cyclePlanner.flags.ultraLongHalfLife
class Translations$cyclePlanner$flags$ultraLongHalfLife$pt {
	Translations$cyclePlanner$flags$ultraLongHalfLife$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Éster de meia-vida ultralonga (${name}: ${days} dias)'
	String title({required Object name, required Object days}) => 'Éster de meia-vida ultralonga (${name}: ${days} dias)';

	/// pt: 'Compostos com meia-vida ≥ 12 dias demoram várias semanas para atingir estabilidade e para sair do organismo antes de iniciar uma TPC efetiva.'
	String get desc => 'Compostos com meia-vida ≥ 12 dias demoram várias semanas para atingir estabilidade e para sair do organismo antes de iniciar uma TPC efetiva.';
}

// Path: cyclePlanner.flags.conservative
class Translations$cyclePlanner$flags$conservative$pt {
	Translations$cyclePlanner$flags$conservative$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'Perfil heurístico relativamente conservador'
	String get title => 'Perfil heurístico relativamente conservador';

	/// pt: 'Nenhum alerta crítico de empilhamento extremo foi acionado. Ainda assim, exames laboratoriais periódicos e aferição de pressão arterial são indispensáveis.'
	String get desc => 'Nenhum alerta crítico de empilhamento extremo foi acionado. Ainda assim, exames laboratoriais periódicos e aferição de pressão arterial são indispensáveis.';
}

// Path: cyclePlanner.charts.crossLevel
class Translations$cyclePlanner$charts$crossLevel$pt {
	Translations$cyclePlanner$charts$crossLevel$pt.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// pt: 'muito alta'
	String get veryHigh => 'muito alta';

	/// pt: 'moderada'
	String get moderate => 'moderada';

	/// pt: 'leve'
	String get mild => 'leve';
}

/// The flat map containing all translations for locale <pt>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'notificacoes.titulo_injecao' => 'Dia de Injeção! 💉',
			'notificacoes.corpo_injecao' => ({required Object medicamento, required Object local}) => 'Hoje é dia de aplicar ${medicamento} (${local}).',
			'erros.sem_internet' => 'Verifique a sua ligação à internet e tente novamente.',
			'erros.falha_app' => 'Falha ao iniciar o aplicativo',
			'login.titulo' => 'Controle de Injetáveis',
			'login.email' => 'Email',
			'login.senha' => 'Palavra-passe',
			'login.entrar' => 'ENTRAR',
			'login.criar_conta' => 'CRIAR NOVA CONTA',
			'login.esqueci_senha' => 'Esqueci minha senha',
			'perfil.titulo' => 'Meu Perfil',
			'perfil.idioma' => 'Idioma / Language',
			'perfil.dados_biologicos' => 'Dados Biológicos',
			'perfil.descricao_biologicos' => 'Estas informações são essenciais para que o aplicativo cruze a sua idade, sexo biológico e peso, gerando painéis de exames clínicos precisos e totalmente seguros.',
			'perfil.nome' => 'Nome Completo',
			'perfil.peso' => 'Peso (kg)',
			'perfil.sexo' => 'Sexo Biológico',
			'perfil.data_nascimento' => 'Data de Nascimento (DD/MM/AAAA)',
			'perfil.btn_salvar' => 'SALVAR PERFIL',
			'perfil.msg_sucesso' => 'Perfil salvo com sucesso!',
			'perfil.msg_erro' => 'Erro ao salvar: ',
			'perfil.erro_sexo' => 'Por favor, selecione o sexo biológico.',
			'perfil.erro_data' => 'Digite uma data de nascimento válida (DD/MM/AAAA).',
			'guia.titulo' => 'Guia e Termos de Uso',
			'guia.aviso_scroll' => '⬇️ Role a tela até o final para habilitar o aceite.',
			'guia.texto_aceite' => 'Declaro que li as instruções, estou ciente dos riscos médicos e aceito os Termos de Responsabilidade e Isenção.',
			'guia.btn_aceitar' => 'ESTOU CIENTE E ACEITO',
			'guia.msg_sucesso' => 'Termos aceitos e registrados. Uso liberado!',
			'guia.msg_erro' => 'Erro ao registrar: ',
			'guia.tooltip_sair' => 'Sair do App',
			'dashboard.titulo' => 'Tratamento',
			'dashboard.resumo_clinico' => 'Resumo Clínico',
			'dashboard.proxima_aplicacao' => 'Próxima Aplicação',
			'dashboard.ultima_aplicacao' => 'Última Aplicação',
			'dashboard.gerir_medicamentos' => 'GERIR MEDICAMENTOS',
			'dashboard.nenhuma_aplicacao' => 'Nenhuma aplicação futura agendada.',
			'dashboard.nenhum_historico' => 'Nenhum histórico de aplicações.',
			'dashboard.peptidedb_subtitulo' => 'Base clínica de 117 compostos, misturas e assistente IA.',
			'setup.titulo' => 'Banco de Medicamentos',
			'setup.btn_novo' => 'NOVO',
			'setup.nenhum_medicamento' => 'Nenhum medicamento configurado.',
			'setup.simulador_titulo' => 'Simulador de Ciclos',
			'setup.simulador_subtitulo' => 'Planeie os seus protocolos e visualize a libertação no sangue.',
			'formulario.titulo_novo' => 'Novo Medicamento',
			'formulario.titulo_editar' => 'Editar Medicamento',
			'formulario.btn_atualizar' => 'ATUALIZAR MEDICAMENTO',
			'formulario.btn_guardar' => 'GUARDAR MEDICAMENTO',
			'formulario.btn_arquivar' => 'ENCERRAR TRATAMENTO (ARQUIVAR)',
			'formulario.campo_mix' => 'Mix Selecionado',
			'formulario.campo_medicamento' => 'Medicamento (Digitar)',
			'formulario.campo_catalogo' => 'Catálogo (Pesquisar...)',
			'formulario.btn_novo_catalogo' => 'NOVO',
			'formulario.btn_abrir_catalogo' => 'CATÁLOGO',
			'formulario.btn_criar_mix' => 'CRIAR MIX',
			'formulario.modo_mix_titulo' => 'MODO MIX ATIVADO',
			'formulario.modo_mix_editar' => 'Pode alterar o Intervalo, Seringa e Locais livremente. Para alterar as DOSES base, clique em DESMEMBRAR MIX.',
			'formulario.modo_mix_novo' => 'O Intervalo, Seringa e Região foram importados automaticamente.',
			'formulario.campo_intervalo' => 'Intervalo (dias)',
			'formulario.qtd_curto' => 'Qtd. Frascos',
			'formulario.vol_curto' => 'Vol. (mL)',
			'formulario.conc_curto' => 'Conc. (mg/mL)',
			'formulario.campo_dose_semanal' => 'Dose Semanal',
			'formulario.campo_unidade' => 'Unidade',
			'formulario.resultado_dose' => 'Dose Calculada por Aplicação:',
			'formulario.resultado_vazio' => 'Aguardando valores...',
			'formulario.campo_seringa' => 'Seringa (UI)',
			'formulario.campo_locais' => 'Locais do Rodízio',
			'formulario.campo_data' => 'Data de Início',
			'formulario.campo_hora' => 'Hora da Aplicação',
			'formulario.freq_intervalo' => 'Intervalo (Dias)',
			'formulario.freq_dias_semana' => 'Dias da Semana',
			'formulario.dias_semana."1"' => 'Seg',
			'formulario.dias_semana."2"' => 'Ter',
			'formulario.dias_semana."3"' => 'Qua',
			'formulario.dias_semana."4"' => 'Qui',
			'formulario.dias_semana."5"' => 'Sex',
			'formulario.dias_semana."6"' => 'Sáb',
			'formulario.dias_semana."7"' => 'Dom',
			'cronograma.titulo' => ({required Object nome}) => 'Cronograma: ${nome}',
			'cronograma.btn_gerar_novo' => 'GERAR NOVO CICLO',
			'cronograma.nenhum_gerado' => 'Nenhum cronograma gerado ainda.',
			'cronograma.btn_gerar' => 'GERAR CRONOGRAMA',
			'cronograma.info_seringa' => ({required Object seringa, required Object intervalo}) => 'Seringa: ${seringa} UI | Intervalo: ${intervalo} dias',
			'guia_conteudo.termos_titulo' => '⚖️ TERMOS DE RESPONSABILIDADE E PRIVACIDADE',
			'guia_conteudo.termos_texto' => 'Ao utilizar o Controle de Injetáveis, o usuário declara estar plenamente ciente de que:\n\n1. O usuário assume TOTAL e exclusiva responsabilidade pelas doses, misturas (Mix), saldos de frasco e protocolos gerados.\n2. A CodeVibe Studio NÃO se responsabiliza por erros de preenchimento ou cálculos equivocados gerados por dados incorretos.\n3. O "Painel de Exames", a "Evolução Clínica" (alertas, semáforo e gráficos), o "Diário de Pressão Arterial (MRPA)" (classificações SBC 2025 e médias), o "Planejador e Simulador de Ciclos", o módulo "PeptideDB BR" (catálogo e Misturas & Alertas) e o "Assistente Clínico IA" são ferramentas exclusivamente informativas, educacionais e matemáticas de apoio à análise. NÃO têm valor de diagnóstico, prescrição ou aconselhamento médico. Exames de imagem com radiação ou contraste iodado (como Angiotomografia) dependem exclusivamente de pedido médico e avaliação prévia de função renal e alergias.\n4. Privacidade (LGPD) e Uso de IA: Seus dados sensíveis de saúde (incluindo planejamentos de ciclo, exames, medidas e aferições de pressão) são armazenados de forma privada vinculados à sua conta, com isolamento individual de acesso (RLS) no Supabase, e não são vendidos ou compartilhados com terceiros. Ao utilizar o Assistente Clínico IA, apenas o texto da consulta é enviado de forma criptografada a servidores externos (Vercel e API Google Gemini) exclusivamente para geração da resposta. Embora o aplicativo mascare automaticamente CPFs, telefones e e-mails, é vedada a inserção de dados identificáveis de pacientes nas consultas. Você pode editar ou excluir seus registros e planejamentos a qualquer momento no aplicativo.\n5. Plano PRO e Assinaturas (Freemium): No Planejador e Simulador de Ciclos, o perfil, as sugestões, a simulação, a curva de exposição e o risco básico são gratuitos; recursos avançados — como estimativa de testosterona sérica, Mapa Corporal de Risco, Central Clínica (5 abas) e salvar/carregar planejamentos na nuvem — exigem assinatura PRO ou compra vitalícia. Cobranças, renovações automáticas, cancelamentos e reembolsos no Android são gerenciados exclusivamente pela Google Play Store conforme suas políticas.\n6. O usuário isenta os criadores de qualquer complicação clínica decorrente do uso desta ferramenta organizacional.\n7. Planejador e Simulador de Ciclos: As simulações farmacocinéticas (incluindo GLP-1/incretinas como Tirzepatida, Semaglutida e Retatrutida — composto investigacional em estudo clínico —, além de HGH e hCG), curvas de liberação pico-vale, escala pré-clínica Vida/Hershberger, estimativas de testosterona sérica (LC-MS/MS vs. ECLIA), índices heurísticos, Mapa Corporal de Risco e Central Clínica (fichas, exames, aplicações, TPC e riscos) têm caráter estritamente educativo e informativo, não substituindo avaliação médica nem exames laboratoriais.',
			'guia_conteudo.aviso_titulo' => '🚨 AVISO MÉDICO IMPORTANTE',
			'guia_conteudo.aviso_texto' => 'Este aplicativo é exclusivamente uma ferramenta de apoio logístico e matemático. ELE NÃO SUBSTITUI A ORIENTAÇÃO MÉDICA.\n\n• O aplicativo não receita, não prescreve e não recomenda tratamentos.\n• Diante de qualquer marcador alterado na Evolução Clínica ou média elevada no Diário de Pressão Arterial (MRPA), leve o relatório ao seu médico para avaliação.\n• Em caso de pressão muito elevada (ex.: ≥ 180×110 mmHg), dor no peito, falta de ar, dor extrema, febre, vermelhidão intensa ou qualquer mal-estar, PROCURE UMA EMERGÊNCIA HOSPITALAR IMEDIATAMENTE.\n• Nunca inicie, titule ou altere dosagens sem o conhecimento e autorização do seu profissional de saúde.',
			'guia_conteudo.higiene_titulo' => '🧼 HIGIENE E ASSEPSIA',
			'guia_conteudo.higiene_texto' => 'A falta de higiene pode causar infecções graves e abcessos. Siga rigorosamente:\n\n• Lave as mãos com água e sabão antes de tocar nos materiais.\n• Limpe a borracha do bujão com algodão e Álcool 70%.\n• Faça a assepsia da pele com Álcool 70% e deixe secar naturalmente antes de perfurar.\n• Utilize APENAS seringas e agulhas estéreis, de uso único (descartáveis).\n• Descarte o material perfurocortante em recipiente rígido adequado (Descarpack).',
			'guia_conteudo.como_usar_titulo' => '📱 COMO USAR O APLICATIVO',
			'guia_conteudo.como_usar_texto' => '• Início (Resumo Clínico): Prioridade dinâmica que destaca sua Próxima e Última Aplicação no topo, subindo alertas de exame apenas quando exigirem ação.\n\n• Banco de Medicamentos e Cronograma Inteligente: Cadastre seus frascos, locais de rodízio e gere ciclos por Frasco inteiro, Semanas, Meses ou Injeções. Ao gerar um novo ciclo, o app desconta automaticamente o volume já aplicado, permitindo continuar no frasco atual (ideal para titulação de dose) ou iniciar um frasco novo.\n\n• Evolução Clínica e Pressão Arterial (MRPA): Registre exames de sangue, bioimpedância/medidas e aferições diárias de pressão arterial (Sistólica, Diastólica, Pulso e medicações orais). Acompanhe alertas (Diretriz SBC 2025), médias semanais, gráficos evolutivos e envie relatórios limpos por e-mail ou cópia para o seu médico.\n\n• Calculadoras: Use o Assistente de Reconstituição e a Seringa Virtual para apoiar cálculos de volume e diluição.\n\n• Mix Seguro: Agrupe compostos compatíveis na mesma seringa com soma automática de volumes.\n\n• PeptideDB BR, Misturas & Assistente IA: Consulte fichas técnicas de peptídeos e hormônios (evidência, farmacocinética, protocolos e reconstituição com atalho direto para a calculadora), verifique alertas de interação entre compostos e tire dúvidas técnicas com o Assistente Clínico IA (sem inserir dados de pacientes).\n\n• Planejador e Simulador de Ciclos: Unificado na aba Tratamento, permite configurar perfil (IM/SC, sexo e peso), aplicar sugestões por objetivo e simular curvas pico-vale (incluindo GLP-1/incretinas, HGH e hCG). No plano gratuito você acessa a simulação, o gráfico de exposição e a análise de risco básica; no plano PRO desbloqueia estimativa de testosterona sérica (LC-MS/MS vs. ECLIA), Mapa Corporal de Risco, Central Clínica (5 abas) e salvar/carregar planejamentos na nuvem.',
			'guia_conteudo.cerebro_titulo' => '🧬 CÉREBRO ANALÍTICO E EXAMES',
			'guia_conteudo.cerebro_texto' => 'O aplicativo possui um Motor Preditivo de segurança (Motor 2.0):\n\n• Perfil Biométrico: Cruza sexo biológico, idade, peso e protocolo ativo para sugerir exames relevantes para discussão médica (evitando pedidos redundantes), com envio direto por e-mail ou cópia.\n\n• Periodicidade Inteligente (Baseline, 90, 180 e 365 dias): Divide os exames por validade real — incluindo Lp(a) 1x na vida, Cistatina C opcional para atletas com alta massa muscular e rastreio cardiológico/imagem (como Angiotomografia a cada 3–5 anos sob critério médico). Ao confirmar a coleta, o histórico oculta automaticamente o que ainda está vigente.\n\n• Protocolos de Preparo: Libera o Checklist Pré-Exame de sangue (Jejum, Pausa nos Treinos/CPK, Repouso Pélvico), janelas do Ciclo Menstrual para o perfil feminino e preparo específico para Angiotomografia (Creatinina recente, jejum de 4h e 24h sem cafeína). \n\n• Interferências Medicamentosas em Exames: Ao cadastrar suas Medicações Orais / Adjuvantes Contínuos na aba Tratamento (como Finasterida, Dutasterida, Biotina, Creatina ou Metformina), o app cruza esses dados com seus injetáveis para alertar sobre possíveis falsos positivos ou falsos negativos em exames laboratoriais (ex.: redução do PSA por inibidores da 5-alfa-redutase ou interferência de imunoensaios). Esses avisos são educativos e não substituem a avaliação médica — informe sempre todas as substâncias em uso ao seu médico e ao laboratório.',
			'guia_conteudo.notificacoes_titulo' => '🔔 MOTOR DE NOTIFICAÇÕES NATIVAS',
			'guia_conteudo.notificacoes_texto' => 'Para garantir o máximo desempenho e poupar a bateria, o nosso motor adota arquitetura silenciosa:\n\n• Fila Anti-Spam: Aparelhos recentes limitam alarmes por aplicativo. Por isso, o app agenda automaticamente as próximas 60 aplicações e renova a fila conforme você marca as doses concluídas.\n\n• Dica para Android: Para evitar atrasos ou bloqueios do sistema, mantenha em Configurações → Aplicativos → Controle de Injetáveis a Bateria como "Irrestrito" e "Alarmes e lembretes" permitidos.',
			'guia_conteudo.seringas_titulo' => '💉 GUIA DE SERINGAS E AGULHAS',
			'guia_conteudo.seringas_subtitulo' => 'Entenda o material adequado para cada aplicação:',
			'guia_conteudo.seringas_btn' => 'Visualizar Agulhas e Seringas',
			'guia_conteudo.seringas_texto1' => '💉 AGULHAS RECOMENDADAS:',
			'guia_conteudo.seringas_texto2' => '• Subcutânea (SC - Gordura): Agulhas curtas e finas, ex: 13x0.45mm ou 13x0.3mm (marrom/cinza). Aplicada em ângulo de 90° ou 45° dependendo do tecido adiposo.\n• Intramuscular (IM - Músculo): Agulhas longas para alcançar o músculo, ex: 25x0.7mm ou 30x0.7mm (preta/azul) e para volumes maiores 25x0.8mm (verde). Aplicar em ângulo de 90°.',
			'guia_conteudo.seringas_texto3' => '🧪 SERINGAS E ESCALAS:',
			'guia_conteudo.seringas_texto4' => '• Seringas de Insulina (100 UI = 1 mL): Escala detalhada. 10 UI equivalem a 0.1 mL. Ideal para microdoses subcutâneas de alta precisão.\n• Seringas de 3 mL ou 5 mL: Usadas para aplicações intramusculares que requerem maior volume de diluente ou óleo.',
			'guia_conteudo.mapas_titulo' => '🗺️ MAPA DE PONTOS DE APLICAÇÃO',
			'guia_conteudo.mapas_alerta_titulo' => 'ATUALIZAÇÃO CLÍNICA (IM)',
			'guia_conteudo.mapas_alerta_texto' => '✅ O Ventro Glúteo é hoje considerado o padrão-ouro e o local mais seguro para injeções intramusculares, por estar totalmente livre de grandes vasos e nervos.\n\n❌ O antigo "Dorso Glúteo" (quadrante superior externo) está a ser abandonado na prática clínica atual. Ele oferece alto risco de lesão do nervo ciático e apresenta mais riscos do que benefícios.',
			'guia_conteudo.mapas_subtitulo' => 'Clique na região para visualizar os locais exatos e fazer o rodízio correto:',
			'guia_conteudo.mapas_btn1' => 'Pontos da Barriga (8 Pontos)',
			'guia_conteudo.mapas_btn2' => 'Pontos dos Flancos (9 Pontos)',
			'guia_conteudo.mapas_btn3' => 'Pontos dos Glúteos (Ventro Glúteo / Dorso)',
			'guia_conteudo.mapas_btn4' => 'Pontos da Coxa (Vasto Lateral)',
			'guia_conteudo.mapas_btn5' => 'Pontos do Deltoide (Braço)',
			'guia_conteudo.dicionario_titulo' => '📖 DICIONÁRIO MAROMBA E CLÍNICO',
			'guia_conteudo.dicionario_subtitulo' => 'O dialeto das academias e dos tratamentos, traduzido de forma direta:',
			'guia_conteudo.dic_cat1' => '💪 SOBRE O SHAPE (CORPO)',
			'guia_conteudo.dic_cat2' => '🏋️ SOBRE O TREINO',
			'guia_conteudo.dic_cat3' => '🥦 SOBRE A DIETA',
			'guia_conteudo.dic_cat4' => '💉 SOBRE OS INJETÁVEIS E "ADITIVOS"',
			'biometria.motivo' => 'Desbloqueie para aceder aos seus dados clínicos',
			'biometria.erro_cancelado' => 'Biometria cancelada. Tente novamente ou use a senha do App.',
			'biometria.erro_sensor' => 'Erro no sensor biométrico.',
			'biometria.titulo' => 'Aplicativo Bloqueado',
			'biometria.subtitulo' => 'Protegendo o seu histórico clínico...',
			'biometria.btn_biometria' => 'USAR BIOMETRIA',
			'biometria.btn_senha' => 'ACESSAR COM SENHA DO APP',
			'visualizador.erro_imagem' => 'Imagem não encontrada.',
			'geral.sim' => 'Sim',
			'geral.nao' => 'Não',
			'geral.ok' => 'OK',
			'geral.cancelar' => 'Cancelar',
			'calculadora.titulo' => 'Calculadora de Injetáveis',
			'calculadora.limpar' => 'Limpar Tudo',
			'calculadora.aviso' => '⚠️ Ferramenta educativa. Confirme doses com um profissional de saúde.',
			'calculadora.volume' => 'Volume Frasco (mL)',
			'calculadora.concentracao' => 'Concentração',
			'calculadora.assistente' => 'Assistente de Reconstituição',
			'calculadora.dose_semanal' => 'Dose Semanal',
			'calculadora.intervalo' => 'Intervalo (dias)',
			'calculadora.unidade' => 'Unidade',
			'calculadora.seringa' => 'Seringa (UI)',
			'calculadora.resultados' => 'Resultados',
			'calculadora.selecoes_vazias' => 'Faça as seleções acima para calcular a quantidade de fluido aspirado para a dose desejada.',
			'calculadora.res_para_dose' => 'Para a dose de ',
			'calculadora.res_aspire' => ', aspire o conteúdo da seringa até: ',
			'calculadora.res_ou' => ' mL ou ',
			'calculadora.res_unidades' => ' unidades.',
			'calculadora.res_conc' => 'Concentração do frasco reconstituído:\n',
			'calculadora.res_contem' => 'O frasco contém ',
			'calculadora.res_doses' => ' doses',
			'calculadora.res_de' => ' de ',
			'calculadora.res_cada' => ' cada.',
			'calculadora.diluicao_titulo' => 'Calculadora de Diluição',
			'calculadora.diluicao_desc' => 'Deseja calcular a reconstituição ou descobrir a concentração de um frasco?\n\nIsto calculará automaticamente a Concentração cruzando a Massa Total da substância com a quantidade de líquido.',
			'calculadora.diluicao_aviso_po' => 'Use apenas para frascos em pó/liofilizados (ex: peptídeos de 10 mg que precisam de diluição). Se o frasco já vem pronto com a concentração por mL (ex: 250 mg/mL), clique em Não e digite direto em Conc. (mg/mL).',
			'calculadora.alerta_volume_seringa' => ({required Object vol, required Object max}) => 'Volume (${vol} mL) excede a capacidade da seringa selecionada (${max} mL).',
			'calculadora.passo1' => 'Cálculo\nPASSO 1 DE 2:',
			'calculadora.passo1_label' => 'Total da Substância (mg)',
			'calculadora.passo1_hint' => 'Ex: 5 (para frascos de 5mg)',
			'calculadora.passo2' => 'Cálculo\nPASSO 2 DE 2:',
			'calculadora.passo2_label' => 'Volume do Líquido (mL)',
			'calculadora.passo2_hint' => 'Quantos mL totais tem o frasco?',
			'calculadora.msg_sucesso' => 'Diluição calculada com sucesso!',
			'calculadora.msg_invalido' => 'Valores inválidos.',
			'calculadora.simulador_titulo' => 'Simulador de Liberação (Farmacocinética)',
			'calculadora.simulador_desc' => 'Teste: 2 injeções de 250mg de Enantato (Dia 0 e Dia 7)',
			'calculadora.substancia_pesquisar' => 'Substância (Pesquisar...)',
			'calculadora.simulador_resumo' => ({required Object dose, required Object substancia, required Object dias}) => 'Simulação: ${dose} de ${substancia} a cada ${dias} dia(s) (35 dias)',
			'calculadora.simulador_vazio_desc' => 'Preencha os campos acima para visualizar a curva de liberação.',
			'calculadora.simulador_vazio_box' => 'Preencha os campos acima para gerar a curva de liberação.',
			'simulador.titulo' => 'Simulador de Ciclos',
			'simulador.subtitulo' => 'Elabore o seu protocolo',
			'simulador.nome_ciclo' => 'Nome do Ciclo (opcional)',
			'simulador.duracao' => 'Duração',
			'simulador.semanas' => ({required Object s}) => '${s} semanas',
			'simulador.composto_title' => 'Composto(s)',
			'simulador.composto_n' => ({required Object n}) => 'Composto #${n}',
			'simulador.remover' => 'Remover Composto',
			'simulador.dose' => 'Dose (mg)',
			'simulador.categoria' => 'Categoria',
			'simulador.selecione' => 'Selecione o composto',
			'simulador.esquema' => 'Esquema de dosagem (Agendar)',
			'simulador.freq_1' => 'Diariamente',
			'simulador.freq_2' => 'Um dia sim, um dia não',
			'simulador.freq_3' => 'A cada 3 dias',
			'simulador.freq_4' => 'A cada 4 dias',
			'simulador.freq_5' => 'A cada 5 dias',
			'simulador.freq_7' => 'A cada 7 dias (1x/sem)',
			'simulador.freq_14' => 'A cada 14 dias',
			'simulador.de_sem' => 'De (Semana)',
			'simulador.ate_sem' => 'Até (Semana)',
			'simulador.semana_n' => ({required Object s}) => 'Semana ${s}',
			'simulador.btn_trama' => 'Simular',
			'simulador.btn_adicionar' => 'Adicionar Composto',
			'simulador.btn_reiniciar' => 'Reiniciar',
			'simulador.grafico_titulo' => 'Liberação Diária de Fármaco Ativo (mg)',
			'simulador.grafico_nota' => 'Nota: A linha representa a miligramagem efetiva libertada no sangue a cada dia, aplicando o princípio da superposição (acúmulo) e o peso do éster.',
			'dashboard_alertas.atencao_coleta' => ({required Object dias}) => 'Atenção! Coleta em ${dias} dia(s)',
			'dashboard_alertas.texto_protecao' => 'O seu período de proteção biométrica começou. Abra o checklist clínico para não invalidar os resultados.',
			'dashboard_alertas.btn_abrir_checklist' => 'ABRIR CHECKLIST CLÍNICO',
			'dashboard_alertas.coleta_agendada' => 'Coleta Agendada',
			'dashboard_alertas.texto_exames' => ({required Object dias, required Object data}) => 'Você possui exames agendados para daqui a ${dias} dias (${data}).',
			'dashboard_alertas.btn_ver_painel' => 'VER PAINEL E REAGENDAR',
			'dashboard_alertas.label_mix' => 'Mix: ',
			'dashboard_alertas.label_data' => 'Data: ',
			'dashboard_alertas.label_local' => 'Local: ',
			'dashboard_alertas.label_dose' => 'Dose: ',
			'regioes.selecione' => 'Selecione os Locais',
			'regioes.nenhum' => 'Nenhum',
			'regioes.selecionados' => ({required Object qtd}) => '${qtd} selecionado(s)',
			'regioes.confirmar' => 'CONFIRMAR',
			'regioes.cancelar' => 'Cancelar',
			'regioes.ventro_gluteo' => 'Ventro Glúteo (IM)',
			'regioes.vasto_lateral' => 'Vasto Lateral (IM)',
			'regioes.deltoide' => 'Deltoide (IM)',
			'regioes.gluteo_superior' => 'Glúteo Superior (IM)',
			'regioes.barriga' => 'Barriga (SC)',
			'regioes.flanco' => 'Flanco (SC)',
			'regioes.perna_anterior' => 'Perna Anterior (SC)',
			'regioes.braco_triceps' => 'Braço Tríceps (SC)',
			'formulario_extras.dialogo_rotulo_titulo' => 'Preenchimento Seguro',
			'formulario_extras.dialogo_rotulo_desc' => 'Deseja usar a Calculadora automática de Rótulo?\n\nIsso evita erros na conversão de medicamentos como a Tirzepatida ou Semaglutida.',
			'formulario_extras.seringa_30' => '30 UI (0.3 mL)',
			'formulario_extras.seringa_50' => '50 UI (0.5 mL)',
			'formulario_extras.seringa_100' => '100 UI (1 mL)',
			'formulario_extras.seringa_3ml' => 'Seringa 3 mL',
			'formulario_extras.seringa_5ml' => 'Seringa 5 mL',
			'formulario_extras.assistente' => 'Assistente',
			'exames.checklist_titulo' => 'Protocolo Pré-Exame',
			'exames.checklist_subtitulo' => 'Confirme as regras abaixo para evitar falsos positivos nos seus resultados hormonais.',
			'exames.item1_tit' => '1. Jejum Estrito (8 a 12h)',
			'exames.item1_desc' => 'Obrigatório para Insulina Basal e Glicemia. Máximo 14h. Beba bastante água, está liberada!',
			'exames.item2_tit' => '2. Pausa nos Treinos (48h)',
			'exames.item2_desc' => 'Suspenda a musculação. Microlesões elevam falsamente a CPK (dano muscular), Creatinina e TGO (AST).',
			'exames.item3_tit' => '3. Repouso Pélvico (72h)',
			'exames.item3_desc' => 'Sem ejaculação (evita picos falsos de Prolactina e PSA). Não ande de moto, bicicleta ou cavalo.',
			'exames.item3_tit_fem' => '3. Janela do Ciclo Menstrual',
			'exames.item3_desc_fem' => 'LH, FSH e Estradiol: entre o 2º e o 5º dia do ciclo (fase folicular). Progesterona: cerca de 7 dias antes da menstruação esperada (fase lútea).',
			'exames.item4_tit' => '4. Proteção Hepática (72h)',
			'exames.item4_desc' => 'Zero álcool para não gerar picos agudos de Gama-GT, Triglicerídeos e inflamação sistêmica (PCR).',
			'exames.item5_tit' => '5. Horário da Coleta',
			'exames.item5_desc' => 'Coleta estrita entre 07h e 09h da manhã para pegar Testosterona, TSH e Prolactina no pico basal.',
			'exames.item6_tit' => '6. Fidelidade ao Ciclo',
			'exames.item6_desc' => 'Não pause ou atrase as injeções no app. O exame deve refletir a cinética hormonal real do corpo.',
			'exames.btn_confirmar' => 'CONFIRMAR CHECKLIST',
			'exames.painel_titulo' => 'Sugestão de Laboratório',
			'exames.painel_subtitulo' => 'Lista personalizada cruzando sexo biológico, idade, peso e protocolo ativo.',
			'exames.btn_agendar' => 'AGENDAR DATA DA COLETA',
			'exames.btn_ja_fiz' => 'JÁ FIZ A COLETA NO LABORATÓRIO',
			'exames.btn_copiar_medico' => 'COPIAR LISTA PARA O MÉDICO',
			'exames.btn_enviar_email' => 'ENVIAR PARA MEU E-MAIL',
			'exames.msg_selecione_bloco' => 'Selecione pelo menos um bloco de exames.',
			'exames.email_assunto' => 'Sugestão de Exames - Controle de Injetáveis',
			'exames.msg_copiado' => 'Lista copiada! Cole no WhatsApp ou leve na consulta.',
			'exames.aviso_clinico' => 'Aviso: Sugestão informativa para discussão médica. Não substitui prescrição profissional; intervalos podem ser ajustados pelo seu médico.',
			'exames.sec_laboratoriais' => 'Laboratoriais',
			'exames.sec_protocolo' => 'Específicos do Protocolo',
			'exames.sec_ponderal' => 'Perfil Ponderal e Metabólico',
			'exames.sec_cardiologicos' => 'Cardiológicos',
			'exames.sec_imagem' => 'Imagem e Rastreamento',
			'exames.primeiro_exame' => '1º Exame',
			'exames.periodicidade' => 'Periodicidade',
			'exames.nomes.hemo' => 'Hemograma Completo',
			'exames.nomes.marcadores' => 'Marcadores Inflamatórios (PCR e Ferritina)',
			'exames.nomes.lipidico' => 'Perfil Lipídico (Colesterol Total, HDL, LDL, VLDL, Triglicerídeos)',
			'exames.nomes.figado' => 'Função Hepática (TGO, TGP, Gama-GT)',
			'exames.nomes.rim' => 'Função Renal (Ureia e Creatinina)',
			'exames.nomes.cpk' => 'Dano Muscular (CPK)',
			'exames.nomes.testo' => 'Testosterona Total e Livre',
			'exames.nomes.e2' => 'Estradiol (E2)',
			'exames.nomes.shbg' => 'SHBG',
			'exames.nomes.dht' => 'DHT (Di-hidrotestosterona)',
			'exames.nomes.prolactina' => 'Prolactina',
			'exames.nomes.tireoide' => 'Tireoide (TSH e T4 Livre)',
			'exames.nomes.psa' => 'PSA Total e Livre (Próstata)',
			'exames.nomes.glicemia' => 'Glicose em Jejum',
			'exames.nomes.insulina' => 'Insulina Basal',
			'exames.nomes.hba1c' => 'Hemoglobina Glicada (HbA1c)',
			'complementos.intervalo_cada' => ({required Object dias}) => 'Intervalo: A cada ${dias} dias',
			'complementos.masculino' => 'Masculino',
			'complementos.feminino' => 'Feminino',
			'complementos.selecione_erro' => 'Selecione',
			'complementos.seringa_intervalo' => ({required Object seringa, required Object dias}) => 'Seringa: ${seringa} UI | Intervalo: ${dias} dias',
			'navegacao.inicio' => 'Início',
			'navegacao.tratamento' => 'Tratamento',
			'navegacao.ferramentas' => 'Ferramentas',
			'navegacao.perfil' => 'Perfil',
			'evolucao.titulo' => 'Evolução Clínica',
			'evolucao.card_subtitulo' => 'Histórico de exames, alertas, bioimpedância e gráficos.',
			'evolucao.aba_alertas' => 'Alertas',
			'evolucao.aba_tabela' => 'Tabela',
			'evolucao.aba_graficos' => 'Gráficos',
			'evolucao.btn_registrar' => 'Registrar',
			'evolucao.btn_salvar' => 'SALVAR REGISTRO',
			'evolucao.modal_novo' => 'Novo Registro Clínico',
			'evolucao.modal_editar' => 'Editar Registro Clínico',
			'evolucao.tipo_sangue' => 'Exame de Sangue',
			'evolucao.tipo_corpo' => 'Bioimpedância / Medidas',
			'evolucao.data_registro' => 'Data do Registro',
			'evolucao.instrucao_laudo' => 'Preencha apenas os marcadores presentes no seu laudo:',
			'evolucao.obs_opcional' => 'Observações (opcional)',
			'evolucao.sem_resultados' => 'Nenhum resultado registrado ainda',
			'evolucao.sem_resultados_desc' => 'Toque no botão abaixo para registrar seu primeiro exame de sangue ou bioimpedância e acompanhar sua evolução.',
			'evolucao.tudo_na_faixa' => 'Último Exame: Tudo na Faixa',
			'evolucao.ultima_bio' => 'Última Bioimpedância',
			'evolucao.historico_titulo' => 'Histórico de Registros',
			'evolucao.sem_categoria' => 'Sem registros nesta categoria.',
			'evolucao.escolha_marcador' => 'Escolha o Marcador para Visualizar',
			'evolucao.sem_dados_marcador' => 'Nenhum dado registrado para este marcador.',
			'evolucao.tooltip_email' => 'Enviar relatório para meu e-mail',
			'evolucao.tooltip_copiar' => 'Copiar relatório para o médico',
			'evolucao.msg_copiado' => 'Relatório copiado! Cole no WhatsApp ou leve na consulta.',
			'evolucao.msg_salvo' => 'Registro salvo com sucesso!',
			'evolucao.msg_excluido' => 'Registro excluído com sucesso!',
			'evolucao.excluir_titulo' => 'Excluir Registro',
			'evolucao.excluir_desc' => 'Tem certeza que deseja excluir este registro clínico? Esta ação não pode ser desfeita.',
			'evolucao.btn_excluir' => 'Excluir',
			'evolucao.alertas_titulo' => ({required Object qtd}) => '${qtd} Marcador(es) para Avaliação Médica',
			'evolucao.label_data' => ({required Object data}) => 'Data: ${data}',
			'evolucao.protocolo_data' => ({required Object protocolo}) => 'Protocolo na data: ${protocolo}',
			'evolucao.ref_leve_medico' => ({required Object faixa}) => 'Ref: ${faixa} — Leve ao seu médico.',
			'evolucao.hist_exame' => ({required Object data}) => 'Exame • ${data}',
			'evolucao.hist_marcadores' => ({required Object qtd}) => '${qtd} marcador(es) registrado(s)',
			'evolucao.hist_corpo' => ({required Object data}) => 'Corpo • ${data}',
			'evolucao.hist_medidas' => 'Medidas corporais',
			'evolucao.col_marcador' => 'Marcador',
			'evolucao.grafico_ref' => ({required Object sexo, required Object faixa}) => 'Faixa de referência (${sexo}): ${faixa}. A área verde no fundo indica a zona esperada.',
			'evolucao.helper_glicose' => ' • Use apenas a coleta em jejum (não a Glicemia Estimada da HbA1c)',
			'evolucao.helper_hba1c' => ' • Informe o valor em % (HbA1c)',
			'evolucao.erro_sem_medida' => 'Preencha pelo menos uma medida.',
			'evolucao.erro_sem_resultado' => 'Preencha pelo menos um resultado.',
			'evolucao.email_assunto' => 'Relatório de Evolução Clínica - Controle de Injetáveis',
			'evolucao.rel_titulo' => 'RELATÓRIO DE EVOLUÇÃO CLÍNICA',
			'evolucao.rel_perfil' => ({required Object sexo, required Object idade}) => 'Perfil: ${sexo} | ${idade} anos',
			'evolucao.rel_atencao' => ({required Object data}) => '⚠️ PONTOS DE ATENÇÃO (${data}):',
			'evolucao.rel_critico' => 'CRÍTICO',
			'evolucao.rel_alerta' => 'ATENÇÃO',
			'evolucao.rel_ultimos_exames' => '🧪 ÚLTIMOS EXAMES LABORATORIAIS:',
			'evolucao.rel_protocolo_ativo' => ({required Object protocolo}) => 'Protocolo ativo: ${protocolo}',
			'evolucao.rel_ultima_bio' => ({required Object data}) => '📏 ÚLTIMA BIOIMPEDÂNCIA / MEDIDAS (${data}):',
			'evolucao.rel_aviso' => 'Aviso: Relatório gerado para apoio à consulta médica. Não substitui avaliação profissional.',
			'cronograma_modal.titulo' => 'Período do Cronograma',
			'cronograma_modal.frasco_atual' => ({required Object vol}) => 'Frasco atual (${vol} mL)',
			'cronograma_modal.frasco_novo' => ({required Object vol}) => 'Frasco novo (${vol} mL)',
			'cronograma_modal.op_frasco' => 'Frasco inteiro',
			'cronograma_modal.op_frasco_sub' => 'Até acabar o saldo',
			'cronograma_modal.op_semanas' => 'Por Semanas',
			'cronograma_modal.op_semanas_sub' => 'Ex: 4 ou 8 semanas',
			'cronograma_modal.op_meses' => 'Por Meses',
			'cronograma_modal.op_meses_sub' => 'Ex: 3 meses',
			'cronograma_modal.op_injecoes' => 'Por Injeções',
			'cronograma_modal.op_injecoes_sub' => 'Qtd. exata de doses',
			'cronograma_modal.lbl_semanas' => 'Semanas',
			'cronograma_modal.lbl_meses' => 'Meses',
			'cronograma_modal.lbl_injecoes' => 'Injeções',
			'cronograma_modal.btn_gerar_uma' => 'GERAR 1 APLICAÇÃO',
			'cronograma_modal.btn_gerar_varias' => ({required Object qtd}) => 'GERAR ${qtd} APLICAÇÕES',
			'cronograma_modal.btn_informe_qtd' => 'INFORME A QUANTIDADE',
			'pro.title' => 'Controle de Injetáveis PRO',
			'pro.subtitle' => 'Protocolos ilimitados, inteligência clínica e segurança total em um só lugar.',
			'pro.badgeBestValue' => 'MAIS POPULAR • 50% OFF',
			'pro.trialBadge' => '7 dias grátis',
			'pro.earlyAdopterBanner' => 'Você é um Fundador! Acesso PRO liberado gratuitamente por 30 dias.',
			'pro.planAnnual' => 'Anual',
			'pro.planMonthly' => 'Mensal',
			'pro.planLifetime' => 'Vitalício',
			'pro.perYear' => '/ano',
			'pro.perMonth' => '/mês',
			'pro.oneTime' => 'pagamento único',
			'pro.ctaSubscribe' => 'Começar agora',
			'pro.ctaStartTrial' => 'Testar 7 dias grátis',
			'pro.restorePurchases' => 'Restaurar compras',
			'pro.restoredSuccess' => 'Assinatura restaurada com sucesso!',
			'pro.restoredEmpty' => 'Nenhuma assinatura ativa encontrada nesta conta Google.',
			'pro.purchaseSuccess' => 'Bem-vindo ao PRO! Todos os recursos foram liberados.',
			'pro.purchaseError' => 'Não foi possível concluir a compra. Tente novamente.',
			'pro.loadingPlans' => 'Carregando planos...',
			'pro.plansUnavailable' => 'Planos indisponíveis no momento. Verifique sua conexão.',
			'pro.legalNotice' => 'A assinatura renova automaticamente, exceto se cancelada até 24h antes do fim do período atual nas configurações da Google Play Store.',
			'pro.features.unlimitedMeds' => 'Medicamentos, ciclos ilimitados e Mix Seguro',
			'pro.features.labEngine' => 'Motor completo de Exames (90/180/365d) e relatório médico',
			'pro.features.clinicalEvolution' => 'Evolução Clínica ilimitada com gráficos comparativos',
			'pro.features.simulator' => 'Planejador completo (Sérica, Mapa Corporal, Central Clínica e Nuvem)',
			'pro.features.aiAssistant' => 'Assistente Clínico IA (até 150 consultas/mês)',
			'pro.features.bloodPressure' => 'Diário de Pressão Arterial (MRPA) com gráfico e relatório',
			'pro.softPaywall.badge' => 'RECURSO PRO',
			'pro.softPaywall.cta' => 'Conhecer o Plano PRO',
			'pro.softPaywall.later' => 'Agora não',
			'pressao.titulo' => 'Pressão Arterial (MRPA)',
			'pressao.card_subtitulo' => 'Acompanhe sua PA diária (MRPA), pulso e medicações orais.',
			'pressao.ultima_medicao' => ({required Object pas, required Object pad, required Object bpm, required Object data}) => 'Última: ${pas}×${pad} mmHg${bpm} (${data})',
			'pressao.btn_medir' => 'Medir Pressão',
			'pressao.modal_novo' => 'Nova Medição de Pressão',
			'pressao.modal_editar' => 'Editar Medição de Pressão',
			'pressao.data' => 'Data',
			'pressao.hora' => 'Hora',
			'pressao.sistolica' => 'Sistólica',
			'pressao.diastolica' => 'Diastólica',
			'pressao.pulso' => 'Pulso',
			'pressao.momento_titulo' => 'Momento da Aferição',
			'pressao.momentos.jejum' => 'Ao acordar (Jejum)',
			'pressao.momentos.tarde' => 'Tarde / Pós-protocolo',
			'pressao.momentos.noite' => 'Noite',
			'pressao.momentos.pos_treino' => 'Pós-treino',
			'pressao.momentos.sintomatico' => 'Sintomático',
			'pressao.orais_label' => 'Medicações Orais / Suplementos (opcional)',
			'pressao.orais_hint' => 'Ex: Clembuterol 40mcg, T4 100mcg...',
			'pressao.obs_label' => 'Observações (opcional)',
			'pressao.obs_hint' => 'Ex: 4h após dose, leve dor de cabeça...',
			'pressao.btn_salvar' => 'SALVAR MEDIÇÃO',
			'pressao.erro_valores' => 'Informe valores válidos de Sistólica e Diastólica.',
			'pressao.msg_salvo' => 'Medição registrada com sucesso!',
			'pressao.msg_excluido' => 'Medição excluída com sucesso!',
			'pressao.excluir_titulo' => 'Excluir Medição',
			'pressao.excluir_desc' => 'Tem certeza que deseja excluir esta medição de pressão arterial? Esta ação não pode ser desfeita.',
			'pressao.media_titulo' => ({required Object dias, required Object qtd}) => 'Média dos últimos ${dias} dias (${qtd} aferições)',
			'pressao.alerta_mrpa' => 'Média residencial acima de 130×80 mmHg (meta MRPA — Diretriz SBC 2025). Compartilhe o histórico com seu médico.',
			'pressao.grafico_pro_titulo' => 'Gráfico Evolutivo (Sistólica × Diastólica)',
			'pressao.grafico_pro_sub' => 'Recurso PRO — visualize tendências de 7, 14, 30 e 90 dias.',
			'pressao.grafico_minimo' => 'Registre pelo menos 2 medições no período para ver o gráfico.',
			'pressao.sem_medicoes' => 'Nenhuma medição nos últimos dias',
			'pressao.sem_medicoes_desc' => 'Registre sua pressão ao acordar (em jejum) e 4h a 6h depois para acompanhar a resposta ao protocolo.',
			'pressao.historico_titulo' => 'Histórico de Aferições',
			'pressao.orais_prefix' => 'Orais: ',
			'pressao.tooltip_email' => 'Enviar relatório por e-mail',
			'pressao.tooltip_copiar' => 'Copiar relatório médico',
			'pressao.msg_copiado' => 'Relatório de pressão copiado!',
			'pressao.class_normal' => 'PA Normal',
			'pressao.class_pre' => 'Pré-hipertensão',
			'pressao.class_est1' => 'Hipertensão Estágio 1',
			'pressao.class_est2' => 'Hipertensão Estágio 2',
			'pressao.class_est3' => 'Hipertensão Estágio 3',
			'clinico.acompanhamento' => 'Acompanhamento',
			'clinico.alerta_critico_alto' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} elevado (${valor} ${unidade}). Leve este resultado para avaliação médica.',
			'clinico.alerta_critico_baixo' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} muito baixo (${valor} ${unidade}). Leve este resultado para avaliação médica.',
			'clinico.alerta_atencao_alto' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} acima da referência (${valor} ${unidade}). Acompanhe com seu médico.',
			'clinico.alerta_atencao_baixo' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} abaixo da referência (${valor} ${unidade}). Acompanhe com seu médico.',
			'clinico.alerta_normal' => 'Dentro da faixa de referência.',
			'clinico.categorias.seguranca' => 'Segurança & Sangue',
			'clinico.categorias.figadoRins' => 'Fígado & Rins',
			'clinico.categorias.lipidios' => 'Lipídios & Inflamação',
			'clinico.categorias.hormonal' => 'Hormonal',
			'clinico.categorias.metabolico' => 'Metabólico',
			'clinico.categorias.bioimpedancia' => 'Corpo & Bioimpedância',
			'clinico.categorias.medidas' => 'Medidas Corporais',
			'clinico.marcadores.hematocrito' => 'Hematócrito',
			'clinico.marcadores.hemoglobina' => 'Hemoglobina',
			'clinico.marcadores.tgo' => 'TGO (AST)',
			'clinico.marcadores.tgp' => 'TGP (ALT)',
			'clinico.marcadores.ggt' => 'Gama-GT (GGT)',
			'clinico.marcadores.ureia' => 'Ureia',
			'clinico.marcadores.creatinina' => 'Creatinina',
			'clinico.marcadores.cpk' => 'CPK (Creatinofosfoquinase)',
			'clinico.marcadores.cistatina_c' => 'Cistatina C',
			'clinico.marcadores.acido_urico' => 'Ácido Úrico',
			'clinico.marcadores.colesterol_total' => 'Colesterol Total',
			'clinico.marcadores.hdl' => 'Colesterol HDL',
			'clinico.marcadores.ldl' => 'Colesterol LDL',
			'clinico.marcadores.vldl' => 'Colesterol VLDL',
			'clinico.marcadores.triglicerideos' => 'Triglicerídeos',
			'clinico.marcadores.apob' => 'Apolipoproteína B (ApoB)',
			'clinico.marcadores.pcr_us' => 'PCR Ultrassensível',
			'clinico.marcadores.ferritina' => 'Ferritina',
			'clinico.marcadores.ferro_serico' => 'Ferro Sérico',
			'clinico.marcadores.testosterona_total' => 'Testosterona Total',
			'clinico.marcadores.testosterona_livre' => 'Testosterona Livre',
			'clinico.marcadores.dht' => 'DHT (Dihidrotestosterona)',
			'clinico.marcadores.estradiol' => 'Estradiol (E2)',
			'clinico.marcadores.progesterona' => 'Progesterona',
			'clinico.marcadores.shbg' => 'SHBG',
			'clinico.marcadores.prolactina' => 'Prolactina',
			'clinico.marcadores.tsh' => 'TSH',
			'clinico.marcadores.t4_livre' => 'T4 Livre',
			'clinico.marcadores.psa_total' => 'PSA Total',
			'clinico.marcadores.psa_livre' => 'PSA Livre',
			'clinico.marcadores.glicemia' => 'Glicose em Jejum',
			'clinico.marcadores.insulina' => 'Insulina Basal',
			'clinico.marcadores.hba1c' => 'HbA1c (Hemogl. Glicada)',
			'clinico.marcadores.igf1' => 'IGF-1 (Somatomedina C)',
			'clinico.marcadores.vitamina_d' => 'Vitamina D (25-OH)',
			'clinico.marcadores.vitamina_b12' => 'Vitamina B12',
			'clinico.marcadores.peso_kg' => 'Peso Corporal',
			'clinico.marcadores.massa_magra_kg' => 'Massa Magra',
			'clinico.marcadores.bf_percent' => 'Gordura Corporal (BF)',
			'clinico.marcadores.gordura_visceral' => 'Gordura Visceral',
			'clinico.marcadores.cintura_cm' => 'Cintura / Abdômen',
			'clinico.marcadores.torax_cm' => 'Tórax',
			'clinico.marcadores.braco_cm' => 'Braço',
			'clinico.marcadores.coxa_cm' => 'Coxa',
			'lab_engine.exames.hemograma' => 'Hemograma completo (atenção a Hematócrito, Hemoglobina e Plaquetas)',
			'lab_engine.exames.glicemia_insulina' => 'Glicose em jejum, Insulina basal e Índice HOMA-IR',
			'lab_engine.exames.hba1c' => 'Hemoglobina Glicada (HbA1c)',
			'lab_engine.exames.lipidograma' => 'Colesterol Total, HDL, LDL, VLDL e Triglicerídeos',
			'lab_engine.exames.apob_lpa' => 'Apolipoproteína B (ApoB) e Lipoproteína(a) [Lp(a) — apenas 1x na vida]',
			'lab_engine.exames.hepatico' => 'TGO (AST), TGP (ALT), Gama-GT, Fosfatase Alcalina e Bilirrubinas',
			'lab_engine.exames.renal' => 'Ureia, Creatinina, TFGe, Urina tipo 1 (EAS) e Relação Albumina/Creatinina',
			'lab_engine.exames.cistatina_c' => 'Cistatina C (opcional — recomendada se alta massa muscular ou Creatinina alterada)',
			'lab_engine.exames.eletrolitos' => 'Eletrólitos (Sódio, Potássio, Magnésio e Cálcio total)',
			'lab_engine.exames.inflamatorios' => 'PCR ultrassensível (PCR-us), Ferritina, Homocisteína, Ácido Úrico e CPK',
			'lab_engine.exames.hormonios_base_fem' => 'Testosterona Total (LC-MS/MS, se possível), Testosterona Livre (calculada), SHBG, Albumina, Estradiol (E2), Prolactina, LH, FSH, DHT (quando indicado), TSH, T4 Livre e T3 Livre (quando indicado)',
			'lab_engine.exames.hormonios_base_masc' => 'Testosterona Total/Livre (ou calculada), SHBG, Albumina, Estradiol (E2), Prolactina, LH e FSH (quando indicado), DHT (quando indicado), TSH, T4 Livre e T3 Livre (quando indicado)',
			'lab_engine.exames.vitaminas' => 'Vitaminas e Minerais (25-OH Vitamina D, Vitamina B12, Ácido Fólico e Zinco)',
			'lab_engine.exames.pa_mapa' => 'Pressão Arterial Sistólica e Diastólica (Aferição domiciliar / MAPA 24h)',
			'lab_engine.exames.cardio_base' => 'ECG de repouso, Ecocardiograma transtorácico e Teste Ergométrico',
			'lab_engine.exames.usg_abdome' => 'Ultrassonografia de abdome total',
			'lab_engine.exames.bioimpedancia_dexa' => 'Bioimpedância ou DEXA corporal',
			'lab_engine.exames.amilase_lipase' => 'Amilase e Lipase (Pâncreas)',
			'lab_engine.exames.cobre_zinco' => 'Cobre sérico, Ceruloplasmina e Zinco sérico',
			'lab_engine.exames.igf1' => 'IGF-1 (Somatomedina C)',
			'lab_engine.exames.ferro_serico' => 'Ferro Sérico',
			'lab_engine.exames.espermograma' => 'Espermograma (opcional / fertilidade)',
			'lab_engine.exames.psa' => 'PSA Total (PSA Livre apenas se Total alterado)',
			'lab_engine.exames.urologico_prostata' => 'Exame urológico (toque retal) e USG de próstata/vias urinárias',
			'lab_engine.exames.escore_calcio' => 'Escore de Cálcio / Angiotomografia de Coronárias (a critério médico)',
			_ => null,
		} ?? switch (path) {
			'lab_engine.exames.doppler_carotidas' => 'Doppler de carótidas e vertebrais',
			'lab_engine.exames.dexa_ossea' => 'Densitometria óssea (DEXA)',
			'lab_engine.exames.colonoscopia' => 'Colonoscopia (ou pesquisa de sangue oculto nas fezes)',
			'lab_engine.exames.ferro_transferrina' => 'Ferro Sérico e Índice de Saturação de Transferrina',
			'lab_engine.exames.hormonios_fem' => 'Progesterona, DHEA-S e Androstenediona',
			'lab_engine.exames.beta_hcg' => 'Beta-hCG (rastreio gestacional)',
			'lab_engine.exames.usg_pelvica_mamas' => 'USG pélvica/transvaginal e USG de mamas',
			'lab_engine.exames.papanicolau' => 'Papanicolau (Preventivo)',
			'lab_engine.exames.mamografia' => 'Mamografia bilateral',
			'lab_engine.exames.totg_75g' => 'Teste Oral de Tolerância à Glicose (TOTG 75g / Curva Glicêmica e Insulínica)',
			'lab_engine.exames.fibroscan' => 'Elastografia Hepática (FibroScan)',
			'lab_engine.exames.polissonografia' => 'Polissonografia (rastreio de apneia do sono)',
			'lab_engine.exames.proteinas_pre_albumina' => 'Proteínas Totais e Frações + Pré-albumina',
			'lab_engine.relatorio.cabecalho' => 'SUGESTÃO DE EXAMES LABORATORIAIS',
			'lab_engine.relatorio.subcabecalho' => 'Gerado pelo App Controle de Injetáveis',
			'lab_engine.relatorio.sec_lab' => '1. EXAMES LABORATORIAIS',
			'lab_engine.relatorio.sec_proto' => '2. ESPECÍFICOS DO PROTOCOLO',
			'lab_engine.relatorio.sec_pond' => '3. PERFIL PONDERAL E METABÓLICO',
			'lab_engine.relatorio.sec_cardio' => '4. CARDIOLÓGICOS',
			'lab_engine.relatorio.sec_img' => '5. IMAGEM E RASTREAMENTO',
			'lab_engine.relatorio.orientacoes_titulo' => 'ORIENTAÇÕES DE COLETA E ACOMPANHAMENTO:',
			'lab_engine.relatorio.orient_1' => '• Jejum de 8 a 12 horas (conforme orientação do laboratório).',
			'lab_engine.relatorio.orient_2' => '• Coleta no vale (trough): realizar no dia da aplicação, ANTES de injetar.',
			'lab_engine.relatorio.orient_3' => '• Evitar treino intenso nas 24–48h anteriores (evita alteração artificial de CPK e TGO/TGP).',
			'lab_engine.relatorio.orient_4' => '• Informar hormônios, medicamentos e suplementos em uso no momento da coleta.',
			'lab_engine.relatorio.orient_5' => '• Em uso contínuo de testosterona, LH e FSH tendem a permanecer suprimidos e podem ser solicitados apenas quando clinicamente indicado.',
			'lab_engine.relatorio.ciclo_titulo' => 'JANELA DO CICLO MENSTRUAL (PERFIL FEMININO):',
			'lab_engine.relatorio.ciclo_1' => '• LH, FSH e Estradiol: entre o 2º e o 5º dia do ciclo (fase folicular).',
			'lab_engine.relatorio.ciclo_2' => '• Progesterona: cerca de 7 dias antes da menstruação esperada (fase lútea).',
			'lab_engine.relatorio.ciclo_3' => '• Atenção: exames normais não eliminam o risco de efeitos virilizantes irreversíveis (alteração vocal, hipertrofia clitoriana, alopecia).',
			'lab_engine.relatorio.angio_titulo' => 'PREPARO ESPECÍFICO — ANGIOTOMOGRAFIA DE CORONÁRIAS:',
			'lab_engine.relatorio.angio_1' => '• Exige Creatinina recente antes do exame (segurança renal para contraste iodado).',
			'lab_engine.relatorio.angio_2' => '• Jejum de 4 horas (diferente do jejum de 8–12h do sangue).',
			'lab_engine.relatorio.angio_3' => '• Zero cafeína, pré-treinos, energéticos ou estimulantes nas 24h anteriores (mantém a FC baixa para nitidez da imagem).',
			'lab_engine.relatorio.angio_4' => '• Informar ao médico alergias a contraste ou uso de metformina.',
			'lab_engine.relatorio.aviso_final' => 'Aviso: Lista informativa para discussão médica. Sintomas agudos exigem avaliação imediata sem aguardar a janela de 45 ou 90 dias.',
			'interferencias.secao_relatorio' => '⚠️ INTERFERÊNCIAS MEDICAMENTOSAS DETECTADAS:',
			'interferencias.orais_perfil_label' => 'Medicações Orais / Adjuvantes Contínuos',
			'interferencias.orais_perfil_hint' => 'Ex: Finasterida 1mg, Dutasterida, Biotina, Metformina, Creatina...',
			'interferencias.orais_perfil_helper' => 'Usado para detectar interferências em exames (ex: Finasterida × PSA).',
			'interferencias.psa_5ar_titulo' => 'Interferência no PSA (Inibidor 5-alfa-redutase)',
			'interferencias.psa_5ar_msg' => ({required Object substancia}) => '${substancia} reduz o PSA em cerca de 50% após ~6 meses (risco de falso negativo). O valor deve ser corrigido (regra geral: multiplicar por 2) e acompanhado pelo nadir. Informe obrigatoriamente ao seu médico.',
			'interferencias.tremb_e2_titulo' => 'Interferência no Estradiol (Imunoensaio)',
			'interferencias.tremb_e2_msg' => ({required Object substancia}) => '${substancia} pode gerar falso positivo elevado de Estradiol (E2) em exames por imunoensaio (ECLIA/CMIA). Prefira dosagem por LC-MS/MS e informe ao médico.',
			'interferencias.nandro_testo_titulo' => 'Interferência na Testosterona Total',
			'interferencias.nandro_testo_msg' => ({required Object substancia}) => '${substancia} pode sofrer reatividade cruzada em imunoensaios de Testosterona Total. Considere LC-MS/MS se houver discrepância clínica.',
			'interferencias.biotina_titulo' => 'Interferência em Tireoide e Hormônios (Biotina)',
			'interferencias.biotina_msg' => ({required Object substancia}) => '${substancia} em altas doses pode falsear TSH (falso baixo) e T4 Livre (falso alto). Suspenda 48–72h antes da coleta e avise o laboratório.',
			'interferencias.creatina_titulo' => 'Elevação Fisiológica de Creatinina',
			'interferencias.creatina_msg' => ({required Object substancia}) => '${substancia} e alta massa muscular podem elevar a Creatinina sem lesão renal real. Avalie em conjunto com Cistatina C.',
			'interferencias.metformina_titulo' => 'Atenção à Vitamina B12 e Contraste',
			'interferencias.metformina_msg' => ({required Object substancia}) => '${substancia} de uso contínuo pode reduzir a Vitamina B12 e exige orientação médica para pausa antes de exames com contraste iodado (ex: Angiotomografia).',
			'cyclePlanner.title' => 'Planejador e Simulador de Ciclos',
			'cyclePlanner.subtitle' => 'Configure seu perfil, explore sugestões, simule curvas (incluindo GLP-1 e peptídeos) e veja análise de risco e central clínica.',
			'cyclePlanner.educationalNotice' => 'Simulação farmacocinética e guia clínico educativo. Não substitui orientação médica nem exames laboratoriais.',
			'cyclePlanner.profile.title' => 'Perfil',
			'cyclePlanner.profile.sex' => 'Sexo biológico',
			'cyclePlanner.profile.male' => 'Homem',
			'cyclePlanner.profile.female' => 'Mulher',
			'cyclePlanner.profile.route' => 'Tipo de aplicação',
			'cyclePlanner.profile.im' => 'Intramuscular (IM)',
			'cyclePlanner.profile.sc' => 'Subcutânea (SC)',
			'cyclePlanner.profile.weight' => 'Peso corporal (kg)',
			'cyclePlanner.profile.startDate' => 'Data de início',
			'cyclePlanner.routeInfo.im' => 'Modo intramuscular (IM — 90°): absorção muscular padrão com pico mais rápido. Indicado para volumes médios/maiores (1–3 mL) em ventroglúteo, glúteo ou vasto lateral (agulha 21–25G).',
			'cyclePlanner.routeInfo.sc' => 'Modo subcutâneo (SC — 45°): liberação mais lenta e prolongada (meia-vida aparente ~+22%), suavizando o efeito pico-vale. Indicado para microdoses de até 0,5 mL por ponto (agulha 27–30G).',
			'cyclePlanner.femaleGuideline.title' => 'Diretrizes de segurança para protocolo feminino',
			'cyclePlanner.femaleGuideline.body' => 'Use apenas 1 substância por ciclo, em doses baixas e ciclos curtos (6–8 semanas). NUNCA utilize testosterona injetável, trembolona, Dianabol ou inibidores de aromatase (anastrozol/letrozol). Mulheres não fazem Cruise — faça pausa de 2–3 meses pós-ciclo para o retorno do eixo HPO e da menstruação.',
			'cyclePlanner.objectives.title' => 'Sugestões de ciclos por objetivo',
			'cyclePlanner.objectives.trt.label' => 'TRT / Reposição',
			'cyclePlanner.objectives.trt.desc' => 'Estabilidade hormonal contínua',
			'cyclePlanner.objectives.bulking.label' => 'Bulking / Volume',
			'cyclePlanner.objectives.bulking.desc' => 'Hipertrofia e ganho de massa',
			'cyclePlanner.objectives.cutting.label' => 'Cutting / Definição',
			'cyclePlanner.objectives.cutting.desc' => 'Preservação magra e definição',
			'cyclePlanner.objectives.cruising.label' => 'Cruising / Ponte',
			'cyclePlanner.objectives.cruising.desc' => 'Manutenção e recuperação de exames',
			'cyclePlanner.objectives.noCruisingFemale' => 'Mulheres NÃO fazem Cruising / Blast & Cruise devido ao risco de virilização acumulativa irreversível e supressão crônica do eixo HPO.',
			'cyclePlanner.objectives.noSuggestions' => 'Nenhuma sugestão disponível para este objetivo.',
			'cyclePlanner.objectives.apply' => 'Aplicar',
			'cyclePlanner.compounds.title' => ({required Object count}) => 'Substâncias / compostos do ciclo (${count})',
			'cyclePlanner.compounds.itemTitle' => ({required Object index}) => 'Composto #${index}',
			'cyclePlanner.compounds.substance' => 'Substância / éster',
			'cyclePlanner.compounds.dose' => 'Dose por aplicação (mg)',
			'cyclePlanner.compounds.frequency' => 'Frequência',
			'cyclePlanner.compounds.startWeek' => 'Semana início',
			'cyclePlanner.compounds.endWeek' => 'Semana fim',
			'cyclePlanner.compounds.frontload' => 'Aplicar frontload (dobrar a 1ª dose para atingir o nível estável mais rápido)',
			'cyclePlanner.compounds.remove' => 'Remover',
			'cyclePlanner.compounds.add' => 'Adicionar substância ao ciclo',
			'cyclePlanner.compounds.halfLife' => ({required Object days}) => 't½ ${days} d',
			'cyclePlanner.compounds.ratio' => ({required Object ratio}) => 'A:A ${ratio}',
			'cyclePlanner.frequencies.ed' => 'Todos os dias (ED)',
			'cyclePlanner.frequencies.eod' => 'Dia sim / dia não (DSDN / EOD)',
			'cyclePlanner.frequencies.e3d' => 'A cada 3 dias (E3D)',
			'cyclePlanner.frequencies.x3Week' => '3x por semana (Seg/Qua/Sex)',
			'cyclePlanner.frequencies.x2Week' => '2x por semana (Seg/Qui — E3.5D)',
			'cyclePlanner.frequencies.e4d' => 'A cada 4 dias (E4D)',
			'cyclePlanner.frequencies.e5d' => 'A cada 5 dias (E5D)',
			'cyclePlanner.frequencies.x1Week' => '1x por semana (E7D)',
			'cyclePlanner.frequencies.e10d' => 'A cada 10 dias (E10D)',
			'cyclePlanner.frequencies.e14d' => 'A cada 14 dias (E14D)',
			'cyclePlanner.categories.testosterone' => 'Testosteronas (base)',
			'cyclePlanner.categories.dht' => 'Derivados de DHT (injetáveis)',
			'cyclePlanner.categories.testosteroneDerivatives' => 'Derivados de testosterona',
			'cyclePlanner.categories.nor19' => '19-Nors (nandrolona e trembolona)',
			'cyclePlanner.categories.orals' => 'Orais (17-aa e DHT)',
			'cyclePlanner.categories.peptides' => 'GH e peptídeos',
			'cyclePlanner.actions.simulate' => 'Calcular e simular ciclo',
			'cyclePlanner.actions.clear' => 'Limpar',
			'cyclePlanner.actions.save' => 'Salvar',
			'cyclePlanner.actions.savedPlans' => 'Planos salvos',
			'cyclePlanner.actions.cancel' => 'Cancelar',
			'cyclePlanner.actions.confirm' => 'Confirmar',
			'cyclePlanner.actions.delete' => 'Excluir',
			'cyclePlanner.actions.retry' => 'Tentar novamente',
			'cyclePlanner.dialogs.clearTitle' => 'Limpar planejamento?',
			'cyclePlanner.dialogs.clearMessage' => 'Todos os compostos e o resultado atual serão descartados. Planos já salvos não são afetados.',
			'cyclePlanner.dialogs.deleteTitle' => 'Excluir planejamento?',
			'cyclePlanner.dialogs.deleteMessage' => ({required Object name}) => 'O plano "${name}" será excluído permanentemente. Esta ação não pode ser desfeita.',
			'cyclePlanner.dialogs.saveTitle' => 'Salvar planejamento',
			'cyclePlanner.dialogs.planName' => 'Nome do plano',
			'cyclePlanner.plans.title' => 'Planos salvos',
			'cyclePlanner.plans.empty' => 'Você ainda não salvou nenhum planejamento.',
			'cyclePlanner.plans.untitled' => 'Plano sem nome',
			'cyclePlanner.plans.itemsCount' => ({required Object count}) => '${count} compostos',
			'cyclePlanner.plans.saved' => 'Planejamento salvo.',
			'cyclePlanner.plans.deleted' => 'Planejamento excluído.',
			'cyclePlanner.plans.loaded' => 'Planejamento carregado. Toque em calcular para simular.',
			'cyclePlanner.validation.requiredField' => 'Obrigatório',
			'cyclePlanner.validation.positiveNumber' => 'Informe um número maior que zero',
			'cyclePlanner.validation.integer' => 'Informe um número inteiro (mín. 1)',
			'cyclePlanner.validation.endBeforeStart' => 'A semana final deve ser ≥ inicial',
			'cyclePlanner.validation.weightRange' => 'Peso entre 30 e 300 kg',
			'cyclePlanner.validation.noValidItems' => 'Nenhum composto válido para simular. Revise doses e semanas.',
			'cyclePlanner.validation.fixErrors' => 'Corrija os campos destacados antes de simular.',
			'cyclePlanner.errors.generic' => 'Ocorreu um erro inesperado.',
			'cyclePlanner.errors.loadCatalog' => 'Não foi possível carregar o catálogo de compostos.',
			'cyclePlanner.errors.notAuthenticated' => 'Entre na sua conta para salvar ou carregar planejamentos.',
			'cyclePlanner.errors.saveFailed' => 'Não foi possível salvar o planejamento.',
			'cyclePlanner.errors.loadFailed' => 'Não foi possível carregar os planejamentos.',
			'cyclePlanner.errors.deleteFailed' => 'Não foi possível excluir o planejamento.',
			'cyclePlanner.emptyResult.title' => 'Pronto para simular seu protocolo',
			'cyclePlanner.emptyResult.body' => 'Selecione sexo, via de aplicação e peso, escolha um ciclo sugerido ou monte seu stack e toque em "Calcular e simular ciclo" para gerar a curva farmacocinética, a oscilação pico-vale e os alertas.',
			'cyclePlanner.emptyResult.stale' => 'Os parâmetros mudaram desde o último cálculo. Toque em calcular para atualizar.',
			'cyclePlanner.summary.title' => 'Resumo do ciclo',
			'cyclePlanner.summary.profileRoute' => 'Perfil / via',
			'cyclePlanner.summary.profileRouteValue' => ({required Object sex, required Object weight, required Object route}) => '${sex} (${weight} kg) — ${route}',
			'cyclePlanner.summary.period' => 'Início / término',
			'cyclePlanner.summary.periodValue' => ({required Object start, required Object end}) => '${start} até ${end}',
			'cyclePlanner.summary.peakWeeklyDose' => 'Dose semanal total (pico)',
			'cyclePlanner.summary.peakWeeklyDoseValue' => ({required Object mg, required Object perKg}) => '${mg} mg (${perKg} mg/kg)',
			'cyclePlanner.summary.oscillation' => 'Oscilação pico-vale',
			'cyclePlanner.summary.oscillationValue' => ({required Object pct}) => '± ${pct}%',
			'cyclePlanner.summary.totalApplications' => 'Total de aplicações',
			'cyclePlanner.summary.totalApplicationsValue' => ({required Object injections, required Object orals, required Object total}) => '${injections} injeções / ${orals} doses orais (${total} no total)',
			'cyclePlanner.summary.longestHalfLife' => 'Maior meia-vida',
			'cyclePlanner.summary.longestHalfLifeValue' => ({required Object name, required Object days}) => '${name} (${days} dias)',
			'cyclePlanner.summary.longestHalfLifeScValue' => ({required Object name, required Object days}) => '${name} (${days} dias • SC estendida)',
			'cyclePlanner.summary.tpcStart' => 'Início estimado da TPC',
			'cyclePlanner.summary.tpcNotApplicable' => 'Não aplicável (sem supressão hormonal)',
			'cyclePlanner.summary.postCycleHpo' => ({required Object date}) => 'Pós-ciclo / retorno HPO (~${date})',
			'cyclePlanner.summary.indexes' => 'Índice de supressão / fígado oral',
			'cyclePlanner.summary.indexesValue' => ({required Object suppression, required Object liver}) => 'HPT: ${suppression} | Estresse hepático: ${liver}',
			'cyclePlanner.summary.peakExposure' => 'Pico de exposição modelada',
			'cyclePlanner.summary.peakExposureValue' => ({required Object mg}) => '${mg} mg ativos estimados',
			'cyclePlanner.risk.title' => 'Nível heurístico de risco e alertas',
			'cyclePlanner.risk.scoreLabel' => ({required Object level, required Object score}) => '${level} — ${score}/100',
			'cyclePlanner.risk.disclaimer' => 'Pontuação heurística de triagem educativa; exames de sangue (hemograma, perfil lipídico, enzimas hepáticas, E2, prolactina) e pressão arterial têm peso clínico superior.',
			'cyclePlanner.risk.alertsTitle' => 'Alertas heurísticos',
			'cyclePlanner.risk.levels.low' => 'Baixo',
			'cyclePlanner.risk.levels.moderate' => 'Moderado',
			'cyclePlanner.risk.levels.high' => 'Alto',
			'cyclePlanner.risk.levels.veryHigh' => 'Muito alto',
			'cyclePlanner.risk.severity.critical' => 'Crítico',
			'cyclePlanner.risk.severity.high' => 'Alto',
			'cyclePlanner.risk.severity.medium' => 'Atenção',
			'cyclePlanner.risk.severity.low' => 'Info',
			'cyclePlanner.risk.bars.suppression' => ({required Object value}) => 'Supressão HPT (índice ${value})',
			'cyclePlanner.risk.bars.liver' => ({required Object value}) => 'Sobrecarga hepática (${value})',
			'cyclePlanner.risk.bars.aromatization' => ({required Object label}) => 'Aromatização (${label})',
			'cyclePlanner.risk.bars.complexityOne' => 'Complexidade (1 composto)',
			'cyclePlanner.risk.bars.complexityMany' => ({required Object count}) => 'Complexidade (${count} compostos)',
			'cyclePlanner.risk.bars.fertility' => ({required Object label}) => 'Fertilidade (${label})',
			'cyclePlanner.risk.arom.none' => 'Nula (não aromatiza)',
			'cyclePlanner.risk.arom.lowE2' => 'Risco de E2 baixo (antiestrogênico)',
			'cyclePlanner.risk.arom.veryLow' => 'Muito baixa (modulada por DHT)',
			'cyclePlanner.risk.arom.mild' => 'Leve',
			'cyclePlanner.risk.arom.moderate' => 'Moderada / intermediária',
			'cyclePlanner.risk.arom.high' => 'Alta',
			'cyclePlanner.risk.arom.veryHigh' => 'Muito alta',
			'cyclePlanner.risk.fertility.none' => 'Sem impacto gonadal',
			'cyclePlanner.risk.fertility.severe' => ({required Object count}) => 'Severo — ${count} compostos 19-Nor',
			'cyclePlanner.risk.fertility.high19Nor' => ({required Object name}) => 'Alto — 19-Nor presente (${name})',
			'cyclePlanner.risk.fertility.modHighMale' => 'Moderado-alto (supressão de LH/FSH e espermatogênese)',
			'cyclePlanner.risk.fertility.modHighFemale' => 'Moderado-alto (supressão HPO / ovulação)',
			'cyclePlanner.risk.fertility.modMale' => 'Moderado (queda de LH/FSH — acompanhar o eixo)',
			'cyclePlanner.risk.fertility.modFemale' => 'Moderado (alteração do ciclo menstrual)',
			'cyclePlanner.risk.fertility.mild' => 'Leve a moderado (supressão parcial)',
			'cyclePlanner.flags.femaleContraindicated.title' => ({required Object names}) => 'Substância contraindicada para mulheres (${names})',
			'cyclePlanner.flags.femaleContraindicated.desc' => 'Conforme a documentação clínica (Guia Feminino), testosterona injetável, trembolona, Dianabol, Hemogenin e Superdrol causam virilização severa e potencialmente irreversível (engrossamento da voz, clitoromegalia, pelos faciais). Evite totalmente.',
			'cyclePlanner.flags.femaleStanozolol.title' => 'Stanozolol em mulheres — alto risco de virilização',
			'cyclePlanner.flags.femaleStanozolol.desc' => 'O Stanozolol apresenta alta taxa de virilização acumulativa, agressividade lipídica e ressecamento articular. É fortemente desaconselhado para o público feminino.',
			'cyclePlanner.flags.femaleStack.title' => ({required Object count}) => 'Empilhamento de ${count} substâncias em protocolo feminino',
			'cyclePlanner.flags.femaleStack.desc' => 'Regra de segurança feminina: nunca misture EAAs. Use apenas 1 substância por vez, em doses baixas e ciclos curtos (6–8 semanas), para identificar sinais precoces de virilização.',
			'cyclePlanner.flags.femaleLongDuration.title' => ({required Object weeks}) => 'Duração prolongada para mulheres (${weeks} semanas)',
			'cyclePlanner.flags.femaleLongDuration.desc' => 'Ciclos femininos costumam ser limitados a 6–8 semanas (máx. 10 em intermediárias) para reduzir a virilização acumulativa e facilitar o retorno do eixo HPO e da menstruação.',
			'cyclePlanner.flags.noTestosteroneBase.title' => 'Ausência de base de testosterona',
			'cyclePlanner.flags.noTestosteroneBase.desc' => 'O protocolo masculino inclui compostos supressivos sem uma base de testosterona. Isso costuma derrubar o estradiol (E2) e o DHT, causando queda de libido, fadiga e ressecamento articular.',
			'cyclePlanner.flags.double19Nor.title' => 'Combinação de dois 19-Nor (trembolona + nandrolona)',
			'cyclePlanner.flags.double19Nor.desc' => 'Misturar trembolona com Deca/NPP amplifica fortemente a elevação de prolactina, a atividade progestogênica, a supressão severa do eixo e os colaterais psicológicos/sexuais.',
			'cyclePlanner.flags.scHighVolume.title' => 'Aplicação subcutânea (SC) com volume elevado — atenção a nódulos',
			'cyclePlanner.flags.scHighVolume.desc' => 'A via SC desacelera a absorção e reduz picos/vales, porém volumes oleosos altos (>0,5–1 mL por ponto) no subcutâneo aumentam o risco de granulomas/nódulos oleosos. Considere fracionar em microdoses ou aplicar IM (90°) para volumes maiores.',
			'cyclePlanner.flags.scActive.title' => 'Aplicação subcutânea (SC) ativa — liberação mais lenta e estável',
			'cyclePlanner.flags.scActive.desc' => 'A via SC prolonga a meia-vida aparente (~+22%), suaviza oscilações pico-vale e reduz picos agudos de aromatização. Ideal para microdoses de até 0,5 mL por ponto.',
			'cyclePlanner.flags.has19Nor.title' => 'Presença de composto 19-Nor (prolactina e fertilidade)',
			'cyclePlanner.flags.has19Nor.desc' => ({required Object names}) => 'Você incluiu ${names}. Metabólitos 19-Nor causam supressão prolongada do eixo HPT/fertilidade e podem elevar a prolactina — monitore exames e considere HCG/acompanhamento médico se planejar TPC.',
			'cyclePlanner.flags.stackedOrals.title' => 'Empilhamento simultâneo de orais 17-aa',
			'cyclePlanner.flags.stackedOrals.desc' => ({required Object count}) => 'Foram detectados ${count} compostos hepatotóxicos (17-aa) usados ao mesmo tempo. Isso multiplica o estresse hepático (TGO/TGP/GGT) e piora o colesterol (HDL/LDL).',
			'cyclePlanner.flags.prolongedOral.title' => ({required Object weeks}) => 'Uso prolongado de hepatotóxico (${weeks} semanas)',
			'cyclePlanner.flags.prolongedOral.desc' => 'Compostos 17-alfa-alquilados costumam ser limitados a 4–6 semanas para reduzir o risco de colestase e elevação acentuada de enzimas hepáticas.',
			'cyclePlanner.flags.aromHigh.title' => ({required Object label}) => 'Aromatização ${label} (risco estrogênico elevado)',
			'cyclePlanner.flags.aromHigh.desc' => 'A combinação de doses aromatizantes eleva fortemente a probabilidade de estradiol (E2) alto, retenção hídrica, hipertensão e sensibilidade mamilar/ginecomastia. Monitore o E2 laboratorialmente antes de considerar ajuste de dose ou IA.',
			'cyclePlanner.flags.aromMedium.title' => ({required Object label}) => 'Aromatização ${label} — monitorar estradiol (E2)',
			'cyclePlanner.flags.aromMedium.desc' => ({required Object dose}) => 'Nesta faixa de dose (${dose} mg/sem), ocorre conversão relevante para estradiol (E2).',
			'cyclePlanner.flags.aromMedium.hint' => 'Aplicações 1x/semana IM geram picos maiores que aumentam a aromatização — fracionar em 2x/sem ou usar a via SC ajuda a estabilizar o E2.',
			'cyclePlanner.flags.aromMedium.descEnd' => 'Acompanhe o E2 em exames (relação T/E2 saudável entre 10:1 e 20:1) e os sinais clínicos.',
			'cyclePlanner.flags.e2Suppression.title' => 'Possível supressão excessiva de estradiol (E2)',
			'cyclePlanner.flags.e2Suppression.desc' => 'A proporção de derivados de DHT com efeito antiestrogênico (ex.: Primobolan/Masteron) frente à testosterona pode reduzir demais o E2, causando dor articular e baixa libido.',
			'cyclePlanner.flags.hptSuppressionFemale.title' => 'Supressão do eixo HPO e impacto no ciclo menstrual',
			'cyclePlanner.flags.hptSuppressionFemale.desc' => 'O uso de andrógenos exógenos inibe o eixo HPO (LH/FSH/estradiol), podendo atrasar ou interromper a menstruação. Programe pausa de 2–3 meses pós-ciclo e exames hormonais.',
			'cyclePlanner.flags.hptSuppressionMale.title' => 'Supressão do eixo HPT e impacto na fertilidade (espermatogênese)',
			'cyclePlanner.flags.hptSuppressionMale.desc' => 'Mesmo sem 19-Nors, a administração exógena de testosterona/EAAs zera LH e FSH, reduzindo a produção intratesticular e a contagem espermática (60–90% dos casos em 8–12 sem). Se deseja preservar a fertilidade, discuta HCG com seu médico e planeje a TPC ao término.',
			'cyclePlanner.flags.highWeeklyLoad.title' => ({required Object dose, required Object perKg}) => 'Carga semanal elevada (${dose} mg/sem — ${perKg} mg/kg)',
			'cyclePlanner.flags.highWeeklyLoad.desc' => 'Doses totais acima de 10 mg/kg/semana aumentam de forma significativa o risco cardiovascular (hematócrito, hipertensão, dislipidemia e remodelamento cardíaco).',
			'cyclePlanner.flags.ultraLongHalfLife.title' => ({required Object name, required Object days}) => 'Éster de meia-vida ultralonga (${name}: ${days} dias)',
			'cyclePlanner.flags.ultraLongHalfLife.desc' => 'Compostos com meia-vida ≥ 12 dias demoram várias semanas para atingir estabilidade e para sair do organismo antes de iniciar uma TPC efetiva.',
			'cyclePlanner.flags.conservative.title' => 'Perfil heurístico relativamente conservador',
			'cyclePlanner.flags.conservative.desc' => 'Nenhum alerta crítico de empilhamento extremo foi acionado. Ainda assim, exames laboratoriais periódicos e aferição de pressão arterial são indispensáveis.',
			'cyclePlanner.charts.exposureTitle' => 'Gráfico de exposição relativa',
			'cyclePlanner.charts.exposureHint' => 'Toque no gráfico para ver os valores. Toque na legenda para mostrar/ocultar curvas.',
			'cyclePlanner.charts.weeks' => 'Semanas',
			'cyclePlanner.charts.exposureAxis' => 'Exposição relativa (mg modelados)',
			'cyclePlanner.charts.endOfCycle' => 'Fim do ciclo',
			'cyclePlanner.charts.tpcStart' => 'Início TPC',
			'cyclePlanner.charts.zoom' => ({required Object from, required Object to}) => 'Zoom (semanas ${from}–${to})',
			'cyclePlanner.charts.resetZoom' => 'Restaurar zoom',
			'cyclePlanner.charts.totalStacked' => 'Exposição total empilhada',
			'cyclePlanner.charts.peakMg' => ({required Object mg}) => 'pico ${mg} mg',
			'cyclePlanner.charts.serumTitle' => 'Estimativa de testosterona total no exame de sangue (ng/dL)',
			'cyclePlanner.charts.serumAxis' => 'Testosterona total estimada (ng/dL)',
			'cyclePlanner.charts.serumNoBase' => 'A estimativa sérica só é exibida quando o ciclo inclui uma base de testosterona.',
			'cyclePlanner.charts.sensitivityTitle' => 'Sensibilidade individual',
			'cyclePlanner.charts.sensitivityHelp' => 'Ajuste em passos de 10% para calibrar a curva com seus exames reais (−50% menos sensível … +50% mais sensível).',
			'cyclePlanner.charts.sensitivityValue' => ({required Object pct}) => '${pct}%',
			'cyclePlanner.charts.lcms' => 'Testosterona real (LC-MS/MS)',
			'cyclePlanner.charts.immunoassay' => 'Imunoensaio / ECLIA (exame comum)',
			'cyclePlanner.charts.noCrossReactivity' => 'Sem reação cruzada relevante neste protocolo',
			'cyclePlanner.charts.crossReactivity' => ({required Object pct, required Object names}) => 'Reação cruzada: +${pct}% na média (${names})',
			'cyclePlanner.charts.peak' => 'Pico',
			'cyclePlanner.charts.stableAverage' => 'Média estável',
			'cyclePlanner.charts.trough' => 'Vale',
			'cyclePlanner.charts.physiologicalRange' => 'Faixa fisiológica (300–900 ng/dL)',
			'cyclePlanner.charts.variability' => 'Variabilidade individual (±20%)',
			'cyclePlanner.charts.crossLevel.veryHigh' => 'muito alta',
			'cyclePlanner.charts.crossLevel.moderate' => 'moderada',
			'cyclePlanner.charts.crossLevel.mild' => 'leve',
			'cyclePlanner.runs.title' => 'Resumo por composto',
			'cyclePlanner.runs.weeklyDose' => 'Dose semanal',
			'cyclePlanner.runs.totalDose' => 'Total no ciclo',
			'cyclePlanner.runs.applications' => 'Aplicações',
			'cyclePlanner.runs.halfLife' => 'Meia-vida efetiva',
			'cyclePlanner.runs.period' => 'Período',
			'cyclePlanner.runs.periodValue' => ({required Object start, required Object end}) => 'Sem. ${start} a ${end}',
			_ => null,
		};
	}
}
