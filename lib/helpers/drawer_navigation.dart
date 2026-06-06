//import 'dart:js';

import 'package:burda/screens/audio_screen.dart';
import 'package:burda/screens/baids_by_fassoul.dart';
import 'package:burda/screens/home_screen.dart';
import 'package:burda/services/fassoul_service.dart';
import 'package:flutter/material.dart';

class DrawerNavigation extends StatefulWidget {
  const DrawerNavigation({super.key});

  @override
  State<DrawerNavigation> createState() => _DrawerNavigationState();
}

class _DrawerNavigationState extends State<DrawerNavigation> {

   final List<Widget> _fassoulList=[] ;
 final _fassoulService= FassoulService();

 @override
 initState(){
   super.initState();
   getAllFassouls();
 }

 getAllFassouls() async {
    var categories = await _fassoulService.readFassouls();

    var i=1;
    categories.forEach((fassoul){

      setState(() {
        _fassoulList.add(InkWell(
          onTap: ()=>Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context)=>BaidsByFassoul(fassoul: (fassoul['id']).toString()))),
          child: ListTile(
            title: Text(fassoul['fassil']),
          ),
        ));
      });

    });
 }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundImage: null,
              ),
                accountName:Text('Al Bousayrri'),
                accountEmail: Text('Sharif aldin'),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: const Icon(Icons.home) ,
              title: const Text('Home'),
              onTap: ()=>Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const HomeScreen())),
            ),
            ListTile(
              leading: const Icon(Icons.view_list) ,
              title: const Text('Audio'),
              onTap: ()=>Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>const AudioScreen())),
            ),
            const Divider(),
            Column(
              children: _fassoulList,
            )
          ],
        ),
      ),
    );
  }
}
