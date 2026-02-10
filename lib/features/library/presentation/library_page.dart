import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:stitch/core/theme/app_colors.dart';
import 'package:stitch/core/utils/controller_mixin.dart';
import 'package:stitch/core/widgets/app_card.dart';
import 'package:stitch/core/widgets/app_header.dart';
import 'package:stitch/features/library/domain/deck_entity.dart';
import 'package:stitch/features/library/presentation/library_store.dart';
import 'package:go_router/go_router.dart';

class LibraryPage extends StatelessWidget with Controller<LibraryStore> {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Trigger load data on build
    store.loadDecks();

    return Scaffold(
      appBar: const AppHeader(title: 'Library'),
      body: Column(
        children: [
          _buildSearchBar(context),
          Expanded(
            child: Observer(
              builder: (_) {
                if (store.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (store.errorMessage != null) {
                  return Center(child: Text(store.errorMessage!));
                }

                if (store.decks.isEmpty) {
                  return const Center(child: Text('No decks found'));
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: store.decks.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (_, index) {
                    final deck = store.decks[index];
                    return _DeckItem(deck: deck);
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.go('/create');
        },
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.primaryText,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.inputBackground,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 16, right: 8),
              child: Icon(Icons.search, color: AppColors.secondaryText),
            ),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search decks',
                  hintStyle: TextStyle(color: AppColors.inputPlaceholder),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeckItem extends StatelessWidget {
  final Deck deck;

  const _DeckItem({required this.deck});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      elevation: 2,
      onTap: () {
        context.push('/study/${deck.id}');
      },
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${deck.cardCount} cards',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.secondaryText,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    deck.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mastery: ${(deck.mastery * 100).toInt()}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.secondaryText,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: deck.imageUrl != null
                      ? DecorationImage(
                          image: NetworkImage(deck.imageUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                  color: deck.imageUrl == null ? AppColors.inputBackground : null,
                ),
                child: deck.imageUrl == null
                    ? const Center(child: Icon(Icons.image, color: AppColors.secondaryText))
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
