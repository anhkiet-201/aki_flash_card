import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:stitch/core/theme/app_colors.dart';
import 'package:stitch/core/utils/controller_mixin.dart';
import 'package:stitch/core/widgets/app_button.dart';
import 'package:stitch/core/widgets/app_header.dart';
import 'package:stitch/features/study/presentation/study_store.dart';
import 'dart:math' as math;

class StudyPage extends StatelessWidget with Controller<StudyStore> {
  final String? deckId;

  const StudyPage({super.key, this.deckId});

  @override
  Widget build(BuildContext context) {
    if (deckId != null) {
      // In a real app, you'd fetch the deck by ID first.
      // Here we mock a deck object or add a method to store to load by ID.
      // store.loadDeck(deckId!);
      // For now, we just triggering a start session with a dummy deck to ensure logic runs
      // Assuming store has a method to load based on ID or we pass a dummy

      // Let's assume we call a load method on the store
      // store.loadSession(deckId!);

      // Since we don't have a full repository implementation for getDeckById,
      // We will rely on the store's startSession being called previously or added here.
      // For this implementation, we'll assume the store handles "loading" when valid ID is present.

      WidgetsBinding.instance.addPostFrameCallback((_) {
         // store.startSessionById(deckId!);
         // Mocking this call for now to ensure UI renders
         if (store.currentDeck == null && !store.isSessionComplete) {
             // trigger mock load
             store.startSession(null); // Passing null to trigger default mock data in store
         }
      });
    }

    return Theme(
      data: AppTheme.lightTheme.copyWith( // Using dark mode for study
        scaffoldBackgroundColor: AppColors.studyBackground,
        textTheme: Theme.of(context).textTheme.apply(
          bodyColor: AppColors.studyText,
          displayColor: AppColors.studyText,
        ),
      ),
      child: Scaffold(
        backgroundColor: AppColors.studyBackground,
        appBar: const AppHeader(title: 'Study', showBack: true),
        body: Observer(
          builder: (_) {
            if (store.isSessionComplete) {
              return _SessionCompleteView(store: store);
            }

            if (store.currentCard == null) {
              return const Center(child: Text("Loading cards..."));
            }

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Progress Bar
                  LinearProgressIndicator(
                    value: store.progress,
                    backgroundColor: AppColors.studySurface,
                    color: AppColors.studyAccent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${store.currentIndex + 1}/${store.studyCards.length}',
                          style: const TextStyle(color: Colors.white)),
                      const Text('20 XP', style: TextStyle(color: Colors.white)), // Mock XP
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Flashcard
                  Expanded(
                    child: GestureDetector(
                      onTap: store.flipCard,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 600),
                        transitionBuilder: (Widget child, Animation<double> animation) {
                          final rotate = Tween(begin: math.pi, end: 0.0).animate(animation);
                          return AnimatedBuilder(
                            animation: rotate,
                            child: child,
                            builder: (context, child) {
                              final isUnder = (ValueKey(store.isFlipped) != child?.key);
                              final value = isUnder ? math.min(rotate.value, math.pi / 2) : rotate.value;

                              return Transform(
                                transform: Matrix4.rotationY(value),
                                alignment: Alignment.center,
                                child: child,
                              );
                            },
                          );
                        },
                        child: _FlashCard(
                          key: ValueKey(store.isFlipped),
                          text: store.isFlipped ? store.currentCard!.back : store.currentCard!.front,
                          label: store.isFlipped ? 'Answer' : 'Question',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Controls
                  if (!store.isFlipped)
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: 'Show Answer',
                            backgroundColor: AppColors.studyButton,
                            onPressed: store.flipCard,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: AppButton(
                            label: 'Hint',
                            backgroundColor: AppColors.studyAccent,
                            textColor: AppColors.studyBackground,
                            onPressed: () {
                              // Show hint logic
                            },
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: 'Incorrect',
                            backgroundColor: AppColors.error,
                            onPressed: () => store.nextCard(correct: false),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: AppButton(
                            label: 'Correct',
                            backgroundColor: AppColors.success,
                            onPressed: () => store.nextCard(correct: true),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FlashCard extends StatelessWidget {
  final String text;
  final String label;

  const _FlashCard({super.key, required this.text, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.studySurface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              color: AppColors.studySecondaryText,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionCompleteView extends StatelessWidget {
  final StudyStore store;

  const _SessionCompleteView({required this.store});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle_outline, size: 80, color: AppColors.studyAccent),
          const SizedBox(height: 24),
          const Text(
            'Session Complete!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            'You got ${store.correctCount} / ${store.studyCards.length} correct.',
            style: TextStyle(fontSize: 18, color: AppColors.studySecondaryText),
          ),
          const SizedBox(height: 32),
          AppButton(
            label: 'Back to Library',
            backgroundColor: AppColors.studyAccent,
            textColor: AppColors.studyBackground,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
