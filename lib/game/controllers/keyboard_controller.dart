import 'package:flutter/services.dart';

import 'controller.dart';

class KeyboardController {
  final Controller controller;

  KeyboardController(this.controller);

  void update(Set<LogicalKeyboardKey> keys) {
    controller.moveLeft =
        keys.contains(LogicalKeyboardKey.keyA);

    controller.moveRight =
        keys.contains(LogicalKeyboardKey.keyD);

    controller.jump =
        keys.contains(LogicalKeyboardKey.space);
  }
}