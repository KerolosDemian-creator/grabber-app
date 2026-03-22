import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/navbar/navBar_states.dart';

class NavbarCubit extends Cubit<NavbarStates> {
  NavbarCubit() : super(NavbarInitialState(0));
  void changeIndex(int index) {
    emit(NavbarChangeState(index));
  }
}
