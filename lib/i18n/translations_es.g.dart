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
class TranslationsEs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$notificacoes$es notificacoes = _Translations$notificacoes$es._(_root);
	@override late final _Translations$erros$es erros = _Translations$erros$es._(_root);
	@override late final _Translations$login$es login = _Translations$login$es._(_root);
	@override late final _Translations$perfil$es perfil = _Translations$perfil$es._(_root);
	@override late final _Translations$guia$es guia = _Translations$guia$es._(_root);
	@override late final _Translations$dashboard$es dashboard = _Translations$dashboard$es._(_root);
	@override late final _Translations$setup$es setup = _Translations$setup$es._(_root);
	@override late final _Translations$formulario$es formulario = _Translations$formulario$es._(_root);
	@override late final _Translations$cronograma$es cronograma = _Translations$cronograma$es._(_root);
	@override late final _Translations$guia_conteudo$es guia_conteudo = _Translations$guia_conteudo$es._(_root);
	@override late final _Translations$biometria$es biometria = _Translations$biometria$es._(_root);
	@override late final _Translations$visualizador$es visualizador = _Translations$visualizador$es._(_root);
	@override late final _Translations$geral$es geral = _Translations$geral$es._(_root);
	@override late final _Translations$calculadora$es calculadora = _Translations$calculadora$es._(_root);
	@override late final _Translations$simulador$es simulador = _Translations$simulador$es._(_root);
	@override late final _Translations$dashboard_alertas$es dashboard_alertas = _Translations$dashboard_alertas$es._(_root);
	@override late final _Translations$regioes$es regioes = _Translations$regioes$es._(_root);
	@override late final _Translations$formulario_extras$es formulario_extras = _Translations$formulario_extras$es._(_root);
	@override late final _Translations$exames$es exames = _Translations$exames$es._(_root);
	@override late final _Translations$complementos$es complementos = _Translations$complementos$es._(_root);
	@override late final _Translations$navegacao$es navegacao = _Translations$navegacao$es._(_root);
	@override late final _Translations$evolucao$es evolucao = _Translations$evolucao$es._(_root);
	@override late final _Translations$cronograma_modal$es cronograma_modal = _Translations$cronograma_modal$es._(_root);
	@override late final _Translations$pro$es pro = _Translations$pro$es._(_root);
	@override late final _Translations$pressao$es pressao = _Translations$pressao$es._(_root);
	@override late final _Translations$clinico$es clinico = _Translations$clinico$es._(_root);
	@override late final _Translations$lab_engine$es lab_engine = _Translations$lab_engine$es._(_root);
	@override late final _Translations$interferencias$es interferencias = _Translations$interferencias$es._(_root);
}

// Path: notificacoes
class _Translations$notificacoes$es extends Translations$notificacoes$pt {
	_Translations$notificacoes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo_injecao => '¡Día de Inyección! 💉';
	@override String corpo_injecao({required Object medicamento, required Object local}) => 'Hoy es el día de aplicar ${medicamento} (${local}).';
}

// Path: erros
class _Translations$erros$es extends Translations$erros$pt {
	_Translations$erros$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get sem_internet => 'Verifique su conexión a internet e intente de nuevo.';
	@override String get falha_app => 'Error al iniciar la aplicación';
}

// Path: login
class _Translations$login$es extends Translations$login$pt {
	_Translations$login$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Control de Inyectables';
	@override String get email => 'Correo electrónico';
	@override String get senha => 'Contraseña';
	@override String get entrar => 'ENTRAR';
	@override String get criar_conta => 'CREAR NUEVA CUENTA';
	@override String get esqueci_senha => 'Olvidé mi contraseña';
}

// Path: perfil
class _Translations$perfil$es extends Translations$perfil$pt {
	_Translations$perfil$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Mi Perfil';
	@override String get idioma => 'Idioma';
	@override String get dados_biologicos => 'Datos Biológicos';
	@override String get descricao_biologicos => 'Esta información es esencial para que la aplicación cruce su edad, sexo biológico y peso, generando paneles de análisis clínicos precisos y seguros.';
	@override String get nome => 'Nombre Completo';
	@override String get peso => 'Peso (kg)';
	@override String get sexo => 'Sexo Biológico';
	@override String get data_nascimento => 'Fecha de Nacimiento (DD/MM/AAAA)';
	@override String get btn_salvar => 'GUARDAR PERFIL';
	@override String get msg_sucesso => '¡Perfil guardado con éxito!';
	@override String get msg_erro => 'Error al guardar: ';
	@override String get erro_sexo => 'Por favor, seleccione el sexo biológico.';
	@override String get erro_data => 'Ingrese una fecha de nacimiento válida (DD/MM/AAAA).';
}

// Path: guia
class _Translations$guia$es extends Translations$guia$pt {
	_Translations$guia$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Guía y Términos de Uso';
	@override String get aviso_scroll => '⬇️ Desplácese hasta el final para habilitar la aceptación.';
	@override String get texto_aceite => 'Declaro que he leído las instrucciones, soy consciente de los riesgos médicos y acepto los Términos de Responsabilidad e Isención.';
	@override String get btn_aceitar => 'ESTOY CONSCIENTE Y ACEPTO';
	@override String get msg_sucesso => '¡Términos aceptados y registrados. Acceso concedido!';
	@override String get msg_erro => 'Error al registrar: ';
	@override String get tooltip_sair => 'Salir de la App';
}

// Path: dashboard
class _Translations$dashboard$es extends Translations$dashboard$pt {
	_Translations$dashboard$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Tratamiento';
	@override String get resumo_clinico => 'Resumen Clínico';
	@override String get proxima_aplicacao => 'Próxima Inyección';
	@override String get ultima_aplicacao => 'Última Inyección';
	@override String get gerir_medicamentos => 'GESTIONAR MEDICAMENTOS';
	@override String get nenhuma_aplicacao => 'No hay inyecciones futuras programadas.';
	@override String get nenhum_historico => 'No hay historial de aplicaciones.';
	@override String get peptidedb_subtitulo => 'Base clínica de 117 compuestos, mezclas y asistente IA.';
}

// Path: setup
class _Translations$setup$es extends Translations$setup$pt {
	_Translations$setup$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Banco de Medicamentos';
	@override String get btn_novo => 'NUEVO';
	@override String get nenhum_medicamento => 'No hay medicamentos configurados.';
	@override String get simulador_titulo => 'Simulador de Ciclos';
	@override String get simulador_subtitulo => 'Planifique sus protocolos y visualice la liberación en sangre.';
}

// Path: formulario
class _Translations$formulario$es extends Translations$formulario$pt {
	_Translations$formulario$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo_novo => 'Nuevo Medicamento';
	@override String get titulo_editar => 'Editar Medicamento';
	@override String get btn_atualizar => 'ACTUALIZAR MEDICAMENTO';
	@override String get btn_guardar => 'GUARDAR MEDICAMENTO';
	@override String get btn_arquivar => 'FINALIZAR TRATAMIENTO (ARCHIVAR)';
	@override String get campo_mix => 'Mix Seleccionado';
	@override String get campo_medicamento => 'Medicamento (Escribir)';
	@override String get campo_catalogo => 'Catálogo (Buscar...)';
	@override String get btn_novo_catalogo => 'NUEVO';
	@override String get btn_abrir_catalogo => 'CATÁLOGO';
	@override String get btn_criar_mix => 'CREAR MIX';
	@override String get modo_mix_titulo => 'MODO MIX ACTIVADO';
	@override String get modo_mix_editar => 'Puede cambiar Intervalo, Jeringa y Sitios libremente. Para cambiar DOSIS base, haga clic en DESARMAR MIX.';
	@override String get modo_mix_novo => 'Intervalo, Jeringa y Región fueron importados automáticamente.';
	@override String get campo_intervalo => 'Intervalo (días)';
	@override String get qtd_curto => 'Cant. Viales';
	@override String get vol_curto => 'Vol. (mL)';
	@override String get conc_curto => 'Conc. (mg/mL)';
	@override String get campo_dose_semanal => 'Dosis Semanal';
	@override String get campo_unidade => 'Unidad';
	@override String get resultado_dose => 'Dosis Calculada por Inyección:';
	@override String get resultado_vazio => 'Esperando valores...';
	@override String get campo_seringa => 'Jeringa (UI)';
	@override String get campo_locais => 'Sitios de Rotación';
	@override String get campo_data => 'Fecha de Inicio';
	@override String get campo_hora => 'Hora de Aplicación';
	@override String get freq_intervalo => 'Intervalo (Días)';
	@override String get freq_dias_semana => 'Días de la Semana';
	@override Map<String, String> get dias_semana => {
		'1': 'Lun',
		'2': 'Mar',
		'3': 'Mié',
		'4': 'Jue',
		'5': 'Vie',
		'6': 'Sáb',
		'7': 'Dom',
	};
}

// Path: cronograma
class _Translations$cronograma$es extends Translations$cronograma$pt {
	_Translations$cronograma$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String titulo({required Object nome}) => 'Cronograma: ${nome}';
	@override String get btn_gerar_novo => 'GENERAR NUEVO CICLO';
	@override String get nenhum_gerado => 'No hay cronograma generado aún.';
	@override String get btn_gerar => 'GENERAR CRONOGRAMA';
	@override String info_seringa({required Object seringa, required Object intervalo}) => 'Jeringa: ${seringa} UI | Intervalo: ${intervalo} días';
}

// Path: guia_conteudo
class _Translations$guia_conteudo$es extends Translations$guia_conteudo$pt {
	_Translations$guia_conteudo$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get termos_titulo => '⚖️ TÉRMINOS DE RESPONSABILIDAD Y PRIVACIDAD';
	@override String get termos_texto => 'Al usar Control de Inyectables, el usuario declara estar plenamente consciente de que:\n\n1. El usuario asume TOTAL y exclusiva responsabilidad por las dosis, mezclas (Mix), saldos de frasco y protocolos generados.\n2. CodeVibe Studio NO se responsabiliza por errores de llenado o cálculos equivocados generados por datos incorrectos.\n3. El "Panel de Exámenes", la "Evolución Clínica" (alertas, semáforo y gráficos), el "Diario de Presión Arterial (AMPA)" (clasificaciones SBC 2025 y promedios), el "Simulador de Ciclos", el módulo "PeptideDB BR" (catálogo y Mezclas y Alertas) y el "Asistente Clínico IA" son herramientas exclusivamente informativas, educativas y matemáticas de apoyo al análisis. NO tienen valor de diagnóstico, prescripción o consejo médico. Los exámenes de imagen con radiación o contraste yodado (como la Angiotomografía Coronaria) dependen exclusivamente de orden médica y evaluación previa de función renal y alergias.\n4. Privacidad y Uso de IA: Sus registros de salud se almacenan de forma privada con aislamiento individual de acceso y nunca se venden ni comparten con terceros. Al utilizar el Asistente Clínico IA, solo el texto de la consulta se envía de forma cifrada a servidores externos (Vercel y API de Google Gemini) exclusivamente para generar la respuesta. Aunque la app oculta automáticamente identificadores, teléfonos y correos, está prohibido ingresar datos identificables de pacientes en las consultas. Puede editar o eliminar sus registros en cualquier momento.\n5. Plan PRO y Suscripciones: Las funciones avanzadas pueden requerir una suscripción PRO o compra vitalicia. Los cobros, renovaciones automáticas, cancelaciones y reembolsos son gestionados exclusivamente por Google Play Store según sus políticas.\n6. El usuario exime a los creadores de cualquier complicación clínica derivada del uso de esta herramienta organizativa.';
	@override String get aviso_titulo => '🚨 AVISO MÉDICO IMPORTANTE';
	@override String get aviso_texto => 'Esta aplicación es exclusivamente una herramienta de apoyo logístico y matemático. NO SUSTITUYE LA ORIENTACIÓN MÉDICA.\n\n• La app no receta, no prescribe y no recomienda tratamientos.\n• Ante cualquier marcador alterado en Evolución Clínica o promedio elevado en el Diario de Presión Arterial (AMPA), lleve el informe a su médico para evaluación.\n• En caso de presión muy elevada (ej.: ≥ 180×110 mmHg), dolor en el pecho, falta de aire, dolor extremo, fiebre, enrojecimiento intenso o cualquier malestar, BUSQUE UNA EMERGENCIA HOSPITALARIA INMEDIATAMENTE.\n• Nunca inicie, titule o altere dosis sin el conocimiento y autorización de su profesional de salud.';
	@override String get higiene_titulo => '🧼 HIGIENE Y ASEPSIA';
	@override String get higiene_texto => 'La falta de higiene puede causar infecciones graves y abscesos. Siga estrictamente:\n\n• Lávese las manos con agua y jabón antes de tocar los materiales.\n• Limpie la goma del vial con algodón y Alcohol al 70%.\n• Realice la asepsia de la piel con Alcohol al 70% y deje secar al aire antes de perforar.\n• Utilice SOLO jeringas y agujas estériles, de un solo uso (desechables).\n• Deseche los objetos punzantes en un contenedor rígido adecuado.';
	@override String get como_usar_titulo => '📱 CÓMO USAR LA APLICACIÓN';
	@override String get como_usar_texto => '• Inicio (Resumen Clínico): Prioridad dinámica que destaca su Próxima y Última Inyección arriba, subiendo alertas de exámenes solo cuando requieran acción.\n\n• Banco de Medicamentos y Cronograma Inteligente: Registre sus viales, sitios de rotación y genere ciclos por Frasco entero, Semanas, Meses o Inyecciones. Al generar un nuevo ciclo, la app descuenta automáticamente el volumen ya aplicado, permitiendo continuar el frasco actual (ideal para titulación de dosis) o iniciar uno nuevo.\n\n• Evolución Clínica y Presión Arterial (AMPA): Registre análisis de sangre, bioimpedancia/medidas y mediciones diarias de presión arterial (Sistólica, Diastólica, Pulso y medicamentos orales). Siga alertas clínicas, promedios semanales, gráficos evolutivos y envíe informes limpios por correo o copia a su médico.\n\n• Calculadoras y Simulador de Ciclos: Use el Asistente de Reconstitución, la Jeringa Virtual y el Simulador Farmacocinético para visualizar curvas teóricas de liberación.\n\n• Mix Seguro: Agrupe compuestos compatibles en la misma jeringa con suma automática de volúmenes.\n\n• PeptideDB BR, Mezclas y Asistente IA: Consulte fichas técnicas de péptidos y hormonas (evidencia, farmacocinética, protocolos y reconstitución con acceso directo a la calculadora), verifique alertas de interacción entre compuestos y resuelva dudas técnicas con el Asistente Clínico IA (sin ingresar datos de pacientes).';
	@override String get cerebro_titulo => '🧬 CEREBRO ANALÍTICO Y EXÁMENES';
	@override String get cerebro_texto => 'La aplicación cuenta con un Motor Predictivo de seguridad (Motor 2.0):\n\n• Perfil Biométrico: Cruza sexo biológico, edad, peso y protocolo activo para sugerir exámenes relevantes para discusión médica (evitando pruebas redundantes), con envío directo por correo o copia.\n\n• Periodicidad Inteligente (Baseline, 90, 180 y 365 días): Organiza los exámenes por vigencia real — incluyendo Lp(a) 1 vez en la vida, Cistatina C opcional para atletas con alta masa muscular y tamizaje cardiológico/imagen (como Angiotomografía cada 3–5 años bajo criterio médico). Al confirmar la recolección, oculta automáticamente los que aún están vigentes.\n\n• Protocolos de Preparación: Activa el Checklist Pre-Examen de sangre (Ayuno, Pausa de Entrenamiento/CPK, Reposo Pélvico), ventanas del Ciclo Menstrual para el perfil femenino y preparación específica para Angiotomografía (Creatinina reciente, ayuno de 4h y 24h sin cafeína). \n\n• Interferencias Medicamentosas en Exámenes: Al registrar sus Medicaciones Orales / Adyuvantes Continuos en la pestaña Tratamiento (como Finasterida, Dutasterida, Biotina, Creatina o Metformina), la app cruza estos datos con sus inyectables para alertar sobre posibles falsos positivos o falsos negativos en análisis de laboratorio (ej.: reducción del PSA por inhibidores de la 5-alfa-reductasa o reactividad cruzada en inmunoensayos). Estos avisos son educativos y no sustituyen la evaluación médica; informe siempre todas las sustancias en uso a su médico y al laboratorio.';
	@override String get notificacoes_titulo => '🔔 MOTOR DE NOTIFICACIONES NATIVAS';
	@override String get notificacoes_texto => 'Para garantizar el máximo rendimiento y ahorrar batería, nuestro motor adopta una arquitectura silenciosa:\n\n• Fila Anti-Spam: Los dispositivos recientes limitan las alarmas por app. Por ello, la app programa automáticamente las próximas 60 inyecciones y renueva la fila a medida que marca las dosis completadas.\n\n• Consejo para Android: Para evitar retrasos o bloqueos del sistema, mantenga en Configuración → Aplicaciones → Control de Inyectables la Batería en "Sin restricciones" y "Alarmas y recordatorios" permitidos.';
	@override String get seringas_titulo => '💉 GUÍA DE JERINGAS Y AGUJAS';
	@override String get seringas_subtitulo => 'Entienda el material adecuado para cada aplicación:';
	@override String get seringas_btn => 'Ver Agujas y Jeringas';
	@override String get seringas_texto1 => '💉 AGUJAS RECOMENDADAS:';
	@override String get seringas_texto2 => '• Subcutánea (SC - Grasa): Agujas cortas y finas, ej: 13x0.45mm o 13x0.3mm (marrón/gris). Aplicada en ángulo de 90° o 45° dependiendo del tejido adiposo.\n• Intramuscular (IM - Músculo): Agujas largas para alcanzar el músculo, ej: 25x0.7mm o 30x0.7mm (negro/azul) y para volúmenes mayores 25x0.8mm (verde). Aplicar en ángulo de 90°.';
	@override String get seringas_texto3 => '🧪 JERINGAS Y ESCALAS:';
	@override String get seringas_texto4 => '• Jeringas de Insulina (100 UI = 1 mL): Escala detallada. 10 UI equivale a 0.1 mL. Ideal para microdosis subcutáneas de alta precisión.\n• Jeringas de 3 mL o 5 mL: Usadas para aplicaciones intramusculares que requieren un mayor volumen de diluyente o aceite.';
	@override String get mapas_titulo => '🗺️ MAPA DE PUNTOS DE APLICACIÓN';
	@override String get mapas_alerta_titulo => 'ACTUALIZACIÓN CLÍNICA (IM)';
	@override String get mapas_alerta_texto => '✅ El Ventroglúteo es hoy considerado el estándar de oro y el sitio más seguro para inyecciones intramusculares, por estar totalmente libre de grandes vasos y nervios.\n\n❌ El antiguo "Dorsoglúteo" (cuadrante superior externo) está siendo abandonado en la práctica clínica actual. Ofrece un alto riesgo de lesión del nervio ciático y presenta más riesgos que beneficios.';
	@override String get mapas_subtitulo => 'Haga clic en la región para ver las ubicaciones exactas y rotar correctamente:';
	@override String get mapas_btn1 => 'Puntos del Vientre (8 Puntos)';
	@override String get mapas_btn2 => 'Puntos de los Flancos (9 Puntos)';
	@override String get mapas_btn3 => 'Puntos de los Glúteos (Ventro/Dorso)';
	@override String get mapas_btn4 => 'Puntos del Muslo (Vasto Lateral)';
	@override String get mapas_btn5 => 'Puntos del Deltoides (Brazo)';
	@override String get dicionario_titulo => '📖 DICCIONARIO GYM Y CLÍNICO';
	@override String get dicionario_subtitulo => 'El dialecto de los gimnasios y tratamientos, traducido directamente:';
	@override String get dic_cat1 => '💪 SOBRE EL FÍSICO (CUERPO)';
	@override String get dic_cat2 => '🏋️ SOBRE EL ENTRENAMIENTO';
	@override String get dic_cat3 => '🥦 SOBRE LA DIETA';
	@override String get dic_cat4 => '💉 SOBRE LOS INYECTABLES Y "ADITIVOS"';
}

