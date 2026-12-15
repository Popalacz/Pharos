import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pharos/core/providers/cart_provider.dart';
import 'package:pharos/core/providers/reminders_provider.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:pharos/data/models/reminder_model.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reminders = context.watch<RemindersProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.remindersTitle.toUpperCase(),
          style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _buildBody(reminders, l10n),
    );
  }

  Widget _buildBody(RemindersProvider reminders, AppLocalizations l10n) {
    if (reminders.isLoading && reminders.reminders.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (reminders.hasError && reminders.reminders.isEmpty) {
      return _Message(
        icon: Icons.error_outline,
        text: l10n.remindersLoadError,
        action: TextButton(onPressed: reminders.reload, child: Text(l10n.retry)),
      );
    }

    if (reminders.reminders.isEmpty) {
      return _Message(icon: Icons.notifications_none_rounded, text: l10n.remindersEmpty);
    }

    return RefreshIndicator(
      onRefresh: reminders.reload,
      child: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: reminders.reminders.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s12),
        itemBuilder: (context, index) => _ReminderCard(reminder: reminders.reminders[index]),
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard({required this.reminder});

  final ReminderModel reminder;

  String _statusText(AppLocalizations l10n) =>
      reminder.isOverdue ? l10n.reminderOverdue(-reminder.daysLeft) : l10n.reminderDueIn(reminder.daysLeft);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dateFormat = DateFormat('dd.MM.yyyy');
    final statusColor = reminder.isOverdue
        ? AppColors.error
        : reminder.isDueSoon
            ? AppColors.accentText
            : AppColors.textSecondary;
    final imageUrl = reminder.product.getSizedImageUrl('home_default');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.text.withValues(alpha: 0.05)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 72,
              height: 72,
              child: imageUrl.isEmpty
                  ? Icon(Icons.image_not_supported_outlined, color: AppColors.border)
                  : CachedNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder.product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.text),
                ),
                const SizedBox(height: AppSpacing.s4),
                Text(
                  _statusText(l10n),
                  style: TextStyle(fontWeight: FontWeight.w700, color: statusColor),
                ),
                const SizedBox(height: AppSpacing.s4),
                Text(
                  l10n.reminderLastPurchase(dateFormat.format(reminder.lastPurchase)),
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
                const SizedBox(height: AppSpacing.s12),
                OutlinedButton.icon(
                  onPressed: () {
                    context.read<CartProvider>().addItem(reminder.product);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.addedToCart)));
                  },
                  icon: const Icon(Icons.add_shopping_cart_rounded, size: 18),
                  label: Text(l10n.reminderBuyAgain),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text, this.action});

  final IconData icon;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: AppColors.border),
            const SizedBox(height: AppSpacing.s16),
            Text(text, textAlign: TextAlign.center, style: TextStyle(color: AppColors.textMuted, height: 1.5)),
            ?action,
          ],
        ),
      ),
    );
  }
}
