import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:stitch/features/deck_creation/domain/card_entity.dart';
import 'package:stitch/features/library/domain/deck_entity.dart';

part 'study_store.g.dart';

@lazySingleton
class StudyStore = _StudyStore with _$StudyStore;

abstract class _StudyStore with Store {
  @observable
  Deck? currentDeck;

  @observable
  ObservableList<CardEntity> studyCards = ObservableList<CardEntity>();

  @observable
  int currentIndex = 0;

  @observable
  bool isFlipped = false;

  @observable
  bool isSessionComplete = false;

  @observable
  int correctCount = 0;

  @action
  void startSession(Deck? deck) {
    currentDeck = deck;
    // Mock data for study session based on deck ID
    // In a real app, fetch cards from repository
    studyCards.clear();
    studyCards.addAll([
      CardEntity(id: '1', front: 'What is the capital of France?', back: 'Paris'),
      CardEntity(id: '2', front: 'What is 2 + 2?', back: '4'),
      CardEntity(id: '3', front: 'Who wrote Hamlet?', back: 'Shakespeare'),
    ]);
    currentIndex = 0;
    isFlipped = false;
    isSessionComplete = false;
    correctCount = 0;
  }

  @action
  void flipCard() {
    isFlipped = !isFlipped;
  }

  @action
  void nextCard({bool correct = false}) {
    if (correct) {
      correctCount++;
    }

    if (currentIndex < studyCards.length - 1) {
      currentIndex++;
      isFlipped = false;
    } else {
      isSessionComplete = true;
    }
  }

  @computed
  CardEntity? get currentCard =>
      studyCards.isNotEmpty && currentIndex < studyCards.length
          ? studyCards[currentIndex]
          : null;

  @computed
  double get progress =>
      studyCards.isEmpty ? 0 : (currentIndex) / studyCards.length;
}
