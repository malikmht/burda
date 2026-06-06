
import 'package:burda/repositories/repository.dart';

class FassoulService{
 Repository? _repository;

FassoulService(){
  _repository =Repository();
}

playlist() async {
  List<String> playList = [
    "audio/burda01.mp3",
    "audio/burda02.mp3",
    "audio/burda03.mp3",
    "audio/burda04.mp3",
    "audio/burda05.mp3",
    "audio/burda06.mp3",
    "audio/burda07.mp3",
    "audio/burda08.mp3",
    "audio/burda09.mp3",
    "audio/burda10.mp3",
  ];

  return playList;
}


  // ccreating data
/*
  saveCategory(Category category) async {
    //print(category.categoryMap());
    return await _repository?.insertData("categories", category.categoryMap());
  }
*/

   //read data

    readFassouls() async{
      //print(_repository?.readData("fassoul"));
      return await _repository?.readData("fassoul");

    }
//read data By Id
  readFassoulById(FasoulId) async{

  return await _repository?.readDataById("fassoul", FasoulId);
  }

  /*updateCategory(Category category) async {
   return await _repository?.udpdateData("categories",category.categoryMapUpdate());
  }

  deleteCategory(categoryId) async{
  return await _repository?.deleteData("categories",categoryId);
  }*/

  }

