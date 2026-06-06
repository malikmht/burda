class Fassoul {
  late int? id;
  late String fassil;

  categoryMap() {
    var mapping = <String, dynamic>{};
    mapping['id'] = id;
    mapping['nfassilame'] = fassil;

    return mapping;
  }
}
