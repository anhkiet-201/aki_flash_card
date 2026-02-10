import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'stats_store.g.dart';

@lazySingleton
class StatsStore = _StatsStore with _$StatsStore;

abstract class _StatsStore with Store {
  @observable
  int streak = 7;

  @observable
  int level = 3;

  @observable
  int currentXp = 600;

  @observable
  int totalXp = 1000;

  @observable
  int cardsMastered = 120;

  @observable
  int cardsLearning = 30;

  @observable
  int studyActivity = 120;

  @observable
  String bestStudyTime = '7 PM - 9 PM';

  @action
  Future<void> loadStats() async {
    // Mock loading stats
    await Future.delayed(const Duration(milliseconds: 500));
    // Data is already initialized with mocks
  }
}
