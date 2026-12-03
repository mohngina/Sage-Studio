import 'package:image_picker/image_picker.dart';
import 'web_image_picker_types.dart';

Future<PickedImageData?> pickImageBytesImpl() async {
  final file = await ImagePicker().pickImage(
    source: ImageSource.gallery,
    maxWidth: 1600,
    maxHeight: 1600,
    imageQuality: 85,
  );
  if (file == null) return null;
  final bytes = await file.readAsBytes();
  return PickedImageData(name: file.name, bytes: bytes);
}
