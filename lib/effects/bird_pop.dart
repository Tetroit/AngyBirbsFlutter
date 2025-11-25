import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';

class BirdPopEffect extends PositionComponent {
  BirdPopEffect({required super.position}) : super(anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    final rand = Random();

    final burstParticle = Particle.generate(
      count: 20,
      lifespan: 0.7,
      generator: (i) {
        final angle = rand.nextDouble() * 2 * pi;
        final speed = 80 + rand.nextDouble() * 120;
        final velocity = Vector2(cos(angle) * speed, sin(angle) * speed);

        final radius = 2.0 + rand.nextDouble() * 4.0;

        final circle = CircleParticle(
          radius: radius,
          paint: Paint()
            ..color = Colors.white70
            ..style = PaintingStyle.fill,
        );

        final moving = AcceleratedParticle(
          speed: velocity,
          child: circle,
          lifespan: 0.5 + rand.nextDouble() * 0.3,
        );

        return moving;
      },
    );
    final system = ParticleSystemComponent(
      particle: burstParticle,
      position: Vector2(0, 0)
    );
    add(system);
    add(RemoveEffect(delay: 0.8));
  }
}