import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:stitch/features/deck_creation/domain/card_entity.dart';
import 'package:stitch/features/library/domain/deck_entity.dart';
import 'package:stitch/features/library/presentation/library_store.dart';
import 'package:uuid/uuid.dart';

part 'create_deck_store.g.dart';

@lazySingleton
class CreateDeckStore = _CreateDeckStore with _$CreateDeckStore;

abstract class _CreateDeckStore with Store {
  final LibraryStore _libraryStore;

  _CreateDeckStore(this._libraryStore);

  @observable
  String deckName = '';

  @observable
  String description = '';

  @observable
  String category = '';

  @observable
  ObservableList<CardEntity> cards = ObservableList<CardEntity>();

  // Current Card Editing
  @observable
  String currentFront = '';

  @observable
  String currentBack = '';

  @observable
  bool isSaving = false;

  @action
  void setDeckName(String value) => deckName = value;

  @action
  void setDescription(String value) => description = value;

  @action
  void setCategory(String value) => category = value;

  @action
  void setFront(String value) => currentFront = value;

  @action
  void setBack(String value) => currentBack = value;

  @action
  void addCurrentCard() {
    if (currentFront.isNotEmpty && currentBack.isNotEmpty) {
      cards.add(CardEntity(
        id: const Uuid().v4(),
        front: currentFront,
        back: currentBack,
      ));
      currentFront = '';
      currentBack = '';
    }
  }

  @action
  Future<void> saveDeck() async {
    if (deckName.isEmpty || cards.isEmpty) return;

    isSaving = true;
    try {
      final newDeck = Deck(
        id: const Uuid().v4(),
        title: deckName,
        description: description,
        cardCount: cards.length,
        category: category.isEmpty ? 'General' : category,
      );

      await _libraryStore.addDeck(newDeck);

      // Reset
      deckName = '';
      description = '';
      category = '';
      cards.clear();
      currentFront = '';
      currentBack = '';

    } finally {
      isSaving = false;
    }
  }
}
