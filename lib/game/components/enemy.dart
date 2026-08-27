import 'package:day_1/game/day1_game.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../systems/physics_body.dart';
import 'platform.dart';

class Enemy extends SpriteAnimationComponent
    with CollisionCallbacks, HasGameReference<Day1Game> {
  final PhysicsBody physics = PhysicsBody();

  bool moveRight = true;
  double walkDistance = 200;
  double walked = 0;

  Enemy({required Vector2 position})
    : super(
        position: position,
        size: Vector2(72, 72),
      );
  void die() {
    removeFromParent();
  }

 @override
Future<void> onLoad() async {
  await super.onLoad();

  final image = await game.images.load(
    'enemy/Run (32x32).png',
  );

  animation = SpriteAnimation.fromFrameData(
    image,
    SpriteAnimationData.sequenced(
      amount: 12,
      stepTime: 0.08,
      textureSize: Vector2(32, 32),
    ),
  );

  add(RectangleHitbox());

  physics.speed = 80;

  game.physicsSystem.register(
    component: this,
    body: physics,
  );
}
 
 @override
 void update(double dt) {
  super.update(dt);

  walked += physics.speed * dt;

  if (walked >= walkDistance) {
    moveRight = !moveRight;
    walked = 0;
  }

  physics.moveRight = moveRight;
  physics.moveLeft = !moveRight;

  if (moveRight) {
    if (scale.x < 0) {
      flipHorizontallyAroundCenter();
    }
  } else {
    if (scale.x > 0) {
      flipHorizontallyAroundCenter();
    }
  }
}

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Platform && physics.velocityY > 0) {
      physics.velocityY = 0;
      physics.isGrounded = true;
    }
  }

  @override
  void onCollisionEnd(PositionComponent other) {
    super.onCollisionEnd(other);

    if (other is Platform) {
      physics.isGrounded = false;
    }
  }
}
