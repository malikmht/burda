import '../repositories/repository.dart';

class BaidService {


  Repository? _repository;

  BaidService(){
    _repository=Repository();
  }
 /* // ccreating data
  saveTodo(Todo todo) async {
    //print(category.categoryMap());
    return await _repository?.insertData("todos", todo.todoMap());
  }*/

  readBaids()  async {
    return await _repository?.readData("todos");
  }

  readBaidsBy(fassoul) async {
    return await _repository?.readDataByColumnName('baid', 'fassoul', fassoul);
  }

}