import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/draw_project.dart';
import '../services/ad_service.dart';
import '../services/cat_audio_engine.dart';
import '../services/locale_controller.dart';
import '../services/project_repository.dart';
import '../services/rate_service.dart';
import '../services/settings_repository.dart';
import '../services/vip_service.dart';
import '../theme/app_theme.dart';
import '../widgets/project_thumbnail.dart';
import 'paywall_screen.dart';
import 'studio_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProjectRepository _projectRepo = ProjectRepository();
  final SettingsRepository _settingsRepo = SettingsRepository();

  int _tabIndex = 0;
  List<DrawProject> _templates = const [];
  List<DrawProject> _userProjects = const [];
  bool _loading = true;
  String _searchQuery = '';

  // Settings state
  bool _haptics = true;
  bool _showGrid = true;
  bool _useRealSamples = false;
  String _defaultSticker = ProjectRepository.playheadStickers.first;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    final templates = await _projectRepo.loadTemplates();
    final saved = await _projectRepo.loadUserProjects();
    final haptics = await _settingsRepo.getHapticsEnabled();
    final showGrid = await _settingsRepo.getShowGrid();
    final useSamples = await _settingsRepo.getUseRealSamples();
    final sticker = await _settingsRepo.getDefaultSticker();
    CatAudioEngine.instance.useRealSamples = useSamples;

    if (!mounted) return;
    setState(() {
      _templates = templates;
      _userProjects = saved;
      _haptics = haptics;
      _showGrid = showGrid;
      _useRealSamples = useSamples;
      _defaultSticker = sticker;
      _loading = false;
    });
  }

  Future<void> _refreshUserProjects() async {
    final saved = await _projectRepo.loadUserProjects();
    if (!mounted) return;
    setState(() => _userProjects = saved);
  }

  Future<void> _openStudio(
    DrawProject project, {
    bool autoPlay = false,
    bool mayShowInterstitial = false,
  }) async {
    if (mayShowInterstitial) {
      AdService.instance.showInterstitialIfReady();
    }
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudioScreen(
          project: project,
          projectRepository: _projectRepo,
          settingsRepository: _settingsRepo,
          autoPlay: autoPlay,
        ),
      ),
    );
    await _refreshUserProjects();
  }

  void _openNewDrawing() {
    final fresh = DrawProject.empty(title: 'My Cat Melody').copyWith(
      playheadStickerAsset: _defaultSticker,
    );
    _openStudio(fresh);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: VipService.instance,
      builder: (context, _) {
        final isVip = VipService.instance.isVip;

        return Scaffold(
          body: Column(
            children: [
              Expanded(
                child: IndexedStack(
                  index: _tabIndex,
                  children: [
                    _buildHomeTab(l10n, isVip),
                    _buildLibraryTab(l10n),
                    _buildSettingsTab(l10n, isVip),
                  ],
                ),
              ),
              const AdBannerSlot(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tabIndex,
            backgroundColor: AppColors.paperSurface,
            indicatorColor: AppColors.accentOrange.withValues(alpha: 0.2),
            onDestinationSelected: (i) => setState(() => _tabIndex = i),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.pets_outlined),
                selectedIcon: const Icon(Icons.pets_rounded, color: AppColors.accentOrange),
                label: l10n.tabDrawCat,
              ),
              NavigationDestination(
                icon: const Icon(Icons.library_music_outlined),
                selectedIcon:
                    const Icon(Icons.library_music_rounded, color: AppColors.accentOrange),
                label: l10n.tabLibrary,
              ),
              NavigationDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings_rounded, color: AppColors.accentOrange),
                label: l10n.tabSettings,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHomeTab(AppLocalizations l10n, bool isVip) {
    final filtered = _searchQuery.trim().isEmpty
        ? _templates
        : _templates
            .where((t) =>
                t.title.toLowerCase().contains(_searchQuery.trim().toLowerCase()))
            .toList();

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'assets/images/app_icon.png',
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.appTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                        Text(
                          l10n.studioSubtitle,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  // VIP Crown Pill
                  InkWell(
                    onTap: () => PaywallScreen.show(context),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isVip
                              ? [const Color(0xFF4CC9B0), const Color(0xFF2FA890)]
                              : [const Color(0xFFFFC857), const Color(0xFFFF6B57)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.workspace_premium_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l10n.vipBadge,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton.filledTonal(
                    tooltip: l10n.howToPlayTutorial,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.paperSurface,
                    ),
                    onPressed: () => _showTutorialDialog(l10n),
                    icon: const Icon(Icons.help_outline_rounded, color: AppColors.ink),
                  ),
                ],
              ),
            ),
          ),

          // Hero Draw New Cat Card
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: GestureDetector(
                onTap: _openNewDrawing,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFB84D), Color(0xFFFF885B)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accentOrange.withValues(alpha: 0.32),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                l10n.freeDrawBadge,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.heroTitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.heroSubtitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.brush_rounded,
                                    color: AppColors.accentCoral,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    l10n.startDrawing,
                                    style: const TextStyle(
                                      color: AppColors.ink,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 92,
                        height: 92,
                        child: Image.asset(
                          'assets/cat_faces/img_cat_face_01.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Native Advanced Ad Card (automatically hidden for VIP users)
          const SliverToBoxAdapter(child: AdNativeCard()),

          // Templates Section Header & Search
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.catTemplates(_templates.length),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      Text(
                        l10n.tapToPlayRemix,
                        style: const TextStyle(fontSize: 12, color: AppColors.inkMuted),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    onChanged: (v) => setState(() => _searchQuery = v),
                    decoration: InputDecoration(
                      hintText: l10n.searchTemplatesHint,
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      fillColor: AppColors.paperSurface,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_loading)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.86,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final template = filtered[index];
                    return _TemplateCard(
                      project: template,
                      onTap: () => _openStudio(
                        template.copyWith(playheadStickerAsset: _defaultSticker),
                        autoPlay: true,
                        mayShowInterstitial: true,
                      ),
                    );
                  },
                  childCount: filtered.length,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLibraryTab(AppLocalizations l10n) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.myCatLibrary,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                FilledButton.icon(
                  onPressed: _openNewDrawing,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: Text(l10n.newSong),
                ),
              ],
            ),
          ),
          Expanded(
            child: _userProjects.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/cat_faces/img_cat_face_06.png',
                            width: 84,
                            height: 84,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            l10n.noSavedSongsTitle,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l10n.noSavedSongsBody,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.inkMuted),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: _openNewDrawing,
                            child: Text(l10n.createFirstSong),
                          ),
                        ],
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: _userProjects.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.84,
                    ),
                    itemBuilder: (context, index) {
                      final proj = _userProjects[index];
                      return _TemplateCard(
                        project: proj,
                        onTap: () => _openStudio(proj),
                        onDelete: () async {
                          await _projectRepo.deleteUserProject(proj.id);
                          await _refreshUserProjects();
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTab(AppLocalizations l10n, bool isVip) {
    final currentLocaleCode = LocaleController.instance.locale?.languageCode;
    final currentLangOption = LocaleController.options.firstWhere(
      (o) => o.code == currentLocaleCode,
      orElse: () => LocaleController.options.first,
    );

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Text(
            l10n.settings,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 14),

          // VIP Upgrade Banner
          GestureDetector(
            onTap: () => PaywallScreen.show(context),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isVip
                      ? [const Color(0xFF39B79E), const Color(0xFF288977)]
                      : [const Color(0xFF3D2452), const Color(0xFF6B3678)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.workspace_premium_rounded,
                      color: Color(0xFFFFD86F),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isVip ? l10n.vipActive : l10n.vipUpgradeBannerTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.vipUpgradeBannerDesc,
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: Colors.white),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Language & Rate Card
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language_rounded, color: AppColors.accentOrange),
                  title: Text(l10n.language),
                  subtitle: Text(
                    currentLangOption.code == null
                        ? l10n.systemDefault
                        : '${currentLangOption.nativeName} (${currentLangOption.regionHint})',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showLanguageSheet(l10n),
                ),
                const Divider(height: 1, color: AppColors.border),
                ListTile(
                  leading: const Icon(Icons.star_rounded, color: AppColors.accentOrange),
                  title: Text(l10n.rateAppSetting),
                  subtitle: Text(l10n.rateAppSettingDesc),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => RateService.instance.openStoreListing(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(l10n.useRealCatSamples),
                  subtitle: Text(l10n.useRealCatSamplesDesc),
                  value: _useRealSamples,
                  activeThumbColor: AppColors.accentOrange,
                  onChanged: (v) async {
                    setState(() => _useRealSamples = v);
                    CatAudioEngine.instance.useRealSamples = v;
                    await _settingsRepo.setUseRealSamples(v);
                  },
                ),
                const Divider(height: 1, color: AppColors.border),
                SwitchListTile(
                  title: Text(l10n.showCanvasGrid),
                  subtitle: Text(l10n.showCanvasGridDesc),
                  value: _showGrid,
                  activeThumbColor: AppColors.accentOrange,
                  onChanged: (v) async {
                    setState(() => _showGrid = v);
                    await _settingsRepo.setShowGrid(v);
                  },
                ),
                const Divider(height: 1, color: AppColors.border),
                SwitchListTile(
                  title: Text(l10n.hapticFeedback),
                  subtitle: Text(l10n.hapticFeedbackDesc),
                  value: _haptics,
                  activeThumbColor: AppColors.accentOrange,
                  onChanged: (v) async {
                    setState(() => _haptics = v);
                    await _settingsRepo.setHapticsEnabled(v);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.defaultPlayheadCat,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: ProjectRepository.playheadStickers.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, idx) {
                  final asset = ProjectRepository.playheadStickers[idx];
                  final selected = _defaultSticker == asset;
                  return GestureDetector(
                    onTap: () async {
                      setState(() => _defaultSticker = asset);
                      await _settingsRepo.setDefaultSticker(asset);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.accentOrange.withValues(alpha: 0.16)
                            : AppColors.paperBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected ? AppColors.accentOrange : AppColors.border,
                          width: selected ? 2.5 : 1,
                        ),
                      ),
                      child: Image.asset(asset, fit: BoxFit.contain),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book_rounded, color: AppColors.accentOrange),
              title: Text(l10n.howToPlayTutorial),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showTutorialDialog(l10n),
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageSheet(AppLocalizations l10n) {
    final currentCode = LocaleController.instance.locale?.languageCode;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.paperSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.65,
        maxChildSize: 0.85,
        builder: (_, scrollController) => Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.language,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: LocaleController.options.length,
                itemBuilder: (_, idx) {
                  final opt = LocaleController.options[idx];
                  final selected = opt.code == currentCode;
                  return ListTile(
                    title: Text(
                      opt.code == null ? l10n.systemDefault : opt.nativeName,
                      style: TextStyle(
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                      ),
                    ),
                    subtitle: Text(opt.regionHint),
                    trailing: selected
                        ? const Icon(Icons.check_circle_rounded, color: AppColors.accentOrange)
                        : null,
                    onTap: () async {
                      await LocaleController.instance.setLocaleCode(opt.code);
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTutorialDialog(AppLocalizations l10n) {
    final pages = [
      (
        'assets/images/img_tutorial_1.webp',
        l10n.heroTitle,
        l10n.canvasHintTitle,
      ),
      (
        'assets/images/img_tutorial_2.webp',
        l10n.heroSubtitle,
        l10n.canvasHintSubtitle,
      ),
      (
        'assets/images/img_tutorial_3.webp',
        l10n.tapToPlayRemix,
        l10n.noSavedSongsBody,
      ),
    ];

    showDialog<void>(
      context: context,
      builder: (context) {
        final pageController = PageController();
        return Dialog(
          backgroundColor: AppColors.paperSurface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          child: SizedBox(
            height: 430,
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: pages.length,
                    itemBuilder: (_, i) {
                      final (img, title, body) = pages[i];
                      return Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.asset(img, fit: BoxFit.cover),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              body,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l10n.gotIt),
                    ),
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

class _TemplateCard extends StatelessWidget {
  final DrawProject project;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const _TemplateCard({
    required this.project,
    required this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.paperSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ProjectThumbnail(project: project, borderRadius: 14),
                    Positioned(
                      right: 6,
                      bottom: 6,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.accentOrange,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.accentOrange.withValues(alpha: 0.35),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    if (onDelete != null)
                      Positioned(
                        right: 4,
                        top: 4,
                        child: GestureDetector(
                          onTap: onDelete,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.9),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.delete_outline_rounded,
                              size: 16,
                              color: AppColors.accentCoral,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${project.bpm.round()} BPM • ${project.scale.displayName}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
