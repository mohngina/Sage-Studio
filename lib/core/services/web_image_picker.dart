import 'web_image_picker_stub.dart' if (dart.library.js_interop) 'web_image_picker_web.dart';
import 'web_image_picker_types.dart';

export 'web_image_picker_types.dart';

Future<PickedImageData?> pickImageBytes() => pickImageBytesImpl();
