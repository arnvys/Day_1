import '../components/bullet.dart';
import '../components/player.dart';
import 'weapon.dart';

class Pistol extends Weapon {

  Pistol() : super(0.25);

  @override
  void shoot(Player player) {

    if (!canShoot()) return;

    resetCooldown();

    final bullet = Bullet(
      position: player.position.clone(),
      direction: player.facingRight ? 1 : -1,
    );

    player.game.world.add(bullet);
  }
}