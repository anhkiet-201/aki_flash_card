import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:stitch/features/library/data/library_repository.dart';
import 'package:stitch/features/library/domain/deck_entity.dart';

part 'library_store.g.dart';

@lazySingleton
class LibraryStore = _LibraryStore with _$LibraryStore;

abstract class _LibraryStore with Store {
  final LibraryRepository _repository;

  _LibraryStore(this._repository);

  @observable
  ObservableList<Deck> decks = ObservableList<Deck>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> loadDecks() async {
    isLoading = true;
    errorMessage = null;
    try {
      final result = await _repository.getDecks();
      decks.clear();
      decks.addAll(result);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> addDeck(Deck deck) async {
    // Optimistic update
    decks.add(deck);
    try {
      await _repository.addDeck(deck);
    } catch (e) {
      decks.remove(deck);
      errorMessage = "Failed to add deck";
    }
  }
}
