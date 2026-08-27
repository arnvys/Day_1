import 'package:flame/components.dart';

import '../components/platform.dart';

class Level1 extends Component {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(
      Platform(
        position: Vector2(0, 500),
        size: Vector2(2500, 50),
      ),
    );

    add(
      Platform(
        position: Vector2(350, 400),
        size: Vector2(200, 25),
      ),
    );

    add(
      Platform(
        position: Vector2(750, 320),
        size: Vector2(180, 25),
      ),
    );

    add(
      Platform(
        position: Vector2(1200, 430),
        size: Vector2(220, 25),
      ),
    );
  }
}