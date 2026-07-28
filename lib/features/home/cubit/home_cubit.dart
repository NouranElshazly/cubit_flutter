import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  // logic
  int count = 0;

  void increment() {
    count++;
    emit(HomeCounterChanged(count));
  }

  void decrement() {
    count--;
    emit(HomeCounterChanged(count));
  }
}
