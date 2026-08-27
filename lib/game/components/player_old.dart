import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'platform.dart';

class Player extends RectangleComponent with CollisionCallbacks {
  double speed = 250;
  double velocityY = 0;
  double gravity = 900;
  double jumpForce = -450;
  bool isOnGround = true;
  bool moveRight = false;
  bool moveLeft = false;
  Player()
    : super(
        size: Vector2(80, 80),
        position: Vector2(150, 250),
        paint: Paint()..color = Colors.blue,
      );
  void jump() {
    if (isOnGround) {
      velocityY = jumpForce;
      isOnGround = false;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (moveRight) {
      position.x += speed * dt;
    }

    if (moveLeft) {
      position.x -= speed * dt;
    }
    if (!isOnGround) {
      velocityY += gravity * dt;
      position.y += velocityY * dt;
    }
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(RectangleHitbox());
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Platform && velocityY > 0) {
      velocityY = 0;
      isOnGround = true;

      position.y = other.position.y - size.y;
    }
  }

  @override
  void onCollisionEnd(PositionComponent other) {
    super.onCollisionEnd(other);

    if (other is Platform) {
      isOnGround = false;
    }
  }
}
