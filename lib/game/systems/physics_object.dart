import 'package:flame/components.dart';
import 'physics_body.dart';

class PhysicsObject {
  final PositionComponent component;
  final PhysicsBody body;

  PhysicsObject({
    required this.component,
    required this.body,
  });
}