// Path: biometria
class _Translations$biometria$es extends Translations$biometria$pt {
	_Translations$biometria$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get motivo => 'Desbloquee para acceder a sus datos clínicos';
	@override String get erro_cancelado => 'Biometría cancelada. Intente de nuevo o use la contraseña de la App.';
	@override String get erro_sensor => 'Error en el sensor biométrico.';
	@override String get titulo => 'Aplicación Bloqueada';
	@override String get subtitulo => 'Protegiendo su historial clínico...';
	@override String get btn_biometria => 'USAR BIOMETRÍA';
	@override String get btn_senha => 'ACCEDER CON CONTRASEÑA DE LA APP';
}

// Path: visualizador
class _Translations$visualizador$es extends Translations$visualizador$pt {
	_Translations$visualizador$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get erro_imagem => 'Imagen no encontrada.';
}

// Path: geral
class _Translations$geral$es extends Translations$geral$pt {
	_Translations$geral$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get sim => 'Sí';
	@override String get nao => 'No';
	@override String get ok => 'OK';
	@override String get cancelar => 'Cancelar';
}

// Path: calculadora
class _Translations$calculadora$es extends Translations$calculadora$pt {
	_Translations$calculadora$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Calculadora de Inyectables';
	@override String get limpar => 'Limpiar Todo';
	@override String get aviso => '⚠️ Herramienta educativa. Confirme dosis con un profesional de la salud.';
	@override String get volume => 'Volumen Vial (mL)';
	@override String get concentracao => 'Concentración';
	@override String get assistente => 'Asistente de Reconstitución';
	@override String get dose_semanal => 'Dosis Semanal';
	@override String get intervalo => 'Intervalo (días)';
	@override String get unidade => 'Unidad';
	@override String get seringa => 'Jeringa (UI)';
	@override String get resultados => 'Resultados';
	@override String get selecoes_vazias => 'Haga las selecciones arriba para calcular la cantidad de fluido a extraer para la dosis deseada.';
	@override String get res_para_dose => 'Para la dosis de ';
	@override String get res_aspire => ', aspire el contenido de la jeringa hasta: ';
	@override String get res_ou => ' mL o ';
	@override String get res_unidades => ' unidades.';
	@override String get res_conc => 'Concentración del vial reconstituido:\n';
	@override String get res_contem => 'El vial contiene ';
	@override String get res_doses => ' dosis';
	@override String get res_de => ' de ';
	@override String get res_cada => ' cada una.';
	@override String get diluicao_titulo => 'Calculadora de Dilución';
	@override String get diluicao_desc => '¿Desea calcular la reconstitución o descubrir la concentración de un vial?\n\nEsto calculará automáticamente la Concentración cruzando la Masa Total de la sustancia con la cantidad de líquido.';
	@override String get diluicao_aviso_po => 'Use solo para viales en polvo/liofilizados (ej: péptidos de 10 mg que requieren dilución). Si el vial ya viene listo con la concentración por mL (ej: 250 mg/mL), haga clic en No y escriba directamente en Conc. (mg/mL).';
	@override String alerta_volume_seringa({required Object vol, required Object max}) => 'El volumen (${vol} mL) excede la capacidad de la jeringa seleccionada (${max} mL).';
	@override String get passo1 => 'Cálculo\nPASO 1 DE 2:';
	@override String get passo1_label => 'Total de la Sustancia (mg)';
	@override String get passo1_hint => 'Ej: 5 (para viales de 5mg)';
	@override String get passo2 => 'Cálculo\nPASO 2 DE 2:';
	@override String get passo2_label => 'Volumen del Líquido (mL)';
	@override String get passo2_hint => '¿Cuántos mL totales tiene el vial?';
	@override String get msg_sucesso => '¡Dilución calculada con éxito!';
	@override String get msg_invalido => 'Valores inválidos.';
	@override String get simulador_titulo => 'Simulador de Liberación (Farmacocinética)';
	@override String get simulador_desc => 'Prueba: 2 inyecciones de 250mg de Enantato (Día 0 y Día 7)';
	@override String get substancia_pesquisar => 'Sustancia (Buscar...)';
	@override String simulador_resumo({required Object dose, required Object substancia, required Object dias}) => 'Simulación: ${dose} de ${substancia} cada ${dias} día(s) (35 días)';
	@override String get simulador_vazio_desc => 'Complete los campos de arriba para ver la curva de liberación.';
	@override String get simulador_vazio_box => 'Complete los campos de arriba para generar la curva de liberación.';
}

// Path: simulador
class _Translations$simulador$es extends Translations$simulador$pt {
	_Translations$simulador$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Simulador de Ciclos';
	@override String get subtitulo => 'Elabore su protocolo';
	@override String get nome_ciclo => 'Nombre del Ciclo (opcional)';
	@override String get duracao => 'Duración';
	@override String semanas({required Object s}) => '${s} semanas';
	@override String get composto_title => 'Compuesto(s)';
	@override String composto_n({required Object n}) => 'Compuesto #${n}';
	@override String get remover => 'Eliminar Compuesto';
	@override String get dose => 'Dosis (mg)';
	@override String get categoria => 'Categoría';
	@override String get selecione => 'Seleccione el compuesto';
	@override String get esquema => 'Esquema de dosificación (Programar)';
	@override String get freq_1 => 'Diariamente';
	@override String get freq_2 => 'Un día sí, un día no';
	@override String get freq_3 => 'Cada 3 días';
	@override String get freq_4 => 'Cada 4 días';
	@override String get freq_5 => 'Cada 5 días';
	@override String get freq_7 => 'Cada 7 días (1x/sem)';
	@override String get freq_14 => 'Cada 14 días';
	@override String get de_sem => 'De (Semana)';
	@override String get ate_sem => 'Hasta (Semana)';
	@override String semana_n({required Object s}) => 'Semana ${s}';
	@override String get btn_trama => 'Simular';
	@override String get btn_adicionar => 'Añadir Compuesto';
	@override String get btn_reiniciar => 'Reiniciar';
	@override String get grafico_titulo => 'Liberación Diaria de Fármaco Activo (mg)';
	@override String get grafico_nota => 'Nota: La línea representa los miligramos efectivos liberados en la sangre cada día, aplicando el principio de superposición (acumulación) y el peso del éster.';
}

// Path: dashboard_alertas
class _Translations$dashboard_alertas$es extends Translations$dashboard_alertas$pt {
	_Translations$dashboard_alertas$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String atencao_coleta({required Object dias}) => '¡Atención! Recolección en ${dias} día(s)';
	@override String get texto_protecao => 'Su período de protección biométrica ha comenzado. Abra la lista de verificación clínica para no invalidar los resultados.';
	@override String get btn_abrir_checklist => 'ABRIR LISTA CLÍNICA';
	@override String get coleta_agendada => 'Recolección Programada';
	@override String texto_exames({required Object dias, required Object data}) => 'Tiene exámenes programados para dentro de ${dias} días (${data}).';
	@override String get btn_ver_painel => 'VER PANEL Y REPROGRAMAR';
	@override String get label_mix => 'Mix: ';
	@override String get label_data => 'Fecha: ';
	@override String get label_local => 'Sitio: ';
	@override String get label_dose => 'Dosis: ';
}

// Path: regioes
class _Translations$regioes$es extends Translations$regioes$pt {
	_Translations$regioes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get selecione => 'Seleccione los Sitios';
	@override String get nenhum => 'Ninguno';
	@override String selecionados({required Object qtd}) => '${qtd} seleccionado(s)';
	@override String get confirmar => 'CONFIRMAR';
	@override String get cancelar => 'Cancelar';
	@override String get ventro_gluteo => 'Ventroglúteo (IM)';
	@override String get vasto_lateral => 'Vasto Lateral (IM)';
	@override String get deltoide => 'Deltoides (IM)';
	@override String get gluteo_superior => 'Glúteo Superior (IM)';
	@override String get barriga => 'Vientre (SC)';
	@override String get flanco => 'Flanco (SC)';
	@override String get perna_anterior => 'Pierna Anterior (SC)';
	@override String get braco_triceps => 'Tríceps (SC)';
}

// Path: formulario_extras
class _Translations$formulario_extras$es extends Translations$formulario_extras$pt {
	_Translations$formulario_extras$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get dialogo_rotulo_titulo => 'Llenado Seguro';
	@override String get dialogo_rotulo_desc => '¿Desea utilizar la Calculadora automática de Etiquetas?\n\nEsto evita errores en la conversión de medicamentos como Tirzepatida o Semaglutida.';
	@override String get seringa_30 => '30 UI (0.3 mL)';
	@override String get seringa_50 => '50 UI (0.5 mL)';
	@override String get seringa_100 => '100 UI (1 mL)';
	@override String get seringa_3ml => 'Jeringa de 3 mL';
	@override String get seringa_5ml => 'Jeringa de 5 mL';
	@override String get assistente => 'Asistente';
}

