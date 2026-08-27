import 'dart:ui' show Color, Paint;

import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../day1_game.dart';

class EarthIntro extends Component
    with HasGameReference<Day1Game> {

  @override
  int get priority => 10000;
  late SpriteComponent scene;
  late TextComponent caption;

  double elapsed = 0.0;
  int captionIndex = -1;

  final List<String> captions = [
    'This is planet Earth.',
    'A world where billions of living beings call home.',
    'For generations, people lived ordinary lives...',
    'Studied. Worked. Laughed. Dreamed.',
    'Everything was normal.',
  ];

  final List<double> captionTimes = [
    1.5,
    4.5,
    8.0,
    11.0,
    14.5,
  ];

  @override
  Future<void> onLoad() async {
    await super.onLoad();

   final image = await game.images.load(
  'story/earth_moon_space_scene_final.png',
);

final imageAspect = image.width / image.height;
final screenAspect = game.size.x / game.size.y;

late Vector2 sceneSize;

if (imageAspect > screenAspect) {
  // Image is wider than the screen.
  // Fit height and crop the sides.
  final height = game.size.y;
  sceneSize = Vector2(
    height * imageAspect,
    height,
  );
} else {
  final width = game.size.x;
  sceneSize = Vector2(
    width,
    width / imageAspect,
  );
}

scene = SpriteComponent(
  sprite: Sprite(image),
  size: sceneSize,
  position: game.size / 2,
  anchor: Anchor.center,
);

add(scene);

    caption = TextComponent(
      text: '',
      position: Vector2(
        game.size.x * 0.58,
        game.size.y * 0.32,
      ),
      anchor: Anchor.topLeft,
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Color(0xFFFFFFFF),
          fontSize: 24,
          height: 1.4,
        ),
      ),
    );

    add(caption);
  }

  @override
  void update(double dt) {
    super.update(dt);

    elapsed += dt;

    for (int i = 0; i < captionTimes.length; i++) {
      if (elapsed >= captionTimes[i] &&
          captionIndex < i) {
        captionIndex = i;
        caption.text = captions[i];
      }
    }

  
    if (elapsed >= 18.0) {
      removeFromParent();
       game.startPlayableGame();
    }
  }
}