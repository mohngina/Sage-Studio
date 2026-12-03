import 'dart:typed_data';

class PickedImageData {
  final String name;
  final Uint8List bytes;
  const PickedImageData({required this.name, required this.bytes});
}