// Path: exames
class _Translations$exames$es extends Translations$exames$pt {
	_Translations$exames$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get checklist_titulo => 'Protocolo Pre-Examen';
	@override String get checklist_subtitulo => 'Confirme las reglas a continuación para evitar falsos positivos en sus resultados hormonales.';
	@override String get item1_tit => '1. Ayuno Estricto (8 a 12h)';
	@override String get item1_desc => 'Obligatorio para Insulina Basal y Glucemia. Máx 14h. ¡Beba mucha agua, está permitida!';
	@override String get item2_tit => '2. Pausa de Entrenamiento (48h)';
	@override String get item2_desc => 'Suspenda las pesas. Las microlesiones elevan falsamente la CPK, Creatinina y AST.';
	@override String get item3_tit => '3. Reposo Pélvico (72h)';
	@override String get item3_desc => 'Sin eyaculación (evita picos falsos de Prolactina y PSA). No ande en moto o bicicleta.';
	@override String get item3_tit_fem => '3. Ventana del Ciclo Menstrual';
	@override String get item3_desc_fem => 'LH, FSH y Estradiol: entre el 2º y el 5º día del ciclo (fase folicular). Progesterona: cerca de 7 días antes de la menstruación esperada (fase lútea).';
	@override String get item4_tit => '4. Protección Hepática (72h)';
	@override String get item4_desc => 'Cero alcohol para no generar picos agudos de GGT, Triglicéridos e inflamación sistémica.';
	@override String get item5_tit => '5. Horario de Recolección';
	@override String get item5_desc => 'Recolección estricta entre 07h y 09h AM para captar Testosterona, TSH y Prolactina en su pico basal.';
	@override String get item6_tit => '6. Fidelidad al Ciclo';
	@override String get item6_desc => 'No pause ni retrase las inyecciones en la app. El examen debe reflejar la cinética hormonal real.';
	@override String get btn_confirmar => 'CONFIRMAR CHECKLIST';
	@override String get painel_titulo => 'Sugerencia de Laboratorio';
	@override String get painel_subtitulo => 'Lista personalizada cruzando sexo biológico, edad, peso y protocolo activo.';
	@override String get btn_agendar => 'PROGRAMAR FECHA DE RECOLECCIÓN';
	@override String get btn_ja_fiz => 'YA HICE LA RECOLECCIÓN';
	@override String get btn_copiar_medico => 'COPIAR LISTA PARA EL MÉDICO';
	@override String get btn_enviar_email => 'ENVIAR A MI CORREO';
	@override String get msg_selecione_bloco => 'Seleccione al menos un bloque de exámenes.';
	@override String get email_assunto => 'Sugerencia de Exámenes - Control de Inyectables';
	@override String get msg_copiado => '¡Lista copiada! Péguela en un mensaje o llévela a su consulta.';
	@override String get aviso_clinico => 'Aviso: Sugerencia informativa para discusión médica. No sustituye la evaluación profesional; su médico puede ajustar los intervalos.';
	@override String get sec_laboratoriais => 'Laboratorio';
	@override String get sec_protocolo => 'Específicos del Protocolo';
	@override String get sec_ponderal => 'Perfil Ponderal y Metabólico';
	@override String get sec_cardiologicos => 'Cardiológicos';
	@override String get sec_imagem => 'Imagen y Tamizaje';
	@override String get primeiro_exame => '1er Examen';
	@override String get periodicidade => 'Periodicidad';
	@override late final _Translations$exames$nomes$es nomes = _Translations$exames$nomes$es._(_root);
}

// Path: complementos
class _Translations$complementos$es extends Translations$complementos$pt {
	_Translations$complementos$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String intervalo_cada({required Object dias}) => 'Intervalo: Cada ${dias} días';
	@override String get masculino => 'Masculino';
	@override String get feminino => 'Femenino';
	@override String get selecione_erro => 'Seleccione';
	@override String seringa_intervalo({required Object seringa, required Object dias}) => 'Jeringa: ${seringa} UI | Intervalo: ${dias} días';
}

// Path: navegacao
class _Translations$navegacao$es extends Translations$navegacao$pt {
	_Translations$navegacao$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get inicio => 'Inicio';
	@override String get tratamento => 'Tratamiento';
	@override String get ferramentas => 'Herramientas';
	@override String get perfil => 'Perfil';
}

// Path: evolucao
class _Translations$evolucao$es extends Translations$evolucao$pt {
	_Translations$evolucao$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Evolución Clínica';
	@override String get card_subtitulo => 'Historial de exámenes, alertas, bioimpedancia y gráficos.';
	@override String get aba_alertas => 'Alertas';
	@override String get aba_tabela => 'Tabla';
	@override String get aba_graficos => 'Gráficos';
	@override String get btn_registrar => 'Registrar';
	@override String get btn_salvar => 'GUARDAR REGISTRO';
	@override String get modal_novo => 'Nuevo Registro Clínico';
	@override String get modal_editar => 'Editar Registro Clínico';
	@override String get tipo_sangue => 'Análisis de Sangre';
	@override String get tipo_corpo => 'Bioimpedancia / Medidas';
	@override String get data_registro => 'Fecha del Registro';
	@override String get instrucao_laudo => 'Complete solo los marcadores presentes en su informe:';
	@override String get obs_opcional => 'Observaciones (opcional)';
	@override String get sem_resultados => 'Aún no hay resultados registrados';
	@override String get sem_resultados_desc => 'Toque el botón de abajo para registrar su primer análisis de sangre o bioimpedancia y seguir su evolución.';
	@override String get tudo_na_faixa => 'Último Examen: Todo en Rango';
	@override String get ultima_bio => 'Última Bioimpedancia';
	@override String get historico_titulo => 'Historial de Registros';
	@override String get sem_categoria => 'Sin registros en esta categoría.';
	@override String get escolha_marcador => 'Seleccione el Marcador';
	@override String get sem_dados_marcador => 'No hay datos registrados para este marcador.';
	@override String get tooltip_email => 'Enviar informe a mi correo';
	@override String get tooltip_copiar => 'Copiar informe para el médico';
	@override String get msg_copiado => '¡Informe copiado! Péguelo en un mensaje o llévelo a su consulta.';
	@override String get msg_salvo => '¡Registro guardado con éxito!';
	@override String get msg_excluido => '¡Registro eliminado con éxito!';
	@override String get excluir_titulo => 'Eliminar Registro';
	@override String get excluir_desc => '¿Está seguro de que desea eliminar este registro clínico? Esta acción no se puede deshacer.';
	@override String get btn_excluir => 'Eliminar';
	@override String alertas_titulo({required Object qtd}) => '${qtd} Marcador(es) para Evaluación Médica';
	@override String label_data({required Object data}) => 'Fecha: ${data}';
	@override String protocolo_data({required Object protocolo}) => 'Protocolo en la fecha: ${protocolo}';
	@override String ref_leve_medico({required Object faixa}) => 'Ref: ${faixa} — Consúltelo con su médico.';
	@override String hist_exame({required Object data}) => 'Examen • ${data}';
	@override String hist_marcadores({required Object qtd}) => '${qtd} marcador(es) registrado(s)';
	@override String hist_corpo({required Object data}) => 'Cuerpo • ${data}';
	@override String get hist_medidas => 'Medidas corporales';
	@override String get col_marcador => 'Marcador';
	@override String grafico_ref({required Object sexo, required Object faixa}) => 'Rango de referencia (${sexo}): ${faixa}. El área verde indica la zona esperada.';
	@override String get helper_glicose => ' • Use solo la toma en ayunas (no la Glucosa Estimada de HbA1c)';
	@override String get helper_hba1c => ' • Ingrese el valor en % (HbA1c)';
	@override String get erro_sem_medida => 'Complete al menos una medida.';
	@override String get erro_sem_resultado => 'Complete al menos un resultado.';
	@override String get email_assunto => 'Informe de Evolución Clínica - Control de Inyectables';
	@override String get rel_titulo => 'INFORME DE EVOLUCIÓN CLÍNICA';
	@override String rel_perfil({required Object sexo, required Object idade}) => 'Perfil: ${sexo} | ${idade} años';
	@override String rel_atencao({required Object data}) => '⚠️ PUNTOS DE ATENCIÓN (${data}):';
	@override String get rel_critico => 'CRÍTICO';
	@override String get rel_alerta => 'ATENCIÓN';
	@override String get rel_ultimos_exames => '🧪 ÚLTIMOS EXÁMENES DE LABORATORIO:';
	@override String rel_protocolo_ativo({required Object protocolo}) => 'Protocolo activo: ${protocolo}';
	@override String rel_ultima_bio({required Object data}) => '📏 ÚLTIMA BIOIMPEDANCIA / MEDIDAS (${data}):';
	@override String get rel_aviso => 'Aviso: Informe generado para apoyar la consulta médica. No sustituye la evaluación profesional.';
}

// Path: cronograma_modal
class _Translations$cronograma_modal$es extends Translations$cronograma_modal$pt {
	_Translations$cronograma_modal$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Período del Cronograma';
	@override String frasco_atual({required Object vol}) => 'Frasco actual (${vol} mL)';
	@override String frasco_novo({required Object vol}) => 'Frasco nuevo (${vol} mL)';
	@override String get op_frasco => 'Frasco entero';
	@override String get op_frasco_sub => 'Hasta agotar el saldo';
	@override String get op_semanas => 'Por Semanas';
	@override String get op_semanas_sub => 'Ej: 4 u 8 semanas';
	@override String get op_meses => 'Por Meses';
	@override String get op_meses_sub => 'Ej: 3 meses';
	@override String get op_injecoes => 'Por Inyecciones';
	@override String get op_injecoes_sub => 'Cant. exacta de dosis';
	@override String get lbl_semanas => 'Semanas';
	@override String get lbl_meses => 'Meses';
	@override String get lbl_injecoes => 'Inyecciones';
	@override String get btn_gerar_uma => 'GENERAR 1 APLICACIÓN';
	@override String btn_gerar_varias({required Object qtd}) => 'GENERAR ${qtd} APLICACIONES';
	@override String get btn_informe_qtd => 'INGRESE LA CANTIDAD';
}

// Path: pro
class _Translations$pro$es extends Translations$pro$pt {
	_Translations$pro$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controle de Injetáveis PRO';
	@override String get subtitle => 'Protocolos ilimitados, inteligencia clínica y seguridad total en un solo lugar.';
	@override String get badgeBestValue => 'MÁS POPULAR • 50% OFF';
	@override String get trialBadge => '7 días gratis';
	@override String get earlyAdopterBanner => '¡Eres un Miembro Fundador! Acceso PRO gratis por 30 días.';
	@override String get planAnnual => 'Anual';
	@override String get planMonthly => 'Mensual';
	@override String get planLifetime => 'Vitalicio';
	@override String get perYear => '/año';
	@override String get perMonth => '/mes';
	@override String get oneTime => 'pago único';
	@override String get ctaSubscribe => 'Comenzar ahora';
	@override String get ctaStartTrial => 'Probar 7 días gratis';
	@override String get restorePurchases => 'Restaurar compras';
	@override String get restoredSuccess => '¡Suscripción restaurada con éxito!';
	@override String get restoredEmpty => 'No se encontró ninguna suscripción activa en esta cuenta de Google.';
	@override String get purchaseSuccess => '¡Bienvenido a PRO! Todas las funciones están desbloqueadas.';
	@override String get purchaseError => 'No se pudo completar la compra. Inténtalo de nuevo.';
	@override String get loadingPlans => 'Cargando planes...';
	@override String get plansUnavailable => 'Planes no disponibles ahora. Verifica tu conexión.';
	@override String get legalNotice => 'La suscripción se renueva automáticamente salvo cancelación al menos 24h antes del fin del período actual en los ajustes de Google Play Store.';
	@override late final _Translations$pro$features$es features = _Translations$pro$features$es._(_root);
	@override late final _Translations$pro$softPaywall$es softPaywall = _Translations$pro$softPaywall$es._(_root);
}

// Path: pressao
class _Translations$pressao$es extends Translations$pressao$pt {
	_Translations$pressao$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get titulo => 'Presión Arterial (AMPA)';
	@override String get card_subtitulo => 'Registra tu PA diaria (AMPA), pulso y medicamentos orales.';
	@override String ultima_medicao({required Object pas, required Object pad, required Object bpm, required Object data}) => 'Última: ${pas}×${pad} mmHg${bpm} (${data})';
	@override String get btn_medir => 'Medir Presión';
	@override String get modal_novo => 'Nueva Medición de Presión';
	@override String get modal_editar => 'Editar Medición de Presión';
	@override String get data => 'Fecha';
	@override String get hora => 'Hora';
	@override String get sistolica => 'Sistólica';
	@override String get diastolica => 'Diastólica';
	@override String get pulso => 'Pulso';
	@override String get momento_titulo => 'Momento de la Medición';
	@override Map<String, String> get momentos => {
		'jejum': 'Al despertar (Ayunas)',
		'tarde': 'Tarde / Post-protocolo',
		'noite': 'Noche',
		'pos_treino': 'Post-entreno',
		'sintomatico': 'Sintomático',
	};
	@override String get orais_label => 'Medicamentos Orales / Suplementos (opcional)';
	@override String get orais_hint => 'Ej: Clembuterol 40mcg, T4 100mcg...';
	@override String get obs_label => 'Observaciones (opcional)';
	@override String get obs_hint => 'Ej: 4h tras dosis, dolor de cabeza leve...';
	@override String get btn_salvar => 'GUARDAR MEDICIÓN';
	@override String get erro_valores => 'Ingrese valores válidos de Sistólica y Diastólica.';
	@override String get msg_salvo => '¡Medición registrada con éxito!';
	@override String get msg_excluido => '¡Medición eliminada con éxito!';
	@override String get excluir_titulo => 'Eliminar Medición';
	@override String get excluir_desc => '¿Está seguro de que desea eliminar esta medición de presión arterial? Esta acción no se puede deshacer.';
	@override String media_titulo({required Object dias, required Object qtd}) => 'Promedio de los últimos ${dias} días (${qtd} mediciones)';
	@override String get alerta_mrpa => 'Promedio domiciliario superior a 130×80 mmHg (meta AMPA). Comparta el historial con su médico.';
	@override String get grafico_pro_titulo => 'Gráfico Evolutivo (Sistólica × Diastólica)';
	@override String get grafico_pro_sub => 'Función PRO — visualiza tendencias de 7, 14, 30 y 90 días.';
	@override String get grafico_minimo => 'Registre al menos 2 mediciones en el período para ver el gráfico.';
	@override String get sem_medicoes => 'Sin mediciones en los últimos días';
	@override String get sem_medicoes_desc => 'Registre su presión al despertar (en ayunas) y 4h a 6h después para seguir la respuesta al protocolo.';
	@override String get historico_titulo => 'Historial de Mediciones';
	@override String get orais_prefix => 'Orales: ';
	@override String get tooltip_email => 'Enviar informe por correo';
	@override String get tooltip_copiar => 'Copiar informe médico';
	@override String get msg_copiado => '¡Informe de presión copiado!';
	@override String get class_normal => 'PA Normal';
	@override String get class_pre => 'Prehipertensión';
	@override String get class_est1 => 'Hipertensión Estadio 1';
	@override String get class_est2 => 'Hipertensión Estadio 2';
	@override String get class_est3 => 'Hipertensión Estadio 3';
}

