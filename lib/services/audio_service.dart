import '../repositories/repository.dart';

class AudioService {


  Repository? _repository;

  AudioService(){
    _repository=Repository();
  }


  readAudio()  async {
    return await _repository?.readData("audio");
  }

  readAudiosByFassoul(fassoul) async {
    return await _repository?.readJoinDataByColumn(fassoul);
  }

}