import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';
import 'package:web/web.dart' as web;
import 'web_image_picker_types.dart';

Future<PickedImageData?> pickImageBytesImpl() async {
  final completer = Completer<PickedImageData?>();
  final input = web.HTMLInputElement()
    ..type = 'file'
    ..accept = 'image/*'
    ..style.display = 'none';

  web.document.body?.append(input);

  void cleanup() {
    input.remove();
  }

  late StreamSubscription<web.Event> changeSub;
  late StreamSubscription<web.Event> focusSub;

  changeSub = web.EventStreamProviders.changeEvent.forTarget(input).listen((_) async {
    await changeSub.cancel();
    await focusSub.cancel();
    try {
      final files = input.files;
      if (files == null || files.length == 0) {
        cleanup();
        if (!completer.isCompleted) completer.complete(null);
        return;
      }
      final file = files.item(0);
      if (file == null) {
        cleanup();
        if (!completer.isCompleted) completer.complete(null);
        return;
      }
      final buffer = (await file.arrayBuffer().toDart).toDart;
      cleanup();
      if (!completer.isCompleted) {
        completer.complete(PickedImageData(
          name: file.name,
          bytes: Uint8List.view(buffer),
        ));
      }
    } catch (e) {
      cleanup();
      if (!completer.isCompleted) completer.completeError(e);
    }
  });

  focusSub = web.EventStreamProviders.focusEvent.forTarget(web.window).listen((_) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!completer.isCompleted && (input.files == null || input.files!.length == 0)) {
      cleanup();
      await changeSub.cancel();
      await focusSub.cancel();
      completer.complete(null);
    }
  });

  input.click();
  return completer.future;
}
