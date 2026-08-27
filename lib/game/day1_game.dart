import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/camera.dart';
import 'package:flutter/services.dart'
    show KeyEvent, KeyDownEvent, KeyRepeatEvent, LogicalKeyboardKey;
import 'package:flutter/widgets.dart';
import 'components/player.dart';
import 'components/enemy.dart';
import 'levels/level1.dart';
import 'story/earth_intro.dart';
import 'systems/physics_system.dart';

class Day1Game extends FlameGame with KeyboardEvents, HasCollisionDetection {
  late Player player;

  late final World world;
  late final CameraComponent cameraComponent;
  late final PhysicsSystem physicsSystem;

  // Tells us whether the actual game has started.
  bool playableStarted = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // ==========================================
    // SYSTEM
    // ==========================================

    physicsSystem = PhysicsSystem();

    // Create the world, but DON'T add it yet.
    world = World();

    cameraComponent = CameraComponent(world: world);

  }

  // ==========================================
  // START PLAYABLE GAME
  // ==========================================

  void startPlayableGame() {
    if (playableStarted) {
      return;
    }

    playableStarted = true;
    add(world);
    add(cameraComponent);
    player = Player();

    player.spawnPoint = Vector2(150, 250);

    world.add(player);
    world.add(Level1());
    final enemy = Enemy(position: Vector2(300, 250));

    world.add(enemy);
    cameraComponent.follow(player);
  }
  @override
  void update(double dt) {
    super.update(dt);

    physicsSystem.update(dt);
  }

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    if (!playableStarted) {
      return KeyEventResult.handled;
    }

    player.physics.moveLeft = keysPressed.contains(LogicalKeyboardKey.keyA);

    player.physics.moveRight = keysPressed.contains(LogicalKeyboardKey.keyD);

    if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.space) {
      player.jump();
    }

    if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.keyJ) {
      player.shoot();
    }

    if (event is! KeyRepeatEvent &&
        event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.keyK) {
      player.die();
    }

    return KeyEventResult.handled;
  }
}
