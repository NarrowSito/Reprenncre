import 'package:dir_picker/dir_picker.dart';

Future<void> pickFolder() async {
  final PickedLocation? location = await DirPicker.pick();
  if (location == null) return;

  final entries = await DirPicker.listEntries(location, recursive: true);
  for (final entry in entries) {
    print('${entry.relativePath} (dir: ${entry.isDirectory})');
  }
}
