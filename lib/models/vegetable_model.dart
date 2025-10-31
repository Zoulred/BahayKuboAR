import 'dart:ui' show Offset, Color;

class Vegetable {
  final int id;
  final String name;
  final String imagePath;
  final String modelPath;
  final Color color;
  final String description;

  Vegetable({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.modelPath,
    required this.color,
    required this.description,
  });
}

class PlacedVegetable {
  final Vegetable vegetable;
  final Offset position;
  final int id;

  PlacedVegetable({
    required this.vegetable,
    required this.position,
    required this.id,
  });
}
