// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Draw Cat Sound: Music Meow';

  @override
  String get studioSubtitle => 'Estúdio Musical Miau';

  @override
  String get tabDrawCat => 'Desenhar Gato';

  @override
  String get tabLibrary => 'Minha Biblioteca';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get freeDrawBadge => 'DESENHO LIVRE';

  @override
  String get heroTitle => 'Desenhe um Gato Cantor!';

  @override
  String get heroSubtitle =>
      '20 vozes de gato • 11 escalas • Batidas e quadros';

  @override
  String get startDrawing => 'Começar a Desenhar';

  @override
  String catTemplates(int count) {
    return 'Modelos de Gatos ($count)';
  }

  @override
  String get tapToPlayRemix => 'Toque para tocar e remixar';

  @override
  String get searchTemplatesHint =>
      'Buscar modelos (ex. pizza, novelo, sonolento)...';

  @override
  String get myCatLibrary => 'Minha Biblioteca de Gatos';

  @override
  String get newSong => 'Novo';

  @override
  String get noSavedSongsTitle => 'Nenhuma música salva ainda!';

  @override
  String get noSavedSongsBody =>
      'Desenhe um gato ou remixe um modelo e salve aqui.';

  @override
  String get createFirstSong => 'Criar Primeira Música';

  @override
  String get play => 'Tocar';

  @override
  String get stop => 'Parar';

  @override
  String get beats => 'Batidas';

  @override
  String get brush => 'Pincel';

  @override
  String get line => 'Linha';

  @override
  String get eraser => 'Borracha';

  @override
  String get save => 'Salvar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get saveCatSong => 'Salvar Música';

  @override
  String get songTitle => 'Título da Música';

  @override
  String savedToLibrary(String title) {
    return '\"$title\" salvo na Minha Biblioteca!';
  }

  @override
  String get canvasHintTitle => 'Desenhe um gato para fazer música!';

  @override
  String get canvasHintSubtitle => 'Linhas mais altas = miado mais agudo';

  @override
  String get settings => 'Ajustes';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Padrão do sistema';

  @override
  String get useRealCatSamples => 'Usar Sons Reais de Gato';

  @override
  String get useRealCatSamplesDesc => 'Tocar amostras WAV reais de gato e OIIA';

  @override
  String get showCanvasGrid => 'Mostrar Grade';

  @override
  String get showCanvasGridDesc => 'Exibir linhas guia de tom e ritmo';

  @override
  String get hapticFeedback => 'Feedback Tátil';

  @override
  String get hapticFeedbackDesc =>
      'Vibração leve ao escolher gatos e ferramentas';

  @override
  String get defaultPlayheadCat => 'Gato do Cursor Padrão';

  @override
  String get howToPlayTutorial => 'Tutorial Como Jogar';

  @override
  String get gotIt => 'Entendi!';

  @override
  String get rateUsTitle => 'Curtindo o Draw Cat Sound?';

  @override
  String get rateUsBody =>
      'Se você adora fazer música de gato, avalie nosso app na App Store!';

  @override
  String get rateUsButton => 'Avaliar na App Store';

  @override
  String get notNow => 'Agora Não';

  @override
  String get rateAppSetting => 'Avaliar Draw Cat Sound';

  @override
  String get rateAppSettingDesc => 'Apoie-nos com uma avaliação na App Store';

  @override
  String get vipTitle => 'Passe VIP Miau';

  @override
  String get vipBadge => 'VIP';

  @override
  String get vipActive => 'VIP Ativo — Sem Anúncios';

  @override
  String get vipUpgradeBannerTitle => 'Seja VIP — Remova Anúncios!';

  @override
  String get vipUpgradeBannerDesc =>
      'Estúdio sem anúncios, todos os gatos e criatividade sem limites';

  @override
  String get vipHeadline => 'Desbloqueie o Estúdio Miau Sem Anúncios';

  @override
  String get vipSubheadline =>
      'Crie e toque com todas as vozes de gato sem interrupções.';

  @override
  String get vipFeatureNoAds => 'Experiência 100% Sem Anúncios';

  @override
  String get vipFeatureAllCats => 'Todas as 20 Vozes de Gato e Amostras Reais';

  @override
  String get vipFeatureAllTemplates =>
      '37 Modelos, 15 Fundos e 10 Gatos do Cursor';

  @override
  String get vipFeatureUnlimited => 'Músicas Multiquadros e Batidas Ilimitadas';

  @override
  String get vipWeeklyPlan => 'Assinatura VIP Semanal';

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
      'O pagamento será cobrado na conta Apple ID na confirmação. A assinatura renova automaticamente, salvo cancelamento 24h antes do término.';

  @override
  String get termsOfUse => 'Termos de Uso';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get watchAdToUnlock => 'Assistir Anúncio';

  @override
  String get rewardEarned => 'Miau! Recompensa desbloqueada!';

  @override
  String get purchaseRestored => 'Compras VIP restauradas! Anúncios removidos.';

  @override
  String get purchaseSuccess =>
      'Bem-vindo ao VIP! Todos os anúncios foram removidos.';

  @override
  String get purchaseFailed =>
      'Não foi possível concluir a compra. Tente novamente.';

  @override
  String get attPrompt =>
      'Este identificador será usado para entregar anúncios personalizados.';
}
