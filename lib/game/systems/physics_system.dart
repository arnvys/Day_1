import 'package:flame/components.dart';

import 'physics_body.dart';
import 'physics_object.dart';

class PhysicsSystem {
  final List<PhysicsObject> objects = [];

  void register({
    required PositionComponent component,
    required PhysicsBody body,
  }) {
    objects.add(
      PhysicsObject(
        component: component,
        body: body,
      ),
    );
  }

 void update(double dt) {
  for (final object in objects) {

    // Horizontal velocity
    if (object.body.moveRight) {
      object.body.velocityX = object.body.speed;
    } else if (object.body.moveLeft) {
      object.body.velocityX = -object.body.speed;
    } else {
      object.body.velocityX = 0;
    }
    object.component.position.x += object.body.velocityX * dt;

    if (!object.body.isGrounded) {
      object.body.velocityY += object.body.gravity * dt;
    }
    object.component.position.y += object.body.velocityY * dt;
  }
}
  }
