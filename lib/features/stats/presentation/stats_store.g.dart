// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$StatsStore on _StatsStore, Store {
  late final _$streakAtom = Atom(name: '_StatsStore.streak', context: context);

  @override
  int get streak {
    _$streakAtom.reportRead();
    return super.streak;
  }

  @override
  set streak(int value) {
    _$streakAtom.reportWrite(value, super.streak, () {
      super.streak = value;
    });
  }

  late final _$levelAtom = Atom(name: '_StatsStore.level', context: context);

  @override
  int get level {
    _$levelAtom.reportRead();
    return super.level;
  }

  @override
  set level(int value) {
    _$levelAtom.reportWrite(value, super.level, () {
      super.level = value;
    });
  }

  late final _$currentXpAtom = Atom(
    name: '_StatsStore.currentXp',
    context: context,
  );

  @override
  int get currentXp {
    _$currentXpAtom.reportRead();
    return super.currentXp;
  }

  @override
  set currentXp(int value) {
    _$currentXpAtom.reportWrite(value, super.currentXp, () {
      super.currentXp = value;
    });
  }

  late final _$totalXpAtom = Atom(
    name: '_StatsStore.totalXp',
    context: context,
  );

  @override
  int get totalXp {
    _$totalXpAtom.reportRead();
    return super.totalXp;
  }

  @override
  set totalXp(int value) {
    _$totalXpAtom.reportWrite(value, super.totalXp, () {
      super.totalXp = value;
    });
  }

  late final _$cardsMasteredAtom = Atom(
    name: '_StatsStore.cardsMastered',
    context: context,
  );

  @override
  int get cardsMastered {
    _$cardsMasteredAtom.reportRead();
    return super.cardsMastered;
  }

  @override
  set cardsMastered(int value) {
    _$cardsMasteredAtom.reportWrite(value, super.cardsMastered, () {
      super.cardsMastered = value;
    });
  }

  late final _$cardsLearningAtom = Atom(
    name: '_StatsStore.cardsLearning',
    context: context,
  );

  @override
  int get cardsLearning {
    _$cardsLearningAtom.reportRead();
    return super.cardsLearning;
  }

  @override
  set cardsLearning(int value) {
    _$cardsLearningAtom.reportWrite(value, super.cardsLearning, () {
      super.cardsLearning = value;
    });
  }

  late final _$studyActivityAtom = Atom(
    name: '_StatsStore.studyActivity',
    context: context,
  );

  @override
  int get studyActivity {
    _$studyActivityAtom.reportRead();
    return super.studyActivity;
  }

  @override
  set studyActivity(int value) {
    _$studyActivityAtom.reportWrite(value, super.studyActivity, () {
      super.studyActivity = value;
    });
  }

  late final _$bestStudyTimeAtom = Atom(
    name: '_StatsStore.bestStudyTime',
    context: context,
  );

  @override
  String get bestStudyTime {
    _$bestStudyTimeAtom.reportRead();
    return super.bestStudyTime;
  }

  @override
  set bestStudyTime(String value) {
    _$bestStudyTimeAtom.reportWrite(value, super.bestStudyTime, () {
      super.bestStudyTime = value;
    });
  }

  late final _$loadStatsAsyncAction = AsyncAction(
    '_StatsStore.loadStats',
    context: context,
  );

  @override
  Future<void> loadStats() {
    return _$loadStatsAsyncAction.run(() => super.loadStats());
  }

  @override
  String toString() {
    return '''
streak: ${streak},
level: ${level},
currentXp: ${currentXp},
totalXp: ${totalXp},
cardsMastered: ${cardsMastered},
cardsLearning: ${cardsLearning},
studyActivity: ${studyActivity},
bestStudyTime: ${bestStudyTime}
    ''';
  }
}
