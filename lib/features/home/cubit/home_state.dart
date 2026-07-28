part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeCounterChanged extends HomeState {
  final int count;
  HomeCounterChanged(this.count);
}
