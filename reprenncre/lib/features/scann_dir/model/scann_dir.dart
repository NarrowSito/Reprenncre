
import 'package:dir_picker/dir_picker.dart';

Future<void> pickAndReadFolder() async {
  final location = await DirPicker.pick();

  if (location != null) {
    // Optional: Persist permission across app restarts
    await DirPicker.persist(location);

    // List files inside the picked directory safely on all platforms
    final entries = await DirPicker.listEntries(location);
    for (final entry in entries) {
      print(entry.name);
    }
  }
}

