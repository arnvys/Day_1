import 'package:day_1/game/day1_game.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import 'enemy.dart';

class Bullet extends CircleComponent
    with CollisionCallbacks, HasGameReference<Day1Game> {
  final double speed = 500;
  final int direction;

  Bullet({
    required Vector2 position,
    required this.direction,
  }) : super(
          radius: 3,
          position: position,
          paint: Paint()..color = const Color.fromARGB(255, 255, 128, 0),
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.x += speed * direction * dt;

    if (position.x < -50 ||
        position.x > game.size.x + 50) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Enemy) {
      other.die();
      removeFromParent();
    }
  }
}