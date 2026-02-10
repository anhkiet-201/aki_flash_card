import 'package:injectable/injectable.dart';
import 'package:stitch/features/library/domain/deck_entity.dart';

abstract class LibraryRepository {
  Future<List<Deck>> getDecks();
  Future<void> addDeck(Deck deck);
}

@LazySingleton(as: LibraryRepository)
class LibraryRepositoryImpl implements LibraryRepository {
  // Mock data for now
  final List<Deck> _decks = [
    Deck(
      id: '1',
      title: 'English Vocabulary',
      description: 'Common English words',
      cardCount: 100,
      mastery: 0.75,
      imageUrl: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?q=80&w=2730&auto=format&fit=crop',
      category: 'Language',
    ),
    Deck(
      id: '2',
      title: 'History 101',
      description: 'World History Basics',
      cardCount: 50,
      mastery: 0.50,
      imageUrl: 'https://images.unsplash.com/photo-1461360370896-922624d12aa1?q=80&w=2674&auto=format&fit=crop',
      category: 'History',
    ),
    Deck(
      id: '3',
      title: 'Math Formulas',
      description: 'Essential Math Formulas',
      cardCount: 75,
      mastery: 0.90,
      imageUrl: 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?q=80&w=2670&auto=format&fit=crop',
      category: 'Math',
    ),
  ];

  @override
  Future<List<Deck>> getDecks() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return _decks;
  }

  @override
  Future<void> addDeck(Deck deck) async {
    _decks.add(deck);
  }
}
