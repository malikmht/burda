import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class DbHelper {
  Future initDb() async {
    String path="assets";


    if (kIsWeb) {
      // Change default factory on the web
      databaseFactory = databaseFactoryFfiWeb;
      path = 'my_web_web.db';
    }

   if(Platform.isWindows) {
     // Initialize FFI

      sqfliteFfiInit();
    databaseFactoryOrNull = databaseFactoryFfi;
   }


   if(!kIsWeb) {
     final dbPath = await getDatabasesPath();
      path = join(dbPath, "burda.db");
   }
    final exist = await databaseExists(path);

    if (exist) {
      // database already exists!
      //open database
      print("database already exist!");
    } else {
      // does not exist then create a new one

      print("create a copy from assets");

      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (_) {}
      ByteData data = await rootBundle.load(join("./assets/burda.db"));
      List<int> bytes =    data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
      await File(path).writeAsBytes(bytes, flush: true);
      print("db copied");

    }
    return  openDatabase(path);



  }
}
