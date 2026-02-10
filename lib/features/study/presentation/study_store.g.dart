// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'study_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$StudyStore on _StudyStore, Store {
  Computed<CardEntity?>? _$currentCardComputed;

  @override
  CardEntity? get currentCard =>
      (_$currentCardComputed ??= Computed<CardEntity?>(
        () => super.currentCard,
        name: '_StudyStore.currentCard',
      )).value;
  Computed<double>? _$progressComputed;

  @override
  double get progress => (_$progressComputed ??= Computed<double>(
    () => super.progress,
    name: '_StudyStore.progress',
  )).value;

  late final _$currentDeckAtom = Atom(
    name: '_StudyStore.currentDeck',
    context: context,
  );

  @override
  Deck? get currentDeck {
    _$currentDeckAtom.reportRead();
    return super.currentDeck;
  }

  @override
  set currentDeck(Deck? value) {
    _$currentDeckAtom.reportWrite(value, super.currentDeck, () {
      super.currentDeck = value;
    });
  }

  late final _$studyCardsAtom = Atom(
    name: '_StudyStore.studyCards',
    context: context,
  );

  @override
  ObservableList<CardEntity> get studyCards {
    _$studyCardsAtom.reportRead();
    return super.studyCards;
  }

  @override
  set studyCards(ObservableList<CardEntity> value) {
    _$studyCardsAtom.reportWrite(value, super.studyCards, () {
      super.studyCards = value;
    });
  }

  late final _$currentIndexAtom = Atom(
    name: '_StudyStore.currentIndex',
    context: context,
  );

  @override
  int get currentIndex {
    _$currentIndexAtom.reportRead();
    return super.currentIndex;
  }

  @override
  set currentIndex(int value) {
    _$currentIndexAtom.reportWrite(value, super.currentIndex, () {
      super.currentIndex = value;
    });
  }

  late final _$isFlippedAtom = Atom(
    name: '_StudyStore.isFlipped',
    context: context,
  );

  @override
  bool get isFlipped {
    _$isFlippedAtom.reportRead();
    return super.isFlipped;
  }

  @override
  set isFlipped(bool value) {
    _$isFlippedAtom.reportWrite(value, super.isFlipped, () {
      super.isFlipped = value;
    });
  }

  late final _$isSessionCompleteAtom = Atom(
    name: '_StudyStore.isSessionComplete',
    context: context,
  );

  @override
  bool get isSessionComplete {
    _$isSessionCompleteAtom.reportRead();
    return super.isSessionComplete;
  }

  @override
  set isSessionComplete(bool value) {
    _$isSessionCompleteAtom.reportWrite(value, super.isSessionComplete, () {
      super.isSessionComplete = value;
    });
  }

  late final _$correctCountAtom = Atom(
    name: '_StudyStore.correctCount',
    context: context,
  );

  @override
  int get correctCount {
    _$correctCountAtom.reportRead();
    return super.correctCount;
  }

  @override
  set correctCount(int value) {
    _$correctCountAtom.reportWrite(value, super.correctCount, () {
      super.correctCount = value;
    });
  }

  late final _$_StudyStoreActionController = ActionController(
    name: '_StudyStore',
    context: context,
  );

  @override
  void startSession(Deck? deck) {
    final _$actionInfo = _$_StudyStoreActionController.startAction(
      name: '_StudyStore.startSession',
    );
    try {
      return super.startSession(deck);
    } finally {
      _$_StudyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flipCard() {
    final _$actionInfo = _$_StudyStoreActionController.startAction(
      name: '_StudyStore.flipCard',
    );
    try {
      return super.flipCard();
    } finally {
      _$_StudyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void nextCard({bool correct = false}) {
    final _$actionInfo = _$_StudyStoreActionController.startAction(
      name: '_StudyStore.nextCard',
    );
    try {
      return super.nextCard(correct: correct);
    } finally {
      _$_StudyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
currentDeck: ${currentDeck},
studyCards: ${studyCards},
currentIndex: ${currentIndex},
isFlipped: ${isFlipped},
isSessionComplete: ${isSessionComplete},
correctCount: ${correctCount},
currentCard: ${currentCard},
progress: ${progress}
    ''';
  }
}
