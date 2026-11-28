import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_theme.dart';

/// App Store Policy-Compliant Rate Prompt Service.
///
/// Strictly follows Apple App Store Review Guidelines:
/// - Never filters or gates ratings by star count.
/// - Never offers rewards or incentives for ratings.
/// - Uses native `SKStoreReviewController.requestReview()` via `in_app_review`,
///   with fallback to the official App Store listing (`appStoreId: 6840382063`).
/// - Respects cooldowns (at most once every 30 days).
class RateService {
  static final RateService instance = RateService._();
  RateService._();

  static const String iosAppStoreId = '6840382063';
  static const String _prefLastPromptMs = 'pref_rate_last_prompt_ms';
  static const String _prefPositiveActions = 'pref_rate_positive_actions';

  final InAppReview _review = InAppReview.instance;

  /// Call after a positive user milestone (e.g. saving a cat song).
  /// Shows a friendly, non-gated prompt after 2+ positive actions with a 30-day cooldown.
  Future<void> recordPositiveActionAndMaybePrompt(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final actions = (prefs.getInt(_prefPositiveActions) ?? 0) + 1;
    await prefs.setInt(_prefPositiveActions, actions);

    if (actions < 2) return;

    final lastPromptMs = prefs.getInt(_prefLastPromptMs) ?? 0;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    const thirtyDaysMs = 30 * 24 * 60 * 60 * 1000;
    if (nowMs - lastPromptMs < thirtyDaysMs) return;

    await prefs.setInt(_prefLastPromptMs, nowMs);
    if (!context.mounted) return;
    await showRateDialog(context);
  }

  /// Shows an App Store-compliant rate dialog (no star gating, no incentives).
  Future<void> showRateDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final shouldRate = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.paperSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/app_icon.png',
                width: 72,
                height: 72,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.rateUsTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.rateUsBody,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppColors.inkMuted,
              ),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.notNow),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(ctx, true),
            icon: const Icon(Icons.star_rounded, size: 18),
            label: Text(l10n.rateUsButton),
          ),
        ],
      ),
    );

    if (shouldRate == true) {
      await requestNativeReview();
    }
  }

  /// Triggers Apple's native SKStoreReviewController (or Play In-App Review).
  Future<void> requestNativeReview() async {
    try {
      if (await _review.isAvailable()) {
        await _review.requestReview();
      } else {
        await openStoreListing();
      }
    } catch (_) {
      await openStoreListing();
    }
  }

  /// Directly opens the App Store page for iOS App ID `6840382063`.
  Future<void> openStoreListing() async {
    try {
      await _review.openStoreListing(appStoreId: iosAppStoreId);
    } catch (_) {}
  }
}