// Path: clinico
class _Translations$clinico$es extends Translations$clinico$pt {
	_Translations$clinico$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get acompanhamento => 'Seguimiento';
	@override String alerta_critico_alto({required Object nome, required Object valor, required Object unidade}) => '${nome} elevado (${valor} ${unidade}). Lleve este resultado para evaluación médica.';
	@override String alerta_critico_baixo({required Object nome, required Object valor, required Object unidade}) => '${nome} muy bajo (${valor} ${unidade}). Lleve este resultado para evaluación médica.';
	@override String alerta_atencao_alto({required Object nome, required Object valor, required Object unidade}) => '${nome} por encima de la referencia (${valor} ${unidade}). Consúltelo con su médico.';
	@override String alerta_atencao_baixo({required Object nome, required Object valor, required Object unidade}) => '${nome} por debajo de la referencia (${valor} ${unidade}). Consúltelo con su médico.';
	@override String get alerta_normal => 'Dentro del rango de referencia.';
	@override Map<String, String> get categorias => {
		'seguranca': 'Seguridad y Sangre',
		'figadoRins': 'Hígado y Riñones',
		'lipidios': 'Lípidos e Inflamación',
		'hormonal': 'Hormonal',
		'metabolico': 'Metabólico',
		'bioimpedancia': 'Cuerpo y Bioimpedancia',
		'medidas': 'Medidas Corporales',
	};
	@override Map<String, String> get marcadores => {
		'hematocrito': 'Hematocrito',
		'hemoglobina': 'Hemoglobina',
		'tgo': 'TGO (AST)',
		'tgp': 'TGP (ALT)',
		'ggt': 'Gamma-GT (GGT)',
		'ureia': 'Urea',
		'creatinina': 'Creatinina',
		'cpk': 'CPK (Creatinquinasa)',
		'cistatina_c': 'Cistatina C',
		'acido_urico': 'Ácido Úrico',
		'colesterol_total': 'Colesterol Total',
		'hdl': 'Colesterol HDL',
		'ldl': 'Colesterol LDL',
		'vldl': 'Colesterol VLDL',
		'triglicerideos': 'Triglicéridos',
		'apob': 'Apolipoproteína B (ApoB)',
		'pcr_us': 'PCR Ultrasensible',
		'ferritina': 'Ferritina',
		'ferro_serico': 'Hierro Sérico',
		'testosterona_total': 'Testosterona Total',
		'testosterona_livre': 'Testosterona Libre',
		'dht': 'DHT (Dihidrotestosterona)',
		'estradiol': 'Estradiol (E2)',
		'progesterona': 'Progesterona',
		'shbg': 'SHBG',
		'prolactina': 'Prolactina',
		'tsh': 'TSH',
		't4_livre': 'T4 Libre',
		'psa_total': 'PSA Total',
		'psa_livre': 'PSA Libre',
		'glicemia': 'Glucosa en Ayunas',
		'insulina': 'Insulina Basal',
		'hba1c': 'HbA1c (Hemogl. Glicosilada)',
		'igf1': 'IGF-1 (Somatomedina C)',
		'vitamina_d': 'Vitamina D (25-OH)',
		'vitamina_b12': 'Vitamina B12',
		'peso_kg': 'Peso Corporal',
		'massa_magra_kg': 'Masa Magra',
		'bf_percent': 'Grasa Corporal (BF)',
		'gordura_visceral': 'Grasa Visceral',
		'cintura_cm': 'Cintura / Abdomen',
		'torax_cm': 'Tórax',
		'braco_cm': 'Brazo',
		'coxa_cm': 'Muslo',
	};
}

// Path: lab_engine
class _Translations$lab_engine$es extends Translations$lab_engine$pt {
	_Translations$lab_engine$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override Map<String, String> get exames => {
		'hemograma': 'Hemograma completo (atención a Hematocrito, Hemoglobina y Plaquetas)',
		'glicemia_insulina': 'Glucosa en ayunas, Insulina basal e Índice HOMA-IR',
		'hba1c': 'Hemoglobina Glicosilada (HbA1c)',
		'lipidograma': 'Colesterol Total, HDL, LDL, VLDL y Triglicéridos',
		'apob_lpa': 'Apolipoproteína B (ApoB) y Lipoproteína(a) [Lp(a) — solo 1 vez en la vida]',
		'hepatico': 'TGO (AST), TGP (ALT), Gamma-GT, Fosfatasa Alcalina y Bilirrubinas',
		'renal': 'Urea, Creatinina, TFGe, Examen general de orina y Relación Albúmina/Creatinina',
		'cistatina_c': 'Cistatina C (opcional — recomendada si hay alta masa muscular o Creatinina alterada)',
		'eletrolitos': 'Electrolitos (Sodio, Potasio, Magnesio y Calcio total)',
		'inflamatorios': 'PCR ultrasensible (PCR-us), Ferritina, Homocisteína, Ácido Úrico y CPK',
		'hormonios_base_fem': 'Testosterona Total (LC-MS/MS, si es posible), Testosterona Libre (calculada), SHBG, Albúmina, Estradiol (E2), Prolactina, LH, FSH, DHT (cuando corresponda), TSH, T4 Libre y T3 Libre (cuando corresponda)',
		'hormonios_base_masc': 'Testosterona Total/Libre (o calculada), SHBG, Albúmina, Estradiol (E2), Prolactina, LH y FSH (cuando corresponda), DHT (cuando corresponda), TSH, T4 Libre y T3 Libre (cuando corresponda)',
		'vitaminas': 'Vitaminas y Minerales (25-OH Vitamina D, Vitamina B12, Ácido Fólico y Zinc)',
		'pa_mapa': 'Presión Arterial Sistólica y Diastólica (Medición domiciliaria / MAPA 24h)',
		'cardio_base': 'ECG en reposo, Ecocardiograma transtorácico y Prueba de Esfuerzo',
		'usg_abdome': 'Ecografía abdominal total',
		'bioimpedancia_dexa': 'Bioimpedancia o DEXA corporal',
		'amilase_lipase': 'Amilasa y Lipasa (Páncreas)',
		'cobre_zinco': 'Cobre sérico, Ceruloplasmina y Zinc sérico',
		'igf1': 'IGF-1 (Somatomedina C)',
		'ferro_serico': 'Hierro Sérico',
		'espermograma': 'Espermograma (opcional / fertilidad)',
		'psa': 'PSA Total (PSA Libre solo si el Total está alterado)',
		'urologico_prostata': 'Examen urológico y Ecografía de próstata/vías urinarias',
		'escore_calcio': 'Score de Calcio / Angiotomografía Coronaria (según criterio médico)',
		'doppler_carotidas': 'Doppler de carótidas y vertebrales',
		'dexa_ossea': 'Densitometría ósea (DEXA)',
		'colonoscopia': 'Colonoscopia (o sangre oculta en heces)',
		'ferro_transferrina': 'Hierro Sérico e Índice de Saturación de Transferrina',
		'hormonios_fem': 'Progesterona, DHEA-S y Androstenediona',
		'beta_hcg': 'Beta-hCG (tamizaje gestacional)',
		'usg_pelvica_mamas': 'Ecografía pélvica/transvaginal y Ecografía mamaria',
		'papanicolau': 'Papanicolaou (Preventivo)',
		'mamografia': 'Mamografía bilateral',
		'totg_75g': 'Prueba Oral de Tolerancia a la Glucosa (POTG 75g / Curva Glucémica e Insulínica)',
		'fibroscan': 'Elastografía Hepática (FibroScan)',
		'polissonografia': 'Polisomnografía (tamizaje de apnea del sueño)',
		'proteinas_pre_albumina': 'Proteínas Totales y Fracciones + Prealbúmina',
	};
	@override late final _Translations$lab_engine$relatorio$es relatorio = _Translations$lab_engine$relatorio$es._(_root);
}

// Path: interferencias
class _Translations$interferencias$es extends Translations$interferencias$pt {
	_Translations$interferencias$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get secao_relatorio => '⚠️ INTERFERENCIAS MEDICAMENTOSAS DETECTADAS:';
	@override String get orais_perfil_label => 'Medicaciones Orales / Adyuvantes Continuos';
	@override String get orais_perfil_hint => 'Ej.: Finasterida 1mg, Dutasterida, Biotina, Metformina, Creatina...';
	@override String get orais_perfil_helper => 'Usado para detectar interferencias en exámenes (ej.: Finasterida × PSA).';
	@override String get psa_5ar_titulo => 'Interferencia en el PSA (Inhibidor 5-alfa-reductasa)';
	@override String psa_5ar_msg({required Object substancia}) => '${substancia} reduce el PSA cerca de un 50% tras ~6 meses (riesgo de falso negativo). El valor debe corregirse (regla general: multiplicar por 2) y seguirse por el nadir. Informe obligatoriamente a su médico.';
	@override String get tremb_e2_titulo => 'Interferencia en Estradiol (Inmunoensayo)';
	@override String tremb_e2_msg({required Object substancia}) => '${substancia} puede generar falso positivo elevado de Estradiol (E2) en inmunoensayos (ECLIA/CMIA). Prefiera medición por LC-MS/MS e informe a su médico.';
	@override String get nandro_testo_titulo => 'Interferencia en Testosterona Total';
	@override String nandro_testo_msg({required Object substancia}) => '${substancia} puede presentar reactividad cruzada en inmunoensaios de Testosterona Total. Considere LC-MS/MS si hay discrepancia clínica.';
	@override String get biotina_titulo => 'Interferencia en Tiroides y Hormonas (Biotina)';
	@override String biotina_msg({required Object substancia}) => '${substancia} en dosis altas puede alterar TSH (falso bajo) y T4 Libre (falso alto). Suspenda 48–72h antes de la toma y avise al laboratorio.';
	@override String get creatina_titulo => 'Elevación Fisiológica de Creatinina';
	@override String creatina_msg({required Object substancia}) => '${substancia} y alta masa muscular pueden elevar la Creatinina sin daño renal real. Evalúe junto con Cistatina C.';
	@override String get metformina_titulo => 'Atención a Vitamina B12 y Contraste';
	@override String metformina_msg({required Object substancia}) => '${substancia} de uso continuo puede reducir la Vitamina B12 y requiere orientación médica para pausa antes de exámenes con contraste yodado (ej.: Angiotomografía).';
}

// Path: exames.nomes
class _Translations$exames$nomes$es extends Translations$exames$nomes$pt {
	_Translations$exames$nomes$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get hemo => 'Hemograma Completo';
	@override String get marcadores => 'Marcadores Inflamatorios (PCR y Ferritina)';
	@override String get lipidico => 'Perfil Lipídico (Colesterol Total, HDL, LDL, VLDL, Triglicéridos)';
	@override String get figado => 'Función Hepática (AST, ALT, GGT)';
	@override String get rim => 'Función Renal (Urea y Creatinina)';
	@override String get cpk => 'Daño Muscular (CPK)';
	@override String get testo => 'Testosterona Total y Libre';
	@override String get e2 => 'Estradiol (E2)';
	@override String get shbg => 'SHBG';
	@override String get dht => 'DHT (Dihidrotestosterona)';
	@override String get prolactina => 'Prolactina';
	@override String get tireoide => 'Tiroides (TSH y T4 Libre)';
	@override String get psa => 'PSA Total y Libre (Próstata)';
	@override String get glicemia => 'Glucemia en Ayunas';
	@override String get insulina => 'Insulina Basal';
	@override String get hba1c => 'Hemoglobina Glicosilada (HbA1c)';
}

// Path: pro.features
class _Translations$pro$features$es extends Translations$pro$features$pt {
	_Translations$pro$features$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get unlimitedMeds => 'Medicamentos, ciclos ilimitados y Mezcla Segura';
	@override String get labEngine => 'Motor completo de Exámenes (90/180/365d) e informe médico';
	@override String get clinicalEvolution => 'Evolución Clínica ilimitada con gráficos comparativos';
	@override String get simulator => 'Simulador Farmacocinético completo';
	@override String get aiAssistant => 'Asistente Clínico IA (hasta 150 consultas/mes)';
	@override String get bloodPressure => 'Diario de Presión Arterial (AMPA) con gráfico e informe';
}

// Path: pro.softPaywall
class _Translations$pro$softPaywall$es extends Translations$pro$softPaywall$pt {
	_Translations$pro$softPaywall$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get badge => 'FUNCIÓN PRO';
	@override String get cta => 'Ver Plan PRO';
	@override String get later => 'Ahora no';
}

