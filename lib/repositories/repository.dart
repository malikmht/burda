
import 'package:burda/repositories/dbhelper.dart';
import 'package:sqflite/sqflite.dart';


class Repository {
 DbHelper? _databaseConnection;

   Repository(){

  //Initialisation de la base de données
  _databaseConnection = DbHelper();
}
  static  Database? _database;

 Future<Database?> get database async{

   if (_database!=null) return _database;
    _database =await _databaseConnection?.initDb();
    return _database;
 }

 //insertion des données dans la table

insertData(table, data) async{
   var connection= await database;
   return await connection?.insert(table, data);

}

//read dat from table

readData(table) async{
  var connection= await database;
  print(connection);
  return await connection?.query(table);
}

  readDataById(table, itemId) async {
    var connection= await database;
    return await connection?.query(table,where: 'id=?', whereArgs: [itemId]);
  }

  udpdateData(table, data) async{
    var connection= await database;
    return await connection?.update(table,data,where: 'id=?', whereArgs: [data['id']]);
  }

  deleteData(table, itemId) async {
    var connection= await database;
    return await connection?.rawDelete("DELETE FROM $table where id=$itemId" );
  }

  readDataByColumnName(table,columnName, columnValue) async {
    var connection= await database;
    return await connection?.query(table,where: '$columnName=?', whereArgs: [columnValue]);
  }
  
  readJoinDataByColumn(itemId) async {
    var connection= await database;
    return await connection?.rawQuery("SELECT * from baid LEFT JOIN audio WHERE (baid.id=audio.id_baid) AND fassoul=$itemId");
  }

}