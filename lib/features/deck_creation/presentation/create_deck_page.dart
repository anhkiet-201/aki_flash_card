import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:stitch/core/theme/app_colors.dart';
import 'package:stitch/core/utils/controller_mixin.dart';
import 'package:stitch/core/widgets/app_button.dart';
import 'package:stitch/core/widgets/app_card.dart';
import 'package:stitch/core/widgets/app_header.dart';
import 'package:stitch/core/widgets/app_input.dart';
import 'package:stitch/features/deck_creation/presentation/create_deck_store.dart';

class CreateDeckPage extends StatelessWidget with Controller<CreateDeckStore> {
  const CreateDeckPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(
        title: 'New Deck',
        showBack: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Deck Details
            AppInput(
              label: 'Deck Name',
              hint: 'e.g., History of Rome',
              onChanged: store.setDeckName,
            ),
            const SizedBox(height: 16),
            AppInput(
              label: 'Description',
              hint: "Briefly describe the deck's content",
              minLines: 3,
              maxLines: 5,
              onChanged: store.setDescription,
            ),
            const SizedBox(height: 16),
            AppInput(
              label: 'Category',
              hint: 'Select a category',
              onChanged: store.setCategory,
            ),
            const SizedBox(height: 24),

            // Add Cards Section
            Text(
              'Add Cards',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            AppInput(
              label: 'Front (Question)',
              hint: 'e.g., What year did the Roman Empire begin?',
              minLines: 3,
              maxLines: 5,
              onChanged: store.setFront,
              // Bind controller if we want to clear it programmatically easily without TextEditingController overhead in store
              // For simplicity with MobX, we can use a reaction or just recreate the widget tree part
            ),
            const SizedBox(height: 16),
            AppInput(
              label: 'Back (Answer)',
              hint: 'e.g., 27 BC',
              minLines: 3,
              maxLines: 5,
              onChanged: store.setBack,
            ),
            const SizedBox(height: 16),

            // Media Buttons
            Row(
              children: [
                _MediaButton(icon: Icons.camera_alt, label: 'Add Image'),
                const SizedBox(width: 16),
                _MediaButton(icon: Icons.mic, label: 'Add Voice'),
                const SizedBox(width: 16),
                _MediaButton(icon: Icons.tag, label: 'Add Tags'),
              ],
            ),
            const SizedBox(height: 16),

            AppButton(
              label: 'Add Card',
              variant: AppButtonVariant.secondary,
              onPressed: () {
                store.addCurrentCard();
                // Ideally clear text fields here.
                // In a real app we'd use TextEditingControllers managed by the widget state or store.
              },
            ),

            const SizedBox(height: 24),

            // Cards List Preview
            Observer(
              builder: (_) {
                if (store.cards.isEmpty) return const SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cards (${store.cards.length})',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: store.cards.length,
                      itemBuilder: (_, index) {
                        final card = store.cards[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: AppCard(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Q: ${card.front}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text('A: ${card.back}', style: TextStyle(color: AppColors.secondaryText)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Observer(
            builder: (_) => AppButton(
              label: store.isSaving ? 'Creating...' : 'Create Deck',
              onPressed: store.isSaving
                  ? null
                  : () async {
                      await store.saveDeck();
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    },
            ),
          ),
        ),
      ),
    );
  }
}

class _MediaButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MediaButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.inputBackground),
        ),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.inputBackground,
              radius: 16,
              child: Icon(icon, color: AppColors.primaryText, size: 18),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
