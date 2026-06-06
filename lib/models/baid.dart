class Baid{

  late int? id;
  late String text ;
  late String text_fr;
  late int? couplet;
  late int fassoul;


  todoMap(){
    var mapping =<String,dynamic>{};
    mapping['id']=id;
    mapping['title']=text;
    mapping['description']=text_fr;
    mapping['todoDate']=couplet;
    mapping['category']=fassoul;

    return mapping;
  }

}