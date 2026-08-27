import 'package:day_1/game/day1_game.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

import '../controllers/controller.dart';
import '../systems/physics_body.dart';
import '../weapons/weapon.dart';
import '../weapons/pistol.dart';
import 'platform.dart';

enum PlayerState { idle, run, jump, fall }

class Player extends SpriteAnimationGroupComponent<PlayerState>
    with CollisionCallbacks, HasGameReference<Day1Game> {
  final PhysicsBody physics = PhysicsBody();
  final Controller controller = Controller();
  Weapon weapon = Pistol();
  Vector2 spawnPoint = Vector2.zero();
  

  bool facingRight = true;
  int lives = 3;
  bool isInvincible = false;
  double invincibleTimer = 0;

  void shoot() {
    weapon.shoot(this);
  }

 void die() {
  print("Before: $lives");

  if (isInvincible) {
    print("Ignored because invincible");
    return;
  }

  lives--;

  print("After: $lives");

  if (lives <= 0) {
    print("GAME OVER");
    lives = 3;
  }

  position = spawnPoint.clone();

  physics.velocityX = 0;
  physics.velocityY = 0;
  physics.isGrounded = false;

  isInvincible = true;
  invincibleTimer = 1.0;
}

  Player()
    : super(
        size: Vector2(128, 128),
        position: Vector2(150, 250),
        anchor: Anchor.center,
      );

  void jump() {
    if (physics.isGrounded) {
      physics.velocityY = physics.jumpForce;
      physics.isGrounded = false;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    weapon.update(dt);
    if (isInvincible) {
      invincibleTimer -= dt;

      if (invincibleTimer <= 0) {
        isInvincible = false;
      }
    }
    opacity = isInvincible ? 0.5 : 1.0;
    if (physics.moveRight) {
      if (!facingRight) {
        flipHorizontallyAroundCenter();
        facingRight = true;
      }

      if (current != PlayerState.run) {
        current = PlayerState.run;
      }
    } else if (physics.moveLeft) {
      if (facingRight) {
        flipHorizontallyAroundCenter();
        facingRight = false;
      }

      if (current != PlayerState.run) {
        current = PlayerState.run;
      }
    } else {
      if (current != PlayerState.idle) {
        current = PlayerState.idle;
      }
    }
  }

@override
Future<void> onLoad() async {
  await super.onLoad();

  // IDLE FRAMES
  final idle1 = await game.images.load(
    'player/idle/idle_1.png',
  );

  final idle2 = await game.images.load(
    'player/idle/idle_2.png',
  );

  final idle3 = await game.images.load(
    'player/idle/idle_3.png',
  );

  final idle4 = await game.images.load(
    'player/idle/idle_4.png',
  );

  // RUN
  final runImage = await game.images.load(
    'player/Run (32x32).png',
  );

  animations = {
    PlayerState.idle: SpriteAnimation.spriteList(
      [
        Sprite(idle1),
        Sprite(idle2),
        Sprite(idle3),
        Sprite(idle2),
        Sprite(idle1),
      ],
      stepTime: 0.35,
      loop: true,
    ),

    PlayerState.run: SpriteAnimation.fromFrameData(
      runImage,
      SpriteAnimationData.sequenced(
        amount: 12,
        stepTime: 0.07,
        textureSize: Vector2(32, 32),
        loop: true,
      ),
    ),
  };

  current = PlayerState.idle;

  add(RectangleHitbox());

  game.physicsSystem.register(
    component: this,
    body: physics,
  );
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
