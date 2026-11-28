// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'Estudio Musical Miau';

  @override
  String get tabDrawCat => 'Dibujar Gato';

  @override
  String get tabLibrary => 'Mi Biblioteca';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get freeDrawBadge => 'DIBUJO LIBRE';

  @override
  String get heroTitle => '¡Dibuja un Gato Cantante!';

  @override
  String get heroSubtitle => '20 voces de gato • 11 escalas • Ritmos y cuadros';

  @override
  String get startDrawing => 'Empezar a Dibujar';

  @override
  String catTemplates(int count) {
    return 'Plantillas de Gatos ($count)';
  }

  @override
  String get tapToPlayRemix => 'Toca para reproducir y mezclar';

  @override
  String get searchTemplatesHint =>
      'Buscar plantillas (ej. pizza, lana, dormilón)...';

  @override
  String get myCatLibrary => 'Mi Biblioteca de Gatos';

  @override
  String get newSong => 'Nuevo';

  @override
  String get noSavedSongsTitle => '¡Aún no tienes canciones guardadas!';

  @override
  String get noSavedSongsBody =>
      'Dibuja un gato o mezcla una plantilla y toca guardar.';

  @override
  String get createFirstSong => 'Crear Primera Canción';

  @override
  String get play => 'Reproducir';

  @override
  String get stop => 'Detener';

  @override
  String get beats => 'Ritmos';

  @override
  String get brush => 'Pincel';

  @override
  String get line => 'Línea';

  @override
  String get eraser => 'Borrador';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get saveCatSong => 'Guardar Canción';

  @override
  String get songTitle => 'Título de la Canción';

  @override
  String savedToLibrary(String title) {
    return '¡\"$title\" guardado en Mi Biblioteca!';
  }

  @override
  String get canvasHintTitle => '¡Dibuja un gato para crear música!';

  @override
  String get canvasHintSubtitle => 'Líneas más altas = maullido más agudo';

  @override
  String get settings => 'Ajustes';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Predeterminado del sistema';

  @override
  String get useRealCatSamples => 'Usar Sonidos Reales de Gato';

  @override
  String get useRealCatSamplesDesc =>
      'Reproduce muestras WAV reales de gato y OIIA';

  @override
  String get showCanvasGrid => 'Mostrar Cuadrícula';

  @override
  String get showCanvasGridDesc => 'Muestra líneas guía de tono y ritmo';

  @override
  String get hapticFeedback => 'Vibración Háptica';

  @override
  String get hapticFeedbackDesc =>
      'Respuesta táctil al elegir gatos y herramientas';

  @override
  String get defaultPlayheadCat => 'Gato del Cabezal Predeterminado';

  @override
  String get howToPlayTutorial => 'Tutorial de Cómo Jugar';

  @override
  String get gotIt => '¡Entendido!';

  @override
  String get rateUsTitle => '¿Te gusta Draw Cat Sound?';

  @override
  String get rateUsBody =>
      'Si te encanta hacer música con gatos, ¿nos ayudas con una calificación en el App Store?';

  @override
  String get rateUsButton => 'Calificar en App Store';

  @override
  String get notNow => 'Ahora No';

  @override
  String get rateAppSetting => 'Calificar Draw Cat Sound';

  @override
  String get rateAppSettingDesc => 'Apóyanos con una reseña en el App Store';

  @override
  String get vipTitle => 'Pase VIP Miau';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP Activo — Sin Anuncios';

  @override
  String get vipUpgradeBannerTitle => '¡Hazte VIP — Sin Anuncios!';

  @override
  String get vipUpgradeBannerDesc =>
      'Estudio sin anuncios, todos los gatos y creatividad ilimitada';

  @override
  String get vipHeadline => 'Desbloquea el Estudio Miau Sin Anuncios';

  @override
  String get vipSubheadline =>
      'Crea, mezcla y toca con cada voz de gato sin interrupciones.';

  @override
  String get vipFeatureNoAds => 'Experiencia 100% Sin Anuncios';

  @override
  String get vipFeatureAllCats => 'Las 20 Voces de Gato y Muestras Reales';

  @override
  String get vipFeatureAllTemplates =>
      '37 Plantillas, 15 Fondos y 10 Gatos de Cabezal';

  @override
  String get vipFeatureUnlimited => 'Canciones Multicapa y Ritmos Ilimitados';

  @override
  String get vipWeeklyPlan => 'Suscripción VIP Semanal';

  @override
  String vipWeeklyPrice(String price) {
    return '$price / semana';
  }

  @override
  String vipSubscribeButton(String price) {
    return 'Continuar — $price/semana';
  }

  @override
  String get vipRestorePurchases => 'Restaurar Compras';

  @override
  String get vipLegalNote =>
      'El pago se cargará a tu cuenta de Apple ID al confirmar. La suscripción se renueva automáticamente a menos que se cancele 24 horas antes del final del período.';

  @override
  String get termsOfUse => 'Términos de Uso';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get watchAdToUnlock => 'Ver Anuncio Corto';

  @override
  String get rewardEarned => '¡Miau! ¡Recompensa desbloqueada!';

  @override
  String get purchaseRestored =>
      '¡Compras VIP restauradas! Anuncios eliminados.';

  @override
  String get purchaseSuccess =>
      '¡Bienvenido a VIP! Todos los anuncios fueron eliminados.';

  @override
  String get purchaseFailed =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get attPrompt =>
      'Este identificador se utilizará para mostrarte anuncios personalizados.';
}
