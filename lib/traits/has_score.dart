import 'package:flame/components.dart';

mixin HasScore on Component{
  int score = 1000;
  int giveScore({double ratio = 1.0}) {
    return (score * ratio).ceil();
  }
}