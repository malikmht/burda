import 'package:arabic_font/arabic_font.dart';
import 'package:burda/helpers/drawer_navigation.dart';
import 'package:burda/models/Fassoul.dart';
import 'package:burda/repositories/dbhelper.dart';
import 'package:burda/services/fassoul_service.dart';
import 'package:flutter/material.dart';

import 'baids_by_fassoul.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _dhelper = DbHelper();

  final _fassoulService = FassoulService();

  List<Fassoul> _fassilList = [];

  getAllFasoul() async {
    _fassilList = [];

    var fassouls = await _fassoulService.readFassouls();

    fassouls.forEach((fassoul) {
      setState(() {
        var fassoulMadel = Fassoul();
        fassoulMadel.id = fassoul['id'];
        fassoulMadel.fassil = fassoul['fassil'];
        _fassilList.add(fassoulMadel);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _dhelper.initDb();
    getAllFasoul();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        drawer: const DrawerNavigation(),
        appBar: AppBar(
          title: const Text('Burda'),
          backgroundColor: const Color.fromARGB(255, 130, 110, 127),
        ),
        body: ListView.builder(
            itemCount: _fassilList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding:
                    const EdgeInsets.only(top: 8.0, right: 12.0, left: 12.0),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => BaidsByFassoul(
                                fassoul: (_fassilList[index].id).toString())));
                      },
                      child: Card(
                        elevation: 8.0,
                        child: ListTile(
                          leading: IconButton(
                            icon: const Icon(Icons.mosque_outlined),
                            onPressed: () {},
                          ),
                          title: Text(
                            _fassilList[index].fassil,
                            maxLines: 2,
                            overflow: TextOverflow.clip,
                            style: const ArabicTextStyle(
                                arabicFont: ArabicFont.mirza, fontSize: 28),
                          ),
                        ),
                        // subtitle: Text(_categoryList[index].description),
                      ),
                    ),
                    Visibility(
                      visible: index==9,
                        child: const Divider(
                      color: Colors.green,
                      height: 20,
                      thickness: 5,
                    ))
                  ],
                ),
              );
            }),
      ),
    );
  }
}
