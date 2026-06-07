import 'dart:typed_data';

import 'package:arabic_font/arabic_font.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:burda/helpers/drawer_navigation.dart';
import 'package:burda/models/audio.dart';
import 'package:burda/services/audio_service.dart';
import 'package:burda/services/fassoul_service.dart';
import 'package:flutter/material.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../models/baid.dart';
import '../services/baid_service.dart';

class BaidsByFassoul extends StatefulWidget {
  final String fassoul;

  const BaidsByFassoul({super.key, required this.fassoul});

  @override
  State<BaidsByFassoul> createState() => _BaidsByFassoulState();
}

class _BaidsByFassoulState extends State<BaidsByFassoul> {
  List<Baid> _baidList = [];
  List<Audio> _audioList = [];
  final _baidService = BaidService();
  final _fassoulService = FassoulService();
  var color = Colors.white;

  String _fassoulName = "";

  final _audioService = AudioService();

  getBaidsByFassoul() async {
    _baidList = [];
    _fassoul = int.parse(widget.fassoul);
    var fassil = await _fassoulService.readFassoulById(_fassoul);

    setState(() {
      _fassoulName = fassil[0]['fassil'];
    });
    var baids = await _baidService.readBaidsBy(int.parse(widget.fassoul));

    baids.forEach((baid) {
      setState(() {
        var baidModel = Baid();
        baidModel.id = baid['id'];
        baidModel.text = baid['text'];
        baidModel.text_fr = baid['text_fr'];
        baidModel.couplet = baid['couplet'];
        baidModel.fassoul = baid['fassoul'];

        _baidList.add(baidModel);
      });
    });
  }

  ItemScrollController itemScrollController = ItemScrollController();

  /* ****** AUDIO ****/
  int maxduration = 100;
  int currentpos = 0;
  String currentpostlabel = "00:00";
  String audioasset = "audio/burda01.mp3";

  bool isplaying = false;
  bool audioplayed = false;
  late Uint8List audiobytes;

  AudioPlayer player = AudioPlayer();

  bool visibiliTyPlayer = false;

  int ind = 0;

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
  int _fassoul = 1;

  getAudiosByFassoul() async {
    _fassoul = int.parse(widget.fassoul);
    _audioList = [];

    var audios = await _audioService.readAudiosByFassoul(_fassoul);

    int i = 0;
    audios.forEach((audio) {
      setState(() {
        var audioModel = Audio();
        audioModel.id_audio = audio['id_audio'];
        audioModel.id_baid = audio['id_baid'];
        audioModel.deb = audio['deb'];
        audioModel.fin = audio['fin'];
        audioModel.index = i;
        i++;
        _audioList.add(audioModel);
      });
    });
  }

  void audio() async {
    await getBaidsByFassoul();
    await getAudiosByFassoul();
    playList = await _fassoulService.playlist();
    Future.delayed(Duration.zero, () async {
      /* ByteData bytes = await rootBundle.load(audioasset); //load audio from assets
      audiobytes = bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);*/
      //convert ByteData to Uint8List

      player.onDurationChanged.listen((Duration d) {
        //get the duration of audio
        maxduration = d.inMilliseconds;
        setState(() {});
      });

      player.onPositionChanged.listen((Duration p) {
        currentpos =
            p.inMilliseconds; //get the current position of playing audio

        //generating the duration label
        int shours = Duration(milliseconds: currentpos).inHours;
        int sminutes = Duration(milliseconds: currentpos).inMinutes;
        int sseconds = Duration(milliseconds: currentpos).inSeconds;

        int rhours = shours;
        int rminutes = sminutes - (shours * 60);
        int rseconds = sseconds - (sminutes * 60 + shours * 60 * 60);

        currentpostlabel = "$rhours:$rminutes:$rseconds";
        //ind = 0;
        if (_audioList[ind].fin * 1000 > currentpos) {
          //get the current index of baid reading in audio
          ind = _audioList[ind].index!;
        } else {
          if (ind < _audioList.length - 1) {
            ind++;
          }
        }

        itemScrollController.scrollTo(
            //scroll to baid which is reading on audio
            index: ind,
            duration: const Duration(milliseconds: 1),
            curve: Curves.decelerate,
            alignment: 0.5);

        setState(() {
          //refresh the UI
        });
      });

      player.onPlayerComplete.listen((_) {
        // on finish
        isplaying = false;
        ind = 0;
        itemScrollController.scrollTo(
          //scroll to baid which is reading on audio
          index: ind,
          duration: const Duration(milliseconds: 1),
        );

        setState(() {
          print(isplaying);
        });
      });
    });
  }

  /* ** FIN AUDIO *** */

  @override
  void initState() {
    super.initState();
    //  getBaidsByFassoul();
    audio();
  }

