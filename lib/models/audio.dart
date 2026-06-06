class Audio{

  late int? id_audio;
  late int? id_baid;
  late double deb ;
  late double fin;
  late int auteur;
  late int? index;



  todoMap(){
    var mapping =<String,dynamic>{};
    mapping['id_audio']=id_audio;
    mapping['id_baid']=id_baid;
    mapping['deb']=deb;
    mapping['fin']=fin;
    mapping['auteur']=auteur;

    return mapping;
  }

}