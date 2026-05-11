import 'package:flutter/material.dart';
import 'package:components/components.dart';
import 'package:ui_components/ui_components.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<({IconData icon, String label})> _quickActions =
      <({IconData icon, String label})>[
    (icon: Icons.mic_none_rounded, label: 'Record'),
    (icon: Icons.text_snippet_outlined, label: 'Transcribe'),
    (icon: Icons.auto_awesome_outlined, label: 'Summarize'),
    (icon: Icons.note_alt_outlined, label: 'Notes'),
  ];

  static const List<({String title, String subtitle, String time})>
      _recentItems = <({String title, String subtitle, String time})>[
    (
      title: 'Sprint Planning Notes',
      subtitle: 'Summarized 12 min recording with 6 action points.',
      time: '2h ago',
    ),
    (
      title: 'Client Follow-up Draft',
      subtitle: 'Generated email draft with updated timelines.',
      time: 'Yesterday',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            112,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Good evening, Frameluak',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Your audio workspace is synced and ready.',
                style: textTheme.bodyMedium
                    ?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.xl),
              _ActivityCard(textTheme: textTheme),
              const SizedBox(height: 22),
              const SectionHeader(title: 'Quick Actions'),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _quickActions
                    .map(
                      (item) =>
                          _QuickActionItem(icon: item.icon, label: item.label),
                    )
                    .toList(growable: false),
              ),
              const SizedBox(height: AppSpacing.xxl),
              const SectionHeader(
                title: 'Recent',
                actionLabel: 'View all',
              ),
              const SizedBox(height: AppSpacing.md),
              ..._recentItems.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: _RecentCard(
                    title: item.title,
                    subtitle: item.subtitle,
                    time: item.time,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        items: const <AppBottomNavItem>[
          AppBottomNavItem(icon: Icons.home_rounded, label: 'Home'),
          AppBottomNavItem(icon: Icons.history_rounded, label: 'History'),
          AppBottomNavItem(
            icon: Icons.insert_drive_file_outlined,
            label: 'Files',
          ),
          AppBottomNavItem(
              icon: Icons.person_outline_rounded, label: 'Profile'),
        ],
        selectedIndex: 0,
        onItemTap: (_) {},
        showCenterAction: true,
        centerActionIcon: Icons.mic_rounded,
        onCenterActionTap: () {},
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        gradient: const LinearGradient(
          colors: <Color>[
            AppColors.surfaceInverse,
            AppColors.primary,
            AppColors.info,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.primary.withOpacity(0.22),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Today\'s Activity',
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              _MetricItem(value: '04', label: 'Recordings'),
              _MetricItem(value: '38m', label: 'Audio Time'),
              _MetricItem(value: '11', label: 'Highlights'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  const _MetricItem({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          value,
          style: textTheme.headlineSmall?.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: AppColors.white.withOpacity(0.82),
          ),
        ),
      ],
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  const _QuickActionItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      children: <Widget>[
        SizedBox(
          width: 66,
          height: 66,
          child: AppSurfaceCard(
            borderRadius: AppRadius.lg,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: AppColors.textPrimary.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
            child: Icon(icon, color: AppColors.info, size: 30),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _RecentCard extends StatelessWidget {
  const _RecentCard({
    required this.title,
    required this.subtitle,
    required this.time,
  });

  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      borderRadius: 18,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.info.withOpacity(0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.graphic_eq_rounded, color: AppColors.info),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  subtitle,
                  style: textTheme.bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.smPlus),
          Text(
            time,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