  @override
  void dispose() async {
    // TODO: implement dispose
    await player.dispose();
    print("Back To old Screen");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          drawer: const DrawerNavigation(),
          appBar: AppBar(
            title: Row(
              children: [
                Expanded(
                  child: Text(_fassoulName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2),
                ),
                IconButton(
                  onPressed: () async {
                    audioasset = playList[int.parse(widget.fassoul) - 1];
                    await player.play(AssetSource(audioasset));

                    visibiliTyPlayer = true;

                    setState(() {
                      isplaying = true;
                      audioplayed = true;
                    });
                  },
                  icon: const Icon(Icons.play_circle_filled),
                  color: Colors.green,
                )
              ],
            ),
            backgroundColor: const Color.fromARGB(255, 226, 223, 225),
          ),
          body: GestureDetector(
            onHorizontalDragEnd: (details) async {
              //swipe gesture
              int g;
              int d;
              if (_fassoul < 12) {
                d = _fassoul + 1;
              } else {
                d = 12;
              }
              if (_fassoul > 1) {
                g = _fassoul - 1;
              } else {
                g = 1;
              }

              if (details.primaryVelocity! > 0) {
                _fassoul = d;
                getAudiosByFassoul();
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) =>
                        BaidsByFassoul(fassoul: (d).toString())));
              }
              if (details.primaryVelocity! < 0) {
                _fassoul = g;
                getAudiosByFassoul();
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) =>
                        BaidsByFassoul(fassoul: (g).toString())));
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: ScrollablePositionedList.builder(
                  itemScrollController: itemScrollController,
                  itemCount: _baidList.length,
                  itemBuilder: (context, index) {
                    if (_baidList[index].couplet! % 2 == 0) {
                      color = Colors.white70;
                    } else {
                      color = const Color.fromARGB(255, 193, 229, 236);
                    }
                    if (_audioList.isNotEmpty && audioplayed) {
                      if ((_audioList[index].index!) == ind) {
                        color = Colors.green;
                      }
                    }

                    return Card(
                      elevation: 8.0,
                      color: color,
                      child: InkWell(
                        onTap: () async {
                          int seekval =
                              1000 * (_audioList[index].deb).round();
                          ind = _audioList[index].index!;
                          await player
                              .seek(Duration(milliseconds: seekval));
                          //eek successful
                          currentpos = seekval;
                        },
                        child: ListTile(
                          /*leading: IconButton(
                            icon: const Icon(Icons.mosque),
                            color: Colors.blue,
                            onPressed: () async {},
                          ),*/
                          title: FittedBox(
                            fit: BoxFit.contain,
                            alignment: Alignment.center,

                            child: SelectableText(

                                _baidList[index].text,

                                textAlign: TextAlign.justify,



                                onTap: () async {
                              int seekval = 1000 *
                                  (_audioList[index].deb).round();
                              ind = _audioList[index].index!;
                              await player.seek(
                                  Duration(milliseconds: seekval));
                              //eek successful
                              currentpos = seekval;
                            },
                                style: const ArabicTextStyle(
                                  fontSize: 24,
                                  arabicFont: ArabicFont.mirza,
                                   //backgroundColor: Colors.black12,
                                  height: 1.2,
                                  letterSpacing: 0,



                                )),
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ),
          bottomNavigationBar: Visibility(
            visible: visibiliTyPlayer,
            child: Container(
              color: Colors.white70,
              height: 120,
              child: Column(
                children: [
                  Text(
                    currentpostlabel,
                    style: const TextStyle(fontSize: 15),
                  ),
                  Slider(
                    value: double.parse(currentpos.toString()),
                    min: 0,
                    max: double.parse(maxduration.toString()),
                    divisions: maxduration,
                    label: currentpostlabel,
                    onChanged: (double value) async {
                      int seekval = value.round();

                      int i = -1;
                      do {
                        i++;
                      } while (_audioList[i].fin * 1000 < seekval);

                      ind = i;
                      await player.seek(Duration(milliseconds: seekval));
                      //seek successful
                      currentpos = seekval;
                    },
                  ),
                  Wrap(
                    spacing: 1,
                    children: [
                      ElevatedButton.icon(
                          onPressed: () async {
                            if (!isplaying && !audioplayed) {
                              //playing audio
                              audioasset =
                                  playList[int.parse(widget.fassoul) - 1];
                              await player.play(AssetSource(audioasset));

                              setState(() {
                                isplaying = true;
                                audioplayed = true;
                              });
                            } else if (audioplayed && !isplaying) {
                              //resume audio
                              await player.resume();
                              //resume success
                              setState(() {
                                isplaying = true;
                                audioplayed = true;
                              });
                            } else {
                              // pause audio
                              player.pause();
                              //pause success
                              setState(() {
                                isplaying = false;
                              });
                            }
                          },
                          icon:
                              Icon(isplaying ? Icons.pause : Icons.play_arrow),
                          label: Text(isplaying ? "Pause" : "Play")),
                      ElevatedButton.icon(
                          onPressed: () async {
                            await player.stop();
                            //stop success
                            setState(() {
                              isplaying = false;
                              audioplayed = false;
                              currentpos = 0;
                              ind = 0;
                            });
                          },
                          icon: const Icon(Icons.stop),
                          label: const Text("Stop")),
                      ElevatedButton.icon(
                          onPressed: () async {
                            await player.stop();
                            //stop success
                            setState(() {
                              isplaying = false;
                              audioplayed = false;
                              currentpos = 0;
                              visibiliTyPlayer = false;
                              ind = 0;
                            });
                          },
                          icon: const Icon(
                            Icons.power_settings_new,
                            color: Colors.red,
                          ),
                          label: const Text("fermer")),
                    ],
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
