import '../components/player.dart';

abstract class Weapon {
  double fireRate;

  double cooldown = 0;

  Weapon(this.fireRate);

  void update(double dt) {
    if (cooldown > 0) {
      cooldown -= dt;
    }
  }

  bool canShoot() {
    return cooldown <= 0;
  }

  void resetCooldown() {
    cooldown = fireRate;
  }

  void shoot(Player player);
}