import 'package:audioplayers/audioplayers.dart';
import 'package:burda/helpers/drawer_navigation.dart';
import 'package:burda/services/fassoul_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  int maxduration = 100;
  int currentpos = 0;
  String currentpostlabel = "00:00";
  String audioasset = "audio/burda01.mp3";

  bool isplaying = false;
  bool audioplayed = false;
  late Uint8List audiobytes;
  bool visibiliTyPlayer=false;

  AudioPlayer player = AudioPlayer();

  final FassoulService _fassoulService = FassoulService();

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

  void audio() {
    Future.delayed(Duration.zero, () async {
      playList = await _fassoulService.playlist();
      print('hello');
      print(playList[3]);

      // print(player.play(AssetSource(audioasset)));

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

        setState(() {
          //refresh the UI
        });
      });
    });
  }

  @override
  void initState() {
    audio();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        drawer: const DrawerNavigation(),
        appBar: AppBar(
            title: const Text("Play Audio File of Burda poem"),
            backgroundColor: Colors.redAccent),
        body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView.builder(
                shrinkWrap: true,
                itemCount: playList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                        top: 8.0, right: 12.0, left: 12.0),
                    child: Card(
                      elevation: 8.0,
                      child: ListTile(
                        leading: IconButton(
                          icon: const Icon(Icons.audiotrack),
                          onPressed: () {},
                        ),
                        title: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(playList[index]),
                            IconButton(
                              icon: const Icon(
                                Icons.play_circle_outline,
                                color: Colors.red,
                              ),
                              onPressed: () async {
                                visibiliTyPlayer=true;
                                audioasset = playList[index];

                                await player
                                    .play(AssetSource(audioasset));

                                setState(() {
                                  isplaying = true;
                                  audioplayed = true;
                                });
                              },
                            )
                          ],
                        ),
                        // subtitle: Text(_categoryList[index].description),
                      ),
                    ),
                  );
                })),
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
                        icon: Icon(isplaying ? Icons.pause : Icons.play_arrow),
                        label: Text(isplaying ? "Pause" : "Play")),
                    ElevatedButton.icon(
                        onPressed: () async {
                          await player.stop();
                          //stop success
                          setState(() {
                            isplaying = false;
                            audioplayed = false;
                            currentpos = 0;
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
                            visibiliTyPlayer=false;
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
      ),
    );
  }
}
