import 'package:flame/components.dart';

mixin HasHealth on Component {
  double health = 100;
  late final double initialHealth;
  void setHealth(double value)
  {
    health = value;
    initialHealth = value;
  }
}