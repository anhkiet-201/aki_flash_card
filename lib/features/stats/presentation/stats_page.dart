import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:stitch/core/theme/app_colors.dart';
import 'package:stitch/core/utils/controller_mixin.dart';
import 'package:stitch/core/widgets/app_card.dart';
import 'package:stitch/core/widgets/app_header.dart';
import 'package:stitch/features/stats/presentation/stats_store.dart';

class StatsPage extends StatelessWidget with Controller<StatsStore> {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    store.loadStats();

    return Scaffold(
      appBar: const AppHeader(title: 'Stats', showBack: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Observer(
          builder: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Level and XP
              _buildLevelSection(context),
              const SizedBox(height: 24),

              // Activity Section
              Text(
                'Activity',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),

              _StatsCard(
                title: 'Cards Mastered vs. Learning',
                value: '${store.cardsMastered}/${store.cardsLearning}',
                backgroundImage: 'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?q=80&w=2670&auto=format&fit=crop',
              ),
              const SizedBox(height: 16),
              _StatsCard(
                title: 'Study Activity',
                value: '${store.studyActivity}',
                backgroundImage: 'https://images.unsplash.com/photo-1557683316-973673baf926?q=80&w=2629&auto=format&fit=crop',
              ),

              const SizedBox(height: 24),

              // Insights Section
              Text(
                'Insights',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              _StatsCard(
                title: 'Current Streak',
                value: '${store.streak} Days',
                backgroundImage: 'https://images.unsplash.com/photo-1550684848-fac1c5b4e853?q=80&w=2670&auto=format&fit=crop',
              ),
              const SizedBox(height: 16),
              _StatsCard(
                title: 'Best Study Time',
                value: store.bestStudyTime,
                backgroundImage: 'https://images.unsplash.com/photo-1495195129352-aeb325a55b65?q=80&w=2676&auto=format&fit=crop',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLevelSection(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Level ${store.level}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: store.currentXp / store.totalXp,
            backgroundColor: AppColors.inputBackground,
            color: AppColors.primaryText,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Text(
            '${store.currentXp}/${store.totalXp} XP',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.secondaryText,
                ),
          ),
        ],
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final String backgroundImage;

  const _StatsCard({
    required this.title,
    required this.value,
    required this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(backgroundImage),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.4),
            BlendMode.darken,
          ),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
