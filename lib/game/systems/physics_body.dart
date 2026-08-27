class PhysicsBody {
  double velocityX = 0;
  double velocityY = 0;

  double gravity = 900;
  double jumpForce = -450;
  double speed = 120;

  bool isGrounded = false;

  bool moveLeft = false;
  bool moveRight = false;
}