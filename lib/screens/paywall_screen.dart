import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/generated/app_localizations.dart';
import '../services/vip_service.dart';
import '../theme/app_theme.dart';

/// Fancy StoreKit VIP Paywall ($9.99/week) with Apple App Store Guideline 3.1.2
/// compliant subscription disclosures, Restore Purchases, and live VIP updates.
class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  static Future<void> show(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => const PaywallScreen(),
      ),
    );
  }

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.045).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    VipService.instance.addListener(_onVipChange);
  }

  void _onVipChange() {
    if (!mounted) return;
    if (VipService.instance.isVip) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.purchaseSuccess),
          backgroundColor: AppColors.accentMint,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.of(context).maybePop();
    }
  }

  @override
  void dispose() {
    VipService.instance.removeListener(_onVipChange);
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _handleSubscribe() async {
    final l10n = AppLocalizations.of(context);
    final started = await VipService.instance.buyWeeklyVip();
    if (!started && mounted && VipService.instance.lastError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.purchaseFailed} (${VipService.instance.lastError})'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.accentCoral,
        ),
      );
    }
  }

  Future<void> _handleRestore() async {
    final l10n = AppLocalizations.of(context);
    await VipService.instance.restorePurchases();
    if (!mounted) return;
    if (VipService.instance.isVip) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.purchaseRestored),
          backgroundColor: AppColors.accentMint,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: VipService.instance,
      builder: (context, _) {
        final vip = VipService.instance;
        final price = vip.displayPrice;

        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF221A2E),
                  Color(0xFF392347),
                  Color(0xFF1F1B2B),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Top Bar: Close & Restore
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white.withValues(alpha: 0.12),
                          ),
                          icon: const Icon(Icons.close_rounded, color: Colors.white),
                        ),
                        TextButton(
                          onPressed: vip.isLoading ? null : _handleRestore,
                          child: Text(
                            l10n.vipRestorePurchases,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(22, 6, 22, 16),
                      child: Column(
                        children: [
                          // Glowing Cat VIP Crown Hero
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 142,
                                height: 142,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      AppColors.accentOrange.withValues(alpha: 0.55),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: 106,
                                height: 106,
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFFFD86F), Color(0xFFFF7A59)],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.accentOrange.withValues(alpha: 0.45),
                                      blurRadius: 24,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/images/app_icon.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 6,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFFFFD86F), Color(0xFFE89E09)],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.workspace_premium_rounded,
                                        size: 15,
                                        color: Color(0xFF2B1C06),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        l10n.vipTitle.toUpperCase(),
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF2B1C06),
                                          letterSpacing: 0.8,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Text(
                            l10n.vipHeadline,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l10n.vipSubheadline,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Feature List Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.14),
                              ),
                            ),
                            child: Column(
                              children: [
                                _featureRow(
                                  Icons.block_rounded,
                                  const Color(0xFFFF8C69),
                                  l10n.vipFeatureNoAds,
                                ),
                                const SizedBox(height: 12),
                                _featureRow(
                                  Icons.pets_rounded,
                                  const Color(0xFFFFD86F),
                                  l10n.vipFeatureAllCats,
                                ),
                                const SizedBox(height: 12),
                                _featureRow(
                                  Icons.auto_awesome_rounded,
                                  const Color(0xFF4CD9E8),
                                  l10n.vipFeatureAllTemplates,
                                ),
                                const SizedBox(height: 12),
                                _featureRow(
                                  Icons.music_note_rounded,
                                  const Color(0xFF7BE495),
                                  l10n.vipFeatureUnlimited,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Weekly Subscription Plan Card ($9.99/week)
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFFFFD86F).withValues(alpha: 0.22),
                                  const Color(0xFFFF7A59).withValues(alpha: 0.18),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: const Color(0xFFFFD86F),
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFFD86F),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check_rounded,
                                    color: Color(0xFF2B1C06),
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.vipWeeklyPlan,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        l10n.vipWeeklyPrice(price),
                                        style: const TextStyle(
                                          color: Color(0xFFFFD86F),
                                          fontWeight: FontWeight.w700,
                                          fontSize: 17,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFF7A59),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    l10n.vipBadge,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Animated CTA Subscribe Button
                          ScaleTransition(
                            scale: _pulseAnim,
                            child: SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFFFC857), Color(0xFFFF6B57)],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.accentCoral.withValues(alpha: 0.45),
                                      blurRadius: 16,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: vip.isLoading ? null : _handleSubscribe,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  child: vip.isLoading
                                      ? const SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Text(
                                          l10n.vipSubscribeButton(price),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 17,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // App Store Guideline 3.1.2 Legal Disclosure
                          Text(
                            l10n.vipLegalNote,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white54,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () => _openUrl(
                                  'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/',
                                ),
                                child: Text(
                                  l10n.termsOfUse,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                              const Text('•', style: TextStyle(color: Colors.white38)),
                              TextButton(
                                onPressed: () => _openUrl(
                                  'https://sites.google.com/view/app-sens-ffh-red-tool/home',
                                ),
                                child: Text(
                                  l10n.privacyPolicy,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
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
      },
    );
  }

  Widget _featureRow(IconData icon, Color color, String text) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, color: color, size: 19),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