// Path: lab_engine.relatorio
class _Translations$lab_engine$relatorio$es extends Translations$lab_engine$relatorio$pt {
	_Translations$lab_engine$relatorio$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get cabecalho => 'SUGERENCIA DE EXÁMENES DE LABORATORIO';
	@override String get subcabecalho => 'Generado por la App Control de Inyectables';
	@override String get sec_lab => '1. EXÁMENES DE LABORATORIO';
	@override String get sec_proto => '2. ESPECÍFICOS DEL PROTOCOLO';
	@override String get sec_pond => '3. PERFIL PONDERAL Y METABÓLICO';
	@override String get sec_cardio => '4. CARDIOLÓGICOS';
	@override String get sec_img => '5. IMAGEN Y TAMIZAJE';
	@override String get orientacoes_titulo => 'ORIENTACIONES DE RECOLECCIÓN Y SEGUIMIENTO:';
	@override String get orient_1 => '• Ayuno de 8 a 12 horas (según orientación del laboratorio).';
	@override String get orient_2 => '• Recolección en valle (trough): realizar el día de la aplicación, ANTES de inyectar.';
	@override String get orient_3 => '• Evitar entrenamiento intenso en las 24–48h previas (evita alteración artificial de CPK y TGO/TGP).';
	@override String get orient_4 => '• Informar hormonas, medicamentos y suplementos en uso al momento de la toma.';
	@override String get orient_5 => '• Con uso continuo de testosterona, LH y FSH suelen permanecer suprimidos y solo se solicitan cuando esté clínicamente indicado.';
	@override String get ciclo_titulo => 'VENTANA DEL CICLO MENSTRUAL (PERFIL FEMENINO):';
	@override String get ciclo_1 => '• LH, FSH y Estradiol: entre el 2º y el 5º día del ciclo (fase folicular).';
	@override String get ciclo_2 => '• Progesterona: cerca de 7 días antes de la menstruación esperada (fase lútea).';
	@override String get ciclo_3 => '• Atención: los exámenes normales no eliminan el riesgo de efectos virilizantes irreversibles (cambio de voz, hipertrofia clitoriana, alopecia).';
	@override String get angio_titulo => 'PREPARACIÓN ESPECÍFICA — ANGIOTOMOGRAFÍA CORONARIA:';
	@override String get angio_1 => '• Requiere Creatinina reciente antes del examen (seguridad renal para contraste yodado).';
	@override String get angio_2 => '• Ayuno de 4 horas (diferente al ayuno de 8–12h de sangre).';
	@override String get angio_3 => '• Cero cafeína, pre-entrenos, energizantes o estimulantes en las 24h previas (mantiene la FC baja para nitidez de la imagen).';
	@override String get angio_4 => '• Informar al médico alergias al contraste o uso de metformina.';
	@override String get aviso_final => 'Aviso: Lista informativa para discusión médica. Los síntomas agudos requieren evaluación inmediata sin esperar la ventana de 45 o 90 días.';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'notificacoes.titulo_injecao' => '¡Día de Inyección! 💉',
			'notificacoes.corpo_injecao' => ({required Object medicamento, required Object local}) => 'Hoy es el día de aplicar ${medicamento} (${local}).',
			'erros.sem_internet' => 'Verifique su conexión a internet e intente de nuevo.',
			'erros.falha_app' => 'Error al iniciar la aplicación',
			'login.titulo' => 'Control de Inyectables',
			'login.email' => 'Correo electrónico',
			'login.senha' => 'Contraseña',
			'login.entrar' => 'ENTRAR',
			'login.criar_conta' => 'CREAR NUEVA CUENTA',
			'login.esqueci_senha' => 'Olvidé mi contraseña',
			'perfil.titulo' => 'Mi Perfil',
			'perfil.idioma' => 'Idioma',
			'perfil.dados_biologicos' => 'Datos Biológicos',
			'perfil.descricao_biologicos' => 'Esta información es esencial para que la aplicación cruce su edad, sexo biológico y peso, generando paneles de análisis clínicos precisos y seguros.',
			'perfil.nome' => 'Nombre Completo',
			'perfil.peso' => 'Peso (kg)',
			'perfil.sexo' => 'Sexo Biológico',
			'perfil.data_nascimento' => 'Fecha de Nacimiento (DD/MM/AAAA)',
			'perfil.btn_salvar' => 'GUARDAR PERFIL',
			'perfil.msg_sucesso' => '¡Perfil guardado con éxito!',
			'perfil.msg_erro' => 'Error al guardar: ',
			'perfil.erro_sexo' => 'Por favor, seleccione el sexo biológico.',
			'perfil.erro_data' => 'Ingrese una fecha de nacimiento válida (DD/MM/AAAA).',
			'guia.titulo' => 'Guía y Términos de Uso',
			'guia.aviso_scroll' => '⬇️ Desplácese hasta el final para habilitar la aceptación.',
			'guia.texto_aceite' => 'Declaro que he leído las instrucciones, soy consciente de los riesgos médicos y acepto los Términos de Responsabilidad e Isención.',
			'guia.btn_aceitar' => 'ESTOY CONSCIENTE Y ACEPTO',
			'guia.msg_sucesso' => '¡Términos aceptados y registrados. Acceso concedido!',
			'guia.msg_erro' => 'Error al registrar: ',
			'guia.tooltip_sair' => 'Salir de la App',
			'dashboard.titulo' => 'Tratamiento',
			'dashboard.resumo_clinico' => 'Resumen Clínico',
			'dashboard.proxima_aplicacao' => 'Próxima Inyección',
			'dashboard.ultima_aplicacao' => 'Última Inyección',
			'dashboard.gerir_medicamentos' => 'GESTIONAR MEDICAMENTOS',
			'dashboard.nenhuma_aplicacao' => 'No hay inyecciones futuras programadas.',
			'dashboard.nenhum_historico' => 'No hay historial de aplicaciones.',
			'dashboard.peptidedb_subtitulo' => 'Base clínica de 117 compuestos, mezclas y asistente IA.',
			'setup.titulo' => 'Banco de Medicamentos',
			'setup.btn_novo' => 'NUEVO',
			'setup.nenhum_medicamento' => 'No hay medicamentos configurados.',
			'setup.simulador_titulo' => 'Simulador de Ciclos',
			'setup.simulador_subtitulo' => 'Planifique sus protocolos y visualice la liberación en sangre.',
			'formulario.titulo_novo' => 'Nuevo Medicamento',
			'formulario.titulo_editar' => 'Editar Medicamento',
			'formulario.btn_atualizar' => 'ACTUALIZAR MEDICAMENTO',
			'formulario.btn_guardar' => 'GUARDAR MEDICAMENTO',
			'formulario.btn_arquivar' => 'FINALIZAR TRATAMIENTO (ARCHIVAR)',
			'formulario.campo_mix' => 'Mix Seleccionado',
			'formulario.campo_medicamento' => 'Medicamento (Escribir)',
			'formulario.campo_catalogo' => 'Catálogo (Buscar...)',
			'formulario.btn_novo_catalogo' => 'NUEVO',
			'formulario.btn_abrir_catalogo' => 'CATÁLOGO',
			'formulario.btn_criar_mix' => 'CREAR MIX',
			'formulario.modo_mix_titulo' => 'MODO MIX ACTIVADO',
			'formulario.modo_mix_editar' => 'Puede cambiar Intervalo, Jeringa y Sitios libremente. Para cambiar DOSIS base, haga clic en DESARMAR MIX.',
			'formulario.modo_mix_novo' => 'Intervalo, Jeringa y Región fueron importados automáticamente.',
			'formulario.campo_intervalo' => 'Intervalo (días)',
			'formulario.qtd_curto' => 'Cant. Viales',
			'formulario.vol_curto' => 'Vol. (mL)',
			'formulario.conc_curto' => 'Conc. (mg/mL)',
			'formulario.campo_dose_semanal' => 'Dosis Semanal',
			'formulario.campo_unidade' => 'Unidad',
			'formulario.resultado_dose' => 'Dosis Calculada por Inyección:',
			'formulario.resultado_vazio' => 'Esperando valores...',
			'formulario.campo_seringa' => 'Jeringa (UI)',
			'formulario.campo_locais' => 'Sitios de Rotación',
			'formulario.campo_data' => 'Fecha de Inicio',
			'formulario.campo_hora' => 'Hora de Aplicación',
			'formulario.freq_intervalo' => 'Intervalo (Días)',
			'formulario.freq_dias_semana' => 'Días de la Semana',
			'formulario.dias_semana."1"' => 'Lun',
			'formulario.dias_semana."2"' => 'Mar',
			'formulario.dias_semana."3"' => 'Mié',
			'formulario.dias_semana."4"' => 'Jue',
			'formulario.dias_semana."5"' => 'Vie',
			'formulario.dias_semana."6"' => 'Sáb',
			'formulario.dias_semana."7"' => 'Dom',
			'cronograma.titulo' => ({required Object nome}) => 'Cronograma: ${nome}',
			'cronograma.btn_gerar_novo' => 'GENERAR NUEVO CICLO',
			'cronograma.nenhum_gerado' => 'No hay cronograma generado aún.',
			'cronograma.btn_gerar' => 'GENERAR CRONOGRAMA',
			'cronograma.info_seringa' => ({required Object seringa, required Object intervalo}) => 'Jeringa: ${seringa} UI | Intervalo: ${intervalo} días',
			'guia_conteudo.termos_titulo' => '⚖️ TÉRMINOS DE RESPONSABILIDAD Y PRIVACIDAD',
			'guia_conteudo.termos_texto' => 'Al usar Control de Inyectables, el usuario declara estar plenamente consciente de que:\n\n1. El usuario asume TOTAL y exclusiva responsabilidad por las dosis, mezclas (Mix), saldos de frasco y protocolos generados.\n2. CodeVibe Studio NO se responsabiliza por errores de llenado o cálculos equivocados generados por datos incorrectos.\n3. El "Panel de Exámenes", la "Evolución Clínica" (alertas, semáforo y gráficos), el "Diario de Presión Arterial (AMPA)" (clasificaciones SBC 2025 y promedios), el "Simulador de Ciclos", el módulo "PeptideDB BR" (catálogo y Mezclas y Alertas) y el "Asistente Clínico IA" son herramientas exclusivamente informativas, educativas y matemáticas de apoyo al análisis. NO tienen valor de diagnóstico, prescripción o consejo médico. Los exámenes de imagen con radiación o contraste yodado (como la Angiotomografía Coronaria) dependen exclusivamente de orden médica y evaluación previa de función renal y alergias.\n4. Privacidad y Uso de IA: Sus registros de salud se almacenan de forma privada con aislamiento individual de acceso y nunca se venden ni comparten con terceros. Al utilizar el Asistente Clínico IA, solo el texto de la consulta se envía de forma cifrada a servidores externos (Vercel y API de Google Gemini) exclusivamente para generar la respuesta. Aunque la app oculta automáticamente identificadores, teléfonos y correos, está prohibido ingresar datos identificables de pacientes en las consultas. Puede editar o eliminar sus registros en cualquier momento.\n5. Plan PRO y Suscripciones: Las funciones avanzadas pueden requerir una suscripción PRO o compra vitalicia. Los cobros, renovaciones automáticas, cancelaciones y reembolsos son gestionados exclusivamente por Google Play Store según sus políticas.\n6. El usuario exime a los creadores de cualquier complicación clínica derivada del uso de esta herramienta organizativa.',
			'guia_conteudo.aviso_titulo' => '🚨 AVISO MÉDICO IMPORTANTE',
			'guia_conteudo.aviso_texto' => 'Esta aplicación es exclusivamente una herramienta de apoyo logístico y matemático. NO SUSTITUYE LA ORIENTACIÓN MÉDICA.\n\n• La app no receta, no prescribe y no recomienda tratamientos.\n• Ante cualquier marcador alterado en Evolución Clínica o promedio elevado en el Diario de Presión Arterial (AMPA), lleve el informe a su médico para evaluación.\n• En caso de presión muy elevada (ej.: ≥ 180×110 mmHg), dolor en el pecho, falta de aire, dolor extremo, fiebre, enrojecimiento intenso o cualquier malestar, BUSQUE UNA EMERGENCIA HOSPITALARIA INMEDIATAMENTE.\n• Nunca inicie, titule o altere dosis sin el conocimiento y autorización de su profesional de salud.',
			'guia_conteudo.higiene_titulo' => '🧼 HIGIENE Y ASEPSIA',
			'guia_conteudo.higiene_texto' => 'La falta de higiene puede causar infecciones graves y abscesos. Siga estrictamente:\n\n• Lávese las manos con agua y jabón antes de tocar los materiales.\n• Limpie la goma del vial con algodón y Alcohol al 70%.\n• Realice la asepsia de la piel con Alcohol al 70% y deje secar al aire antes de perforar.\n• Utilice SOLO jeringas y agujas estériles, de un solo uso (desechables).\n• Deseche los objetos punzantes en un contenedor rígido adecuado.',
			'guia_conteudo.como_usar_titulo' => '📱 CÓMO USAR LA APLICACIÓN',
			'guia_conteudo.como_usar_texto' => '• Inicio (Resumen Clínico): Prioridad dinámica que destaca su Próxima y Última Inyección arriba, subiendo alertas de exámenes solo cuando requieran acción.\n\n• Banco de Medicamentos y Cronograma Inteligente: Registre sus viales, sitios de rotación y genere ciclos por Frasco entero, Semanas, Meses o Inyecciones. Al generar un nuevo ciclo, la app descuenta automáticamente el volumen ya aplicado, permitiendo continuar el frasco actual (ideal para titulación de dosis) o iniciar uno nuevo.\n\n• Evolución Clínica y Presión Arterial (AMPA): Registre análisis de sangre, bioimpedancia/medidas y mediciones diarias de presión arterial (Sistólica, Diastólica, Pulso y medicamentos orales). Siga alertas clínicas, promedios semanales, gráficos evolutivos y envíe informes limpios por correo o copia a su médico.\n\n• Calculadoras y Simulador de Ciclos: Use el Asistente de Reconstitución, la Jeringa Virtual y el Simulador Farmacocinético para visualizar curvas teóricas de liberación.\n\n• Mix Seguro: Agrupe compuestos compatibles en la misma jeringa con suma automática de volúmenes.\n\n• PeptideDB BR, Mezclas y Asistente IA: Consulte fichas técnicas de péptidos y hormonas (evidencia, farmacocinética, protocolos y reconstitución con acceso directo a la calculadora), verifique alertas de interacción entre compuestos y resuelva dudas técnicas con el Asistente Clínico IA (sin ingresar datos de pacientes).',
			'guia_conteudo.cerebro_titulo' => '🧬 CEREBRO ANALÍTICO Y EXÁMENES',
			'guia_conteudo.cerebro_texto' => 'La aplicación cuenta con un Motor Predictivo de seguridad (Motor 2.0):\n\n• Perfil Biométrico: Cruza sexo biológico, edad, peso y protocolo activo para sugerir exámenes relevantes para discusión médica (evitando pruebas redundantes), con envío directo por correo o copia.\n\n• Periodicidad Inteligente (Baseline, 90, 180 y 365 días): Organiza los exámenes por vigencia real — incluyendo Lp(a) 1 vez en la vida, Cistatina C opcional para atletas con alta masa muscular y tamizaje cardiológico/imagen (como Angiotomografía cada 3–5 años bajo criterio médico). Al confirmar la recolección, oculta automáticamente los que aún están vigentes.\n\n• Protocolos de Preparación: Activa el Checklist Pre-Examen de sangre (Ayuno, Pausa de Entrenamiento/CPK, Reposo Pélvico), ventanas del Ciclo Menstrual para el perfil femenino y preparación específica para Angiotomografía (Creatinina reciente, ayuno de 4h y 24h sin cafeína). \n\n• Interferencias Medicamentosas en Exámenes: Al registrar sus Medicaciones Orales / Adyuvantes Continuos en la pestaña Tratamiento (como Finasterida, Dutasterida, Biotina, Creatina o Metformina), la app cruza estos datos con sus inyectables para alertar sobre posibles falsos positivos o falsos negativos en análisis de laboratorio (ej.: reducción del PSA por inhibidores de la 5-alfa-reductasa o reactividad cruzada en inmunoensayos). Estos avisos son educativos y no sustituyen la evaluación médica; informe siempre todas las sustancias en uso a su médico y al laboratorio.',
			'guia_conteudo.notificacoes_titulo' => '🔔 MOTOR DE NOTIFICACIONES NATIVAS',
			'guia_conteudo.notificacoes_texto' => 'Para garantizar el máximo rendimiento y ahorrar batería, nuestro motor adopta una arquitectura silenciosa:\n\n• Fila Anti-Spam: Los dispositivos recientes limitan las alarmas por app. Por ello, la app programa automáticamente las próximas 60 inyecciones y renueva la fila a medida que marca las dosis completadas.\n\n• Consejo para Android: Para evitar retrasos o bloqueos del sistema, mantenga en Configuración → Aplicaciones → Control de Inyectables la Batería en "Sin restricciones" y "Alarmas y recordatorios" permitidos.',
			'guia_conteudo.seringas_titulo' => '💉 GUÍA DE JERINGAS Y AGUJAS',
			'guia_conteudo.seringas_subtitulo' => 'Entienda el material adecuado para cada aplicación:',
			'guia_conteudo.seringas_btn' => 'Ver Agujas y Jeringas',
			'guia_conteudo.seringas_texto1' => '💉 AGUJAS RECOMENDADAS:',
			'guia_conteudo.seringas_texto2' => '• Subcutánea (SC - Grasa): Agujas cortas y finas, ej: 13x0.45mm o 13x0.3mm (marrón/gris). Aplicada en ángulo de 90° o 45° dependiendo del tejido adiposo.\n• Intramuscular (IM - Músculo): Agujas largas para alcanzar el músculo, ej: 25x0.7mm o 30x0.7mm (negro/azul) y para volúmenes mayores 25x0.8mm (verde). Aplicar en ángulo de 90°.',
			'guia_conteudo.seringas_texto3' => '🧪 JERINGAS Y ESCALAS:',
			'guia_conteudo.seringas_texto4' => '• Jeringas de Insulina (100 UI = 1 mL): Escala detallada. 10 UI equivale a 0.1 mL. Ideal para microdosis subcutáneas de alta precisión.\n• Jeringas de 3 mL o 5 mL: Usadas para aplicaciones intramusculares que requieren un mayor volumen de diluyente o aceite.',
			'guia_conteudo.mapas_titulo' => '🗺️ MAPA DE PUNTOS DE APLICACIÓN',
			'guia_conteudo.mapas_alerta_titulo' => 'ACTUALIZACIÓN CLÍNICA (IM)',
			'guia_conteudo.mapas_alerta_texto' => '✅ El Ventroglúteo es hoy considerado el estándar de oro y el sitio más seguro para inyecciones intramusculares, por estar totalmente libre de grandes vasos y nervios.\n\n❌ El antiguo "Dorsoglúteo" (cuadrante superior externo) está siendo abandonado en la práctica clínica actual. Ofrece un alto riesgo de lesión del nervio ciático y presenta más riesgos que beneficios.',
			'guia_conteudo.mapas_subtitulo' => 'Haga clic en la región para ver las ubicaciones exactas y rotar correctamente:',
			'guia_conteudo.mapas_btn1' => 'Puntos del Vientre (8 Puntos)',
			'guia_conteudo.mapas_btn2' => 'Puntos de los Flancos (9 Puntos)',
			'guia_conteudo.mapas_btn3' => 'Puntos de los Glúteos (Ventro/Dorso)',
			'guia_conteudo.mapas_btn4' => 'Puntos del Muslo (Vasto Lateral)',
			'guia_conteudo.mapas_btn5' => 'Puntos del Deltoides (Brazo)',
			'guia_conteudo.dicionario_titulo' => '📖 DICCIONARIO GYM Y CLÍNICO',
			'guia_conteudo.dicionario_subtitulo' => 'El dialecto de los gimnasios y tratamientos, traducido directamente:',
			'guia_conteudo.dic_cat1' => '💪 SOBRE EL FÍSICO (CUERPO)',
			'guia_conteudo.dic_cat2' => '🏋️ SOBRE EL ENTRENAMIENTO',
			'guia_conteudo.dic_cat3' => '🥦 SOBRE LA DIETA',
			'guia_conteudo.dic_cat4' => '💉 SOBRE LOS INYECTABLES Y "ADITIVOS"',
			'biometria.motivo' => 'Desbloquee para acceder a sus datos clínicos',
			'biometria.erro_cancelado' => 'Biometría cancelada. Intente de nuevo o use la contraseña de la App.',
			'biometria.erro_sensor' => 'Error en el sensor biométrico.',
			'biometria.titulo' => 'Aplicación Bloqueada',
			'biometria.subtitulo' => 'Protegiendo su historial clínico...',
			'biometria.btn_biometria' => 'USAR BIOMETRÍA',
			'biometria.btn_senha' => 'ACCEDER CON CONTRASEÑA DE LA APP',
			'visualizador.erro_imagem' => 'Imagen no encontrada.',
			'geral.sim' => 'Sí',
			'geral.nao' => 'No',
			'geral.ok' => 'OK',
			'geral.cancelar' => 'Cancelar',
			'calculadora.titulo' => 'Calculadora de Inyectables',
			'calculadora.limpar' => 'Limpiar Todo',
			'calculadora.aviso' => '⚠️ Herramienta educativa. Confirme dosis con un profesional de la salud.',
			'calculadora.volume' => 'Volumen Vial (mL)',
			'calculadora.concentracao' => 'Concentración',
			'calculadora.assistente' => 'Asistente de Reconstitución',
			'calculadora.dose_semanal' => 'Dosis Semanal',
			'calculadora.intervalo' => 'Intervalo (días)',
			'calculadora.unidade' => 'Unidad',
			'calculadora.seringa' => 'Jeringa (UI)',
			'calculadora.resultados' => 'Resultados',
			'calculadora.selecoes_vazias' => 'Haga las selecciones arriba para calcular la cantidad de fluido a extraer para la dosis deseada.',
			'calculadora.res_para_dose' => 'Para la dosis de ',
			'calculadora.res_aspire' => ', aspire el contenido de la jeringa hasta: ',
			'calculadora.res_ou' => ' mL o ',
			'calculadora.res_unidades' => ' unidades.',
			'calculadora.res_conc' => 'Concentración del vial reconstituido:\n',
			'calculadora.res_contem' => 'El vial contiene ',
			'calculadora.res_doses' => ' dosis',
			'calculadora.res_de' => ' de ',
			'calculadora.res_cada' => ' cada una.',
			'calculadora.diluicao_titulo' => 'Calculadora de Dilución',
			'calculadora.diluicao_desc' => '¿Desea calcular la reconstitución o descubrir la concentración de un vial?\n\nEsto calculará automáticamente la Concentración cruzando la Masa Total de la sustancia con la cantidad de líquido.',
			'calculadora.diluicao_aviso_po' => 'Use solo para viales en polvo/liofilizados (ej: péptidos de 10 mg que requieren dilución). Si el vial ya viene listo con la concentración por mL (ej: 250 mg/mL), haga clic en No y escriba directamente en Conc. (mg/mL).',
			'calculadora.alerta_volume_seringa' => ({required Object vol, required Object max}) => 'El volumen (${vol} mL) excede la capacidad de la jeringa seleccionada (${max} mL).',
			'calculadora.passo1' => 'Cálculo\nPASO 1 DE 2:',
			'calculadora.passo1_label' => 'Total de la Sustancia (mg)',
			'calculadora.passo1_hint' => 'Ej: 5 (para viales de 5mg)',
			'calculadora.passo2' => 'Cálculo\nPASO 2 DE 2:',
			'calculadora.passo2_label' => 'Volumen del Líquido (mL)',
			'calculadora.passo2_hint' => '¿Cuántos mL totales tiene el vial?',
			'calculadora.msg_sucesso' => '¡Dilución calculada con éxito!',
			'calculadora.msg_invalido' => 'Valores inválidos.',
			'calculadora.simulador_titulo' => 'Simulador de Liberación (Farmacocinética)',
			'calculadora.simulador_desc' => 'Prueba: 2 inyecciones de 250mg de Enantato (Día 0 y Día 7)',
			'calculadora.substancia_pesquisar' => 'Sustancia (Buscar...)',
			'calculadora.simulador_resumo' => ({required Object dose, required Object substancia, required Object dias}) => 'Simulación: ${dose} de ${substancia} cada ${dias} día(s) (35 días)',
			'calculadora.simulador_vazio_desc' => 'Complete los campos de arriba para ver la curva de liberación.',
			'calculadora.simulador_vazio_box' => 'Complete los campos de arriba para generar la curva de liberación.',
			'simulador.titulo' => 'Simulador de Ciclos',
			'simulador.subtitulo' => 'Elabore su protocolo',
			'simulador.nome_ciclo' => 'Nombre del Ciclo (opcional)',
			'simulador.duracao' => 'Duración',
			'simulador.semanas' => ({required Object s}) => '${s} semanas',
			'simulador.composto_title' => 'Compuesto(s)',
			'simulador.composto_n' => ({required Object n}) => 'Compuesto #${n}',
			'simulador.remover' => 'Eliminar Compuesto',
			'simulador.dose' => 'Dosis (mg)',
			'simulador.categoria' => 'Categoría',
			'simulador.selecione' => 'Seleccione el compuesto',
			'simulador.esquema' => 'Esquema de dosificación (Programar)',
			'simulador.freq_1' => 'Diariamente',
			'simulador.freq_2' => 'Un día sí, un día no',
			'simulador.freq_3' => 'Cada 3 días',
			'simulador.freq_4' => 'Cada 4 días',
			'simulador.freq_5' => 'Cada 5 días',
			'simulador.freq_7' => 'Cada 7 días (1x/sem)',
			'simulador.freq_14' => 'Cada 14 días',
			'simulador.de_sem' => 'De (Semana)',
			'simulador.ate_sem' => 'Hasta (Semana)',
			'simulador.semana_n' => ({required Object s}) => 'Semana ${s}',
			'simulador.btn_trama' => 'Simular',
			'simulador.btn_adicionar' => 'Añadir Compuesto',
			'simulador.btn_reiniciar' => 'Reiniciar',
			'simulador.grafico_titulo' => 'Liberación Diaria de Fármaco Activo (mg)',
			'simulador.grafico_nota' => 'Nota: La línea representa los miligramos efectivos liberados en la sangre cada día, aplicando el principio de superposición (acumulación) y el peso del éster.',
			'dashboard_alertas.atencao_coleta' => ({required Object dias}) => '¡Atención! Recolección en ${dias} día(s)',
			'dashboard_alertas.texto_protecao' => 'Su período de protección biométrica ha comenzado. Abra la lista de verificación clínica para no invalidar los resultados.',
			'dashboard_alertas.btn_abrir_checklist' => 'ABRIR LISTA CLÍNICA',
			'dashboard_alertas.coleta_agendada' => 'Recolección Programada',
			'dashboard_alertas.texto_exames' => ({required Object dias, required Object data}) => 'Tiene exámenes programados para dentro de ${dias} días (${data}).',
			'dashboard_alertas.btn_ver_painel' => 'VER PANEL Y REPROGRAMAR',
			'dashboard_alertas.label_mix' => 'Mix: ',
			'dashboard_alertas.label_data' => 'Fecha: ',
			'dashboard_alertas.label_local' => 'Sitio: ',
			'dashboard_alertas.label_dose' => 'Dosis: ',
			'regioes.selecione' => 'Seleccione los Sitios',
			'regioes.nenhum' => 'Ninguno',
			'regioes.selecionados' => ({required Object qtd}) => '${qtd} seleccionado(s)',
			'regioes.confirmar' => 'CONFIRMAR',
			'regioes.cancelar' => 'Cancelar',
			'regioes.ventro_gluteo' => 'Ventroglúteo (IM)',
			'regioes.vasto_lateral' => 'Vasto Lateral (IM)',
			'regioes.deltoide' => 'Deltoides (IM)',
			'regioes.gluteo_superior' => 'Glúteo Superior (IM)',
			'regioes.barriga' => 'Vientre (SC)',
			'regioes.flanco' => 'Flanco (SC)',
			'regioes.perna_anterior' => 'Pierna Anterior (SC)',
			'regioes.braco_triceps' => 'Tríceps (SC)',
			'formulario_extras.dialogo_rotulo_titulo' => 'Llenado Seguro',
			'formulario_extras.dialogo_rotulo_desc' => '¿Desea utilizar la Calculadora automática de Etiquetas?\n\nEsto evita errores en la conversión de medicamentos como Tirzepatida o Semaglutida.',
			'formulario_extras.seringa_30' => '30 UI (0.3 mL)',
			'formulario_extras.seringa_50' => '50 UI (0.5 mL)',
			'formulario_extras.seringa_100' => '100 UI (1 mL)',
			'formulario_extras.seringa_3ml' => 'Jeringa de 3 mL',
			'formulario_extras.seringa_5ml' => 'Jeringa de 5 mL',
			'formulario_extras.assistente' => 'Asistente',
			'exames.checklist_titulo' => 'Protocolo Pre-Examen',
			'exames.checklist_subtitulo' => 'Confirme las reglas a continuación para evitar falsos positivos en sus resultados hormonales.',
			'exames.item1_tit' => '1. Ayuno Estricto (8 a 12h)',
			'exames.item1_desc' => 'Obligatorio para Insulina Basal y Glucemia. Máx 14h. ¡Beba mucha agua, está permitida!',
			'exames.item2_tit' => '2. Pausa de Entrenamiento (48h)',
			'exames.item2_desc' => 'Suspenda las pesas. Las microlesiones elevan falsamente la CPK, Creatinina y AST.',
			'exames.item3_tit' => '3. Reposo Pélvico (72h)',
			'exames.item3_desc' => 'Sin eyaculación (evita picos falsos de Prolactina y PSA). No ande en moto o bicicleta.',
			'exames.item3_tit_fem' => '3. Ventana del Ciclo Menstrual',
			'exames.item3_desc_fem' => 'LH, FSH y Estradiol: entre el 2º y el 5º día del ciclo (fase folicular). Progesterona: cerca de 7 días antes de la menstruación esperada (fase lútea).',
			'exames.item4_tit' => '4. Protección Hepática (72h)',
			'exames.item4_desc' => 'Cero alcohol para no generar picos agudos de GGT, Triglicéridos e inflamación sistémica.',
			'exames.item5_tit' => '5. Horario de Recolección',
			'exames.item5_desc' => 'Recolección estricta entre 07h y 09h AM para captar Testosterona, TSH y Prolactina en su pico basal.',
			'exames.item6_tit' => '6. Fidelidad al Ciclo',
			'exames.item6_desc' => 'No pause ni retrase las inyecciones en la app. El examen debe reflejar la cinética hormonal real.',
			'exames.btn_confirmar' => 'CONFIRMAR CHECKLIST',
			'exames.painel_titulo' => 'Sugerencia de Laboratorio',
			'exames.painel_subtitulo' => 'Lista personalizada cruzando sexo biológico, edad, peso y protocolo activo.',
			'exames.btn_agendar' => 'PROGRAMAR FECHA DE RECOLECCIÓN',
			'exames.btn_ja_fiz' => 'YA HICE LA RECOLECCIÓN',
			'exames.btn_copiar_medico' => 'COPIAR LISTA PARA EL MÉDICO',
			'exames.btn_enviar_email' => 'ENVIAR A MI CORREO',
			'exames.msg_selecione_bloco' => 'Seleccione al menos un bloque de exámenes.',
			'exames.email_assunto' => 'Sugerencia de Exámenes - Control de Inyectables',
			'exames.msg_copiado' => '¡Lista copiada! Péguela en un mensaje o llévela a su consulta.',
			'exames.aviso_clinico' => 'Aviso: Sugerencia informativa para discusión médica. No sustituye la evaluación profesional; su médico puede ajustar los intervalos.',
			'exames.sec_laboratoriais' => 'Laboratorio',
			'exames.sec_protocolo' => 'Específicos del Protocolo',
			'exames.sec_ponderal' => 'Perfil Ponderal y Metabólico',
			'exames.sec_cardiologicos' => 'Cardiológicos',
			'exames.sec_imagem' => 'Imagen y Tamizaje',
			'exames.primeiro_exame' => '1er Examen',
			'exames.periodicidade' => 'Periodicidad',
			'exames.nomes.hemo' => 'Hemograma Completo',
			'exames.nomes.marcadores' => 'Marcadores Inflamatorios (PCR y Ferritina)',
			'exames.nomes.lipidico' => 'Perfil Lipídico (Colesterol Total, HDL, LDL, VLDL, Triglicéridos)',
			'exames.nomes.figado' => 'Función Hepática (AST, ALT, GGT)',
			'exames.nomes.rim' => 'Función Renal (Urea y Creatinina)',
			'exames.nomes.cpk' => 'Daño Muscular (CPK)',
			'exames.nomes.testo' => 'Testosterona Total y Libre',
			'exames.nomes.e2' => 'Estradiol (E2)',
			'exames.nomes.shbg' => 'SHBG',
			'exames.nomes.dht' => 'DHT (Dihidrotestosterona)',
			'exames.nomes.prolactina' => 'Prolactina',
			'exames.nomes.tireoide' => 'Tiroides (TSH y T4 Libre)',
			'exames.nomes.psa' => 'PSA Total y Libre (Próstata)',
			'exames.nomes.glicemia' => 'Glucemia en Ayunas',
			'exames.nomes.insulina' => 'Insulina Basal',
			'exames.nomes.hba1c' => 'Hemoglobina Glicosilada (HbA1c)',
			'complementos.intervalo_cada' => ({required Object dias}) => 'Intervalo: Cada ${dias} días',
			'complementos.masculino' => 'Masculino',
			'complementos.feminino' => 'Femenino',
			'complementos.selecione_erro' => 'Seleccione',
			'complementos.seringa_intervalo' => ({required Object seringa, required Object dias}) => 'Jeringa: ${seringa} UI | Intervalo: ${dias} días',
			'navegacao.inicio' => 'Inicio',
			'navegacao.tratamento' => 'Tratamiento',
			'navegacao.ferramentas' => 'Herramientas',
			'navegacao.perfil' => 'Perfil',
			'evolucao.titulo' => 'Evolución Clínica',
			'evolucao.card_subtitulo' => 'Historial de exámenes, alertas, bioimpedancia y gráficos.',
			'evolucao.aba_alertas' => 'Alertas',
			'evolucao.aba_tabela' => 'Tabla',
			'evolucao.aba_graficos' => 'Gráficos',
			'evolucao.btn_registrar' => 'Registrar',
			'evolucao.btn_salvar' => 'GUARDAR REGISTRO',
			'evolucao.modal_novo' => 'Nuevo Registro Clínico',
			'evolucao.modal_editar' => 'Editar Registro Clínico',
			'evolucao.tipo_sangue' => 'Análisis de Sangre',
			'evolucao.tipo_corpo' => 'Bioimpedancia / Medidas',
			'evolucao.data_registro' => 'Fecha del Registro',
			'evolucao.instrucao_laudo' => 'Complete solo los marcadores presentes en su informe:',
			'evolucao.obs_opcional' => 'Observaciones (opcional)',
			'evolucao.sem_resultados' => 'Aún no hay resultados registrados',
			'evolucao.sem_resultados_desc' => 'Toque el botón de abajo para registrar su primer análisis de sangre o bioimpedancia y seguir su evolución.',
			'evolucao.tudo_na_faixa' => 'Último Examen: Todo en Rango',
			'evolucao.ultima_bio' => 'Última Bioimpedancia',
			'evolucao.historico_titulo' => 'Historial de Registros',
			'evolucao.sem_categoria' => 'Sin registros en esta categoría.',
			'evolucao.escolha_marcador' => 'Seleccione el Marcador',
			'evolucao.sem_dados_marcador' => 'No hay datos registrados para este marcador.',
			'evolucao.tooltip_email' => 'Enviar informe a mi correo',
			'evolucao.tooltip_copiar' => 'Copiar informe para el médico',
			'evolucao.msg_copiado' => '¡Informe copiado! Péguelo en un mensaje o llévelo a su consulta.',
			'evolucao.msg_salvo' => '¡Registro guardado con éxito!',
			'evolucao.msg_excluido' => '¡Registro eliminado con éxito!',
			'evolucao.excluir_titulo' => 'Eliminar Registro',
			'evolucao.excluir_desc' => '¿Está seguro de que desea eliminar este registro clínico? Esta acción no se puede deshacer.',
			'evolucao.btn_excluir' => 'Eliminar',
			'evolucao.alertas_titulo' => ({required Object qtd}) => '${qtd} Marcador(es) para Evaluación Médica',
			'evolucao.label_data' => ({required Object data}) => 'Fecha: ${data}',
			'evolucao.protocolo_data' => ({required Object protocolo}) => 'Protocolo en la fecha: ${protocolo}',
			'evolucao.ref_leve_medico' => ({required Object faixa}) => 'Ref: ${faixa} — Consúltelo con su médico.',
			'evolucao.hist_exame' => ({required Object data}) => 'Examen • ${data}',
			'evolucao.hist_marcadores' => ({required Object qtd}) => '${qtd} marcador(es) registrado(s)',
			'evolucao.hist_corpo' => ({required Object data}) => 'Cuerpo • ${data}',
			'evolucao.hist_medidas' => 'Medidas corporales',
			'evolucao.col_marcador' => 'Marcador',
			'evolucao.grafico_ref' => ({required Object sexo, required Object faixa}) => 'Rango de referencia (${sexo}): ${faixa}. El área verde indica la zona esperada.',
			'evolucao.helper_glicose' => ' • Use solo la toma en ayunas (no la Glucosa Estimada de HbA1c)',
			'evolucao.helper_hba1c' => ' • Ingrese el valor en % (HbA1c)',
			'evolucao.erro_sem_medida' => 'Complete al menos una medida.',
			'evolucao.erro_sem_resultado' => 'Complete al menos un resultado.',
			'evolucao.email_assunto' => 'Informe de Evolución Clínica - Control de Inyectables',
			'evolucao.rel_titulo' => 'INFORME DE EVOLUCIÓN CLÍNICA',
			'evolucao.rel_perfil' => ({required Object sexo, required Object idade}) => 'Perfil: ${sexo} | ${idade} años',
			'evolucao.rel_atencao' => ({required Object data}) => '⚠️ PUNTOS DE ATENCIÓN (${data}):',
			'evolucao.rel_critico' => 'CRÍTICO',
			'evolucao.rel_alerta' => 'ATENCIÓN',
			'evolucao.rel_ultimos_exames' => '🧪 ÚLTIMOS EXÁMENES DE LABORATORIO:',
			'evolucao.rel_protocolo_ativo' => ({required Object protocolo}) => 'Protocolo activo: ${protocolo}',
			'evolucao.rel_ultima_bio' => ({required Object data}) => '📏 ÚLTIMA BIOIMPEDANCIA / MEDIDAS (${data}):',
			'evolucao.rel_aviso' => 'Aviso: Informe generado para apoyar la consulta médica. No sustituye la evaluación profesional.',
			'cronograma_modal.titulo' => 'Período del Cronograma',
			'cronograma_modal.frasco_atual' => ({required Object vol}) => 'Frasco actual (${vol} mL)',
			'cronograma_modal.frasco_novo' => ({required Object vol}) => 'Frasco nuevo (${vol} mL)',
			'cronograma_modal.op_frasco' => 'Frasco entero',
			'cronograma_modal.op_frasco_sub' => 'Hasta agotar el saldo',
			'cronograma_modal.op_semanas' => 'Por Semanas',
			'cronograma_modal.op_semanas_sub' => 'Ej: 4 u 8 semanas',
			'cronograma_modal.op_meses' => 'Por Meses',
			'cronograma_modal.op_meses_sub' => 'Ej: 3 meses',
			'cronograma_modal.op_injecoes' => 'Por Inyecciones',
			'cronograma_modal.op_injecoes_sub' => 'Cant. exacta de dosis',
			'cronograma_modal.lbl_semanas' => 'Semanas',
			'cronograma_modal.lbl_meses' => 'Meses',
			'cronograma_modal.lbl_injecoes' => 'Inyecciones',
			'cronograma_modal.btn_gerar_uma' => 'GENERAR 1 APLICACIÓN',
			'cronograma_modal.btn_gerar_varias' => ({required Object qtd}) => 'GENERAR ${qtd} APLICACIONES',
			'cronograma_modal.btn_informe_qtd' => 'INGRESE LA CANTIDAD',
			'pro.title' => 'Controle de Injetáveis PRO',
			'pro.subtitle' => 'Protocolos ilimitados, inteligencia clínica y seguridad total en un solo lugar.',
			'pro.badgeBestValue' => 'MÁS POPULAR • 50% OFF',
			'pro.trialBadge' => '7 días gratis',
			'pro.earlyAdopterBanner' => '¡Eres un Miembro Fundador! Acceso PRO gratis por 30 días.',
			'pro.planAnnual' => 'Anual',
			'pro.planMonthly' => 'Mensual',
			'pro.planLifetime' => 'Vitalicio',
			'pro.perYear' => '/año',
			'pro.perMonth' => '/mes',
			'pro.oneTime' => 'pago único',
			'pro.ctaSubscribe' => 'Comenzar ahora',
			'pro.ctaStartTrial' => 'Probar 7 días gratis',
			'pro.restorePurchases' => 'Restaurar compras',
			'pro.restoredSuccess' => '¡Suscripción restaurada con éxito!',
			'pro.restoredEmpty' => 'No se encontró ninguna suscripción activa en esta cuenta de Google.',
			'pro.purchaseSuccess' => '¡Bienvenido a PRO! Todas las funciones están desbloqueadas.',
			'pro.purchaseError' => 'No se pudo completar la compra. Inténtalo de nuevo.',
			'pro.loadingPlans' => 'Cargando planes...',
			'pro.plansUnavailable' => 'Planes no disponibles ahora. Verifica tu conexión.',
			'pro.legalNotice' => 'La suscripción se renueva automáticamente salvo cancelación al menos 24h antes del fin del período actual en los ajustes de Google Play Store.',
			'pro.features.unlimitedMeds' => 'Medicamentos, ciclos ilimitados y Mezcla Segura',
			'pro.features.labEngine' => 'Motor completo de Exámenes (90/180/365d) e informe médico',
			'pro.features.clinicalEvolution' => 'Evolución Clínica ilimitada con gráficos comparativos',
			'pro.features.simulator' => 'Simulador Farmacocinético completo',
			'pro.features.aiAssistant' => 'Asistente Clínico IA (hasta 150 consultas/mes)',
			'pro.features.bloodPressure' => 'Diario de Presión Arterial (AMPA) con gráfico e informe',
			'pro.softPaywall.badge' => 'FUNCIÓN PRO',
			'pro.softPaywall.cta' => 'Ver Plan PRO',
			'pro.softPaywall.later' => 'Ahora no',
			'pressao.titulo' => 'Presión Arterial (AMPA)',
			'pressao.card_subtitulo' => 'Registra tu PA diaria (AMPA), pulso y medicamentos orales.',
			'pressao.ultima_medicao' => ({required Object pas, required Object pad, required Object bpm, required Object data}) => 'Última: ${pas}×${pad} mmHg${bpm} (${data})',
			'pressao.btn_medir' => 'Medir Presión',
			'pressao.modal_novo' => 'Nueva Medición de Presión',
			'pressao.modal_editar' => 'Editar Medición de Presión',
			'pressao.data' => 'Fecha',
			'pressao.hora' => 'Hora',
			'pressao.sistolica' => 'Sistólica',
			'pressao.diastolica' => 'Diastólica',
			'pressao.pulso' => 'Pulso',
			'pressao.momento_titulo' => 'Momento de la Medición',
			'pressao.momentos.jejum' => 'Al despertar (Ayunas)',
			'pressao.momentos.tarde' => 'Tarde / Post-protocolo',
			'pressao.momentos.noite' => 'Noche',
			'pressao.momentos.pos_treino' => 'Post-entreno',
			'pressao.momentos.sintomatico' => 'Sintomático',
			'pressao.orais_label' => 'Medicamentos Orales / Suplementos (opcional)',
			'pressao.orais_hint' => 'Ej: Clembuterol 40mcg, T4 100mcg...',
			'pressao.obs_label' => 'Observaciones (opcional)',
			'pressao.obs_hint' => 'Ej: 4h tras dosis, dolor de cabeza leve...',
			'pressao.btn_salvar' => 'GUARDAR MEDICIÓN',
			'pressao.erro_valores' => 'Ingrese valores válidos de Sistólica y Diastólica.',
			'pressao.msg_salvo' => '¡Medición registrada con éxito!',
			'pressao.msg_excluido' => '¡Medición eliminada con éxito!',
			'pressao.excluir_titulo' => 'Eliminar Medición',
			'pressao.excluir_desc' => '¿Está seguro de que desea eliminar esta medición de presión arterial? Esta acción no se puede deshacer.',
			'pressao.media_titulo' => ({required Object dias, required Object qtd}) => 'Promedio de los últimos ${dias} días (${qtd} mediciones)',
			'pressao.alerta_mrpa' => 'Promedio domiciliario superior a 130×80 mmHg (meta AMPA). Comparta el historial con su médico.',
			'pressao.grafico_pro_titulo' => 'Gráfico Evolutivo (Sistólica × Diastólica)',
			'pressao.grafico_pro_sub' => 'Función PRO — visualiza tendencias de 7, 14, 30 y 90 días.',
			'pressao.grafico_minimo' => 'Registre al menos 2 mediciones en el período para ver el gráfico.',
			'pressao.sem_medicoes' => 'Sin mediciones en los últimos días',
			'pressao.sem_medicoes_desc' => 'Registre su presión al despertar (en ayunas) y 4h a 6h después para seguir la respuesta al protocolo.',
			'pressao.historico_titulo' => 'Historial de Mediciones',
			'pressao.orais_prefix' => 'Orales: ',
			'pressao.tooltip_email' => 'Enviar informe por correo',
			'pressao.tooltip_copiar' => 'Copiar informe médico',
			'pressao.msg_copiado' => '¡Informe de presión copiado!',
			'pressao.class_normal' => 'PA Normal',
			'pressao.class_pre' => 'Prehipertensión',
			'pressao.class_est1' => 'Hipertensión Estadio 1',
			'pressao.class_est2' => 'Hipertensión Estadio 2',
			'pressao.class_est3' => 'Hipertensión Estadio 3',
			'clinico.acompanhamento' => 'Seguimiento',
			'clinico.alerta_critico_alto' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} elevado (${valor} ${unidade}). Lleve este resultado para evaluación médica.',
			'clinico.alerta_critico_baixo' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} muy bajo (${valor} ${unidade}). Lleve este resultado para evaluación médica.',
			'clinico.alerta_atencao_alto' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} por encima de la referencia (${valor} ${unidade}). Consúltelo con su médico.',
			'clinico.alerta_atencao_baixo' => ({required Object nome, required Object valor, required Object unidade}) => '${nome} por debajo de la referencia (${valor} ${unidade}). Consúltelo con su médico.',
			'clinico.alerta_normal' => 'Dentro del rango de referencia.',
			'clinico.categorias.seguranca' => 'Seguridad y Sangre',
			'clinico.categorias.figadoRins' => 'Hígado y Riñones',
			'clinico.categorias.lipidios' => 'Lípidos e Inflamación',
			'clinico.categorias.hormonal' => 'Hormonal',
			'clinico.categorias.metabolico' => 'Metabólico',
			'clinico.categorias.bioimpedancia' => 'Cuerpo y Bioimpedancia',
			'clinico.categorias.medidas' => 'Medidas Corporales',
			'clinico.marcadores.hematocrito' => 'Hematocrito',
			'clinico.marcadores.hemoglobina' => 'Hemoglobina',
			'clinico.marcadores.tgo' => 'TGO (AST)',
			'clinico.marcadores.tgp' => 'TGP (ALT)',
			'clinico.marcadores.ggt' => 'Gamma-GT (GGT)',
			'clinico.marcadores.ureia' => 'Urea',
			'clinico.marcadores.creatinina' => 'Creatinina',
			'clinico.marcadores.cpk' => 'CPK (Creatinquinasa)',
			'clinico.marcadores.cistatina_c' => 'Cistatina C',
			'clinico.marcadores.acido_urico' => 'Ácido Úrico',
			'clinico.marcadores.colesterol_total' => 'Colesterol Total',
			'clinico.marcadores.hdl' => 'Colesterol HDL',
			'clinico.marcadores.ldl' => 'Colesterol LDL',
			'clinico.marcadores.vldl' => 'Colesterol VLDL',
			'clinico.marcadores.triglicerideos' => 'Triglicéridos',
			'clinico.marcadores.apob' => 'Apolipoproteína B (ApoB)',
			'clinico.marcadores.pcr_us' => 'PCR Ultrasensible',
			'clinico.marcadores.ferritina' => 'Ferritina',
			'clinico.marcadores.ferro_serico' => 'Hierro Sérico',
			'clinico.marcadores.testosterona_total' => 'Testosterona Total',
			'clinico.marcadores.testosterona_livre' => 'Testosterona Libre',
			'clinico.marcadores.dht' => 'DHT (Dihidrotestosterona)',
			'clinico.marcadores.estradiol' => 'Estradiol (E2)',
			'clinico.marcadores.progesterona' => 'Progesterona',
			'clinico.marcadores.shbg' => 'SHBG',
			'clinico.marcadores.prolactina' => 'Prolactina',
			'clinico.marcadores.tsh' => 'TSH',
			'clinico.marcadores.t4_livre' => 'T4 Libre',
			'clinico.marcadores.psa_total' => 'PSA Total',
			'clinico.marcadores.psa_livre' => 'PSA Libre',
			'clinico.marcadores.glicemia' => 'Glucosa en Ayunas',
			'clinico.marcadores.insulina' => 'Insulina Basal',
			'clinico.marcadores.hba1c' => 'HbA1c (Hemogl. Glicosilada)',
			'clinico.marcadores.igf1' => 'IGF-1 (Somatomedina C)',
			'clinico.marcadores.vitamina_d' => 'Vitamina D (25-OH)',
			'clinico.marcadores.vitamina_b12' => 'Vitamina B12',
			'clinico.marcadores.peso_kg' => 'Peso Corporal',
			'clinico.marcadores.massa_magra_kg' => 'Masa Magra',
			'clinico.marcadores.bf_percent' => 'Grasa Corporal (BF)',
			'clinico.marcadores.gordura_visceral' => 'Grasa Visceral',
			'clinico.marcadores.cintura_cm' => 'Cintura / Abdomen',
			'clinico.marcadores.torax_cm' => 'Tórax',
			'clinico.marcadores.braco_cm' => 'Brazo',
			'clinico.marcadores.coxa_cm' => 'Muslo',
			'lab_engine.exames.hemograma' => 'Hemograma completo (atención a Hematocrito, Hemoglobina y Plaquetas)',
			'lab_engine.exames.glicemia_insulina' => 'Glucosa en ayunas, Insulina basal e Índice HOMA-IR',
			'lab_engine.exames.hba1c' => 'Hemoglobina Glicosilada (HbA1c)',
			'lab_engine.exames.lipidograma' => 'Colesterol Total, HDL, LDL, VLDL y Triglicéridos',
			'lab_engine.exames.apob_lpa' => 'Apolipoproteína B (ApoB) y Lipoproteína(a) [Lp(a) — solo 1 vez en la vida]',
			'lab_engine.exames.hepatico' => 'TGO (AST), TGP (ALT), Gamma-GT, Fosfatasa Alcalina y Bilirrubinas',
			'lab_engine.exames.renal' => 'Urea, Creatinina, TFGe, Examen general de orina y Relación Albúmina/Creatinina',
			'lab_engine.exames.cistatina_c' => 'Cistatina C (opcional — recomendada si hay alta masa muscular o Creatinina alterada)',
			'lab_engine.exames.eletrolitos' => 'Electrolitos (Sodio, Potasio, Magnesio y Calcio total)',
			'lab_engine.exames.inflamatorios' => 'PCR ultrasensible (PCR-us), Ferritina, Homocisteína, Ácido Úrico y CPK',
			'lab_engine.exames.hormonios_base_fem' => 'Testosterona Total (LC-MS/MS, si es posible), Testosterona Libre (calculada), SHBG, Albúmina, Estradiol (E2), Prolactina, LH, FSH, DHT (cuando corresponda), TSH, T4 Libre y T3 Libre (cuando corresponda)',
			'lab_engine.exames.hormonios_base_masc' => 'Testosterona Total/Libre (o calculada), SHBG, Albúmina, Estradiol (E2), Prolactina, LH y FSH (cuando corresponda), DHT (cuando corresponda), TSH, T4 Libre y T3 Libre (cuando corresponda)',
			'lab_engine.exames.vitaminas' => 'Vitaminas y Minerales (25-OH Vitamina D, Vitamina B12, Ácido Fólico y Zinc)',
			'lab_engine.exames.pa_mapa' => 'Presión Arterial Sistólica y Diastólica (Medición domiciliaria / MAPA 24h)',
			'lab_engine.exames.cardio_base' => 'ECG en reposo, Ecocardiograma transtorácico y Prueba de Esfuerzo',
			'lab_engine.exames.usg_abdome' => 'Ecografía abdominal total',
			'lab_engine.exames.bioimpedancia_dexa' => 'Bioimpedancia o DEXA corporal',
			'lab_engine.exames.amilase_lipase' => 'Amilasa y Lipasa (Páncreas)',
			'lab_engine.exames.cobre_zinco' => 'Cobre sérico, Ceruloplasmina y Zinc sérico',
			'lab_engine.exames.igf1' => 'IGF-1 (Somatomedina C)',
			'lab_engine.exames.ferro_serico' => 'Hierro Sérico',
			'lab_engine.exames.espermograma' => 'Espermograma (opcional / fertilidad)',
			'lab_engine.exames.psa' => 'PSA Total (PSA Libre solo si el Total está alterado)',
			'lab_engine.exames.urologico_prostata' => 'Examen urológico y Ecografía de próstata/vías urinarias',
			'lab_engine.exames.escore_calcio' => 'Score de Calcio / Angiotomografía Coronaria (según criterio médico)',
			_ => null,
		} ?? switch (path) {
			'lab_engine.exames.doppler_carotidas' => 'Doppler de carótidas y vertebrales',
			'lab_engine.exames.dexa_ossea' => 'Densitometría ósea (DEXA)',
			'lab_engine.exames.colonoscopia' => 'Colonoscopia (o sangre oculta en heces)',
			'lab_engine.exames.ferro_transferrina' => 'Hierro Sérico e Índice de Saturación de Transferrina',
			'lab_engine.exames.hormonios_fem' => 'Progesterona, DHEA-S y Androstenediona',
			'lab_engine.exames.beta_hcg' => 'Beta-hCG (tamizaje gestacional)',
			'lab_engine.exames.usg_pelvica_mamas' => 'Ecografía pélvica/transvaginal y Ecografía mamaria',
			'lab_engine.exames.papanicolau' => 'Papanicolaou (Preventivo)',
			'lab_engine.exames.mamografia' => 'Mamografía bilateral',
			'lab_engine.exames.totg_75g' => 'Prueba Oral de Tolerancia a la Glucosa (POTG 75g / Curva Glucémica e Insulínica)',
			'lab_engine.exames.fibroscan' => 'Elastografía Hepática (FibroScan)',
			'lab_engine.exames.polissonografia' => 'Polisomnografía (tamizaje de apnea del sueño)',
			'lab_engine.exames.proteinas_pre_albumina' => 'Proteínas Totales y Fracciones + Prealbúmina',
			'lab_engine.relatorio.cabecalho' => 'SUGERENCIA DE EXÁMENES DE LABORATORIO',
			'lab_engine.relatorio.subcabecalho' => 'Generado por la App Control de Inyectables',
			'lab_engine.relatorio.sec_lab' => '1. EXÁMENES DE LABORATORIO',
			'lab_engine.relatorio.sec_proto' => '2. ESPECÍFICOS DEL PROTOCOLO',
			'lab_engine.relatorio.sec_pond' => '3. PERFIL PONDERAL Y METABÓLICO',
			'lab_engine.relatorio.sec_cardio' => '4. CARDIOLÓGICOS',
			'lab_engine.relatorio.sec_img' => '5. IMAGEN Y TAMIZAJE',
			'lab_engine.relatorio.orientacoes_titulo' => 'ORIENTACIONES DE RECOLECCIÓN Y SEGUIMIENTO:',
			'lab_engine.relatorio.orient_1' => '• Ayuno de 8 a 12 horas (según orientación del laboratorio).',
			'lab_engine.relatorio.orient_2' => '• Recolección en valle (trough): realizar el día de la aplicación, ANTES de inyectar.',
			'lab_engine.relatorio.orient_3' => '• Evitar entrenamiento intenso en las 24–48h previas (evita alteración artificial de CPK y TGO/TGP).',
			'lab_engine.relatorio.orient_4' => '• Informar hormonas, medicamentos y suplementos en uso al momento de la toma.',
			'lab_engine.relatorio.orient_5' => '• Con uso continuo de testosterona, LH y FSH suelen permanecer suprimidos y solo se solicitan cuando esté clínicamente indicado.',
			'lab_engine.relatorio.ciclo_titulo' => 'VENTANA DEL CICLO MENSTRUAL (PERFIL FEMENINO):',
			'lab_engine.relatorio.ciclo_1' => '• LH, FSH y Estradiol: entre el 2º y el 5º día del ciclo (fase folicular).',
			'lab_engine.relatorio.ciclo_2' => '• Progesterona: cerca de 7 días antes de la menstruación esperada (fase lútea).',
			'lab_engine.relatorio.ciclo_3' => '• Atención: los exámenes normales no eliminan el riesgo de efectos virilizantes irreversibles (cambio de voz, hipertrofia clitoriana, alopecia).',
			'lab_engine.relatorio.angio_titulo' => 'PREPARACIÓN ESPECÍFICA — ANGIOTOMOGRAFÍA CORONARIA:',
			'lab_engine.relatorio.angio_1' => '• Requiere Creatinina reciente antes del examen (seguridad renal para contraste yodado).',
			'lab_engine.relatorio.angio_2' => '• Ayuno de 4 horas (diferente al ayuno de 8–12h de sangre).',
			'lab_engine.relatorio.angio_3' => '• Cero cafeína, pre-entrenos, energizantes o estimulantes en las 24h previas (mantiene la FC baja para nitidez de la imagen).',
			'lab_engine.relatorio.angio_4' => '• Informar al médico alergias al contraste o uso de metformina.',
			'lab_engine.relatorio.aviso_final' => 'Aviso: Lista informativa para discusión médica. Los síntomas agudos requieren evaluación inmediata sin esperar la ventana de 45 o 90 días.',
			'interferencias.secao_relatorio' => '⚠️ INTERFERENCIAS MEDICAMENTOSAS DETECTADAS:',
			'interferencias.orais_perfil_label' => 'Medicaciones Orales / Adyuvantes Continuos',
			'interferencias.orais_perfil_hint' => 'Ej.: Finasterida 1mg, Dutasterida, Biotina, Metformina, Creatina...',
			'interferencias.orais_perfil_helper' => 'Usado para detectar interferencias en exámenes (ej.: Finasterida × PSA).',
			'interferencias.psa_5ar_titulo' => 'Interferencia en el PSA (Inhibidor 5-alfa-reductasa)',
			'interferencias.psa_5ar_msg' => ({required Object substancia}) => '${substancia} reduce el PSA cerca de un 50% tras ~6 meses (riesgo de falso negativo). El valor debe corregirse (regla general: multiplicar por 2) y seguirse por el nadir. Informe obligatoriamente a su médico.',
			'interferencias.tremb_e2_titulo' => 'Interferencia en Estradiol (Inmunoensayo)',
			'interferencias.tremb_e2_msg' => ({required Object substancia}) => '${substancia} puede generar falso positivo elevado de Estradiol (E2) en inmunoensayos (ECLIA/CMIA). Prefiera medición por LC-MS/MS e informe a su médico.',
			'interferencias.nandro_testo_titulo' => 'Interferencia en Testosterona Total',
			'interferencias.nandro_testo_msg' => ({required Object substancia}) => '${substancia} puede presentar reactividad cruzada en inmunoensaios de Testosterona Total. Considere LC-MS/MS si hay discrepancia clínica.',
			'interferencias.biotina_titulo' => 'Interferencia en Tiroides y Hormonas (Biotina)',
			'interferencias.biotina_msg' => ({required Object substancia}) => '${substancia} en dosis altas puede alterar TSH (falso bajo) y T4 Libre (falso alto). Suspenda 48–72h antes de la toma y avise al laboratorio.',
			'interferencias.creatina_titulo' => 'Elevación Fisiológica de Creatinina',
			'interferencias.creatina_msg' => ({required Object substancia}) => '${substancia} y alta masa muscular pueden elevar la Creatinina sin daño renal real. Evalúe junto con Cistatina C.',
			'interferencias.metformina_titulo' => 'Atención a Vitamina B12 y Contraste',
			'interferencias.metformina_msg' => ({required Object substancia}) => '${substancia} de uso continuo puede reducir la Vitamina B12 y requiere orientación médica para pausa antes de exámenes con contraste yodado (ej.: Angiotomografía).',
			_ => null,
		};
	}
}
