abstract class NavbarStates {}

class NavbarInitialState extends NavbarStates {
  final int index;
  NavbarInitialState(this.index);
}

class NavbarChangeState extends NavbarStates {
  final int index;
  NavbarChangeState(this.index);
}
