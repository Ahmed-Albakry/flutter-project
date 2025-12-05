import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AuthService {
  Future<String> get _localPath async {
    final directory = await getApplicationSupportDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/sign_file.txt');
  }

  Future<void> save(String username, String password, String department) async {
    final file = await _localFile;
    // Format: username_NAME, password_PASS, department_DEP
    String content =
        "username_$username, password_$password, department_$department\n";
    await file.writeAsString(content, mode: FileMode.append);
  }

  Future<bool> checkValue(String username, String password) async {
    try {
      final file = await _localFile;
      if (!await file.exists()) {
        return false;
      }
      List<String> lines = await file.readAsLines();
      String targetUser = "username_$username";
      String targetPass = "password_$password";

      for (String line in lines) {
        if (line.contains(targetUser) && line.contains(targetPass)) {
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
