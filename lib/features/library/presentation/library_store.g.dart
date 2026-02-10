// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LibraryStore on _LibraryStore, Store {
  late final _$decksAtom = Atom(name: '_LibraryStore.decks', context: context);

  @override
  ObservableList<Deck> get decks {
    _$decksAtom.reportRead();
    return super.decks;
  }

  @override
  set decks(ObservableList<Deck> value) {
    _$decksAtom.reportWrite(value, super.decks, () {
      super.decks = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_LibraryStore.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_LibraryStore.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$loadDecksAsyncAction = AsyncAction(
    '_LibraryStore.loadDecks',
    context: context,
  );

  @override
  Future<void> loadDecks() {
    return _$loadDecksAsyncAction.run(() => super.loadDecks());
  }

  late final _$addDeckAsyncAction = AsyncAction(
    '_LibraryStore.addDeck',
    context: context,
  );

  @override
  Future<void> addDeck(Deck deck) {
    return _$addDeckAsyncAction.run(() => super.addDeck(deck));
  }

  @override
  String toString() {
    return '''
decks: ${decks},
isLoading: ${isLoading},
errorMessage: ${errorMessage}
    ''';
  }
}
