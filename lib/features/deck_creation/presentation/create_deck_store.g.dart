// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_deck_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CreateDeckStore on _CreateDeckStore, Store {
  late final _$deckNameAtom = Atom(
    name: '_CreateDeckStore.deckName',
    context: context,
  );

  @override
  String get deckName {
    _$deckNameAtom.reportRead();
    return super.deckName;
  }

  @override
  set deckName(String value) {
    _$deckNameAtom.reportWrite(value, super.deckName, () {
      super.deckName = value;
    });
  }

  late final _$descriptionAtom = Atom(
    name: '_CreateDeckStore.description',
    context: context,
  );

  @override
  String get description {
    _$descriptionAtom.reportRead();
    return super.description;
  }

  @override
  set description(String value) {
    _$descriptionAtom.reportWrite(value, super.description, () {
      super.description = value;
    });
  }

  late final _$categoryAtom = Atom(
    name: '_CreateDeckStore.category',
    context: context,
  );

  @override
  String get category {
    _$categoryAtom.reportRead();
    return super.category;
  }

  @override
  set category(String value) {
    _$categoryAtom.reportWrite(value, super.category, () {
      super.category = value;
    });
  }

  late final _$cardsAtom = Atom(
    name: '_CreateDeckStore.cards',
    context: context,
  );

  @override
  ObservableList<CardEntity> get cards {
    _$cardsAtom.reportRead();
    return super.cards;
  }

  @override
  set cards(ObservableList<CardEntity> value) {
    _$cardsAtom.reportWrite(value, super.cards, () {
      super.cards = value;
    });
  }

  late final _$currentFrontAtom = Atom(
    name: '_CreateDeckStore.currentFront',
    context: context,
  );

  @override
  String get currentFront {
    _$currentFrontAtom.reportRead();
    return super.currentFront;
  }

  @override
  set currentFront(String value) {
    _$currentFrontAtom.reportWrite(value, super.currentFront, () {
      super.currentFront = value;
    });
  }

  late final _$currentBackAtom = Atom(
    name: '_CreateDeckStore.currentBack',
    context: context,
  );

  @override
  String get currentBack {
    _$currentBackAtom.reportRead();
    return super.currentBack;
  }

  @override
  set currentBack(String value) {
    _$currentBackAtom.reportWrite(value, super.currentBack, () {
      super.currentBack = value;
    });
  }

  late final _$isSavingAtom = Atom(
    name: '_CreateDeckStore.isSaving',
    context: context,
  );

  @override
  bool get isSaving {
    _$isSavingAtom.reportRead();
    return super.isSaving;
  }

  @override
  set isSaving(bool value) {
    _$isSavingAtom.reportWrite(value, super.isSaving, () {
      super.isSaving = value;
    });
  }

  late final _$saveDeckAsyncAction = AsyncAction(
    '_CreateDeckStore.saveDeck',
    context: context,
  );

  @override
  Future<void> saveDeck() {
    return _$saveDeckAsyncAction.run(() => super.saveDeck());
  }

  late final _$_CreateDeckStoreActionController = ActionController(
    name: '_CreateDeckStore',
    context: context,
  );

  @override
  void setDeckName(String value) {
    final _$actionInfo = _$_CreateDeckStoreActionController.startAction(
      name: '_CreateDeckStore.setDeckName',
    );
    try {
      return super.setDeckName(value);
    } finally {
      _$_CreateDeckStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDescription(String value) {
    final _$actionInfo = _$_CreateDeckStoreActionController.startAction(
      name: '_CreateDeckStore.setDescription',
    );
    try {
      return super.setDescription(value);
    } finally {
      _$_CreateDeckStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCategory(String value) {
    final _$actionInfo = _$_CreateDeckStoreActionController.startAction(
      name: '_CreateDeckStore.setCategory',
    );
    try {
      return super.setCategory(value);
    } finally {
      _$_CreateDeckStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFront(String value) {
    final _$actionInfo = _$_CreateDeckStoreActionController.startAction(
      name: '_CreateDeckStore.setFront',
    );
    try {
      return super.setFront(value);
    } finally {
      _$_CreateDeckStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBack(String value) {
    final _$actionInfo = _$_CreateDeckStoreActionController.startAction(
      name: '_CreateDeckStore.setBack',
    );
    try {
      return super.setBack(value);
    } finally {
      _$_CreateDeckStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addCurrentCard() {
    final _$actionInfo = _$_CreateDeckStoreActionController.startAction(
      name: '_CreateDeckStore.addCurrentCard',
    );
    try {
      return super.addCurrentCard();
    } finally {
      _$_CreateDeckStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
deckName: ${deckName},
description: ${description},
category: ${category},
cards: ${cards},
currentFront: ${currentFront},
currentBack: ${currentBack},
isSaving: ${isSaving}
    ''';
  }
}
