import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'youtube_service.dart';

class PlayerService {

  static YoutubePlayerController? controller;

  static List queue = [];
  static int index = -1;

  static final Map<String,String> cache = {};

  static Future<String?> _getVideoId(String title,String artist) async {

    final query="$artist $title";

    if(cache.containsKey(query)){
      return cache[query];
    }

    final videoId=await YoutubeService.search(query);

    if(videoId!=null){
      cache[query]=videoId;
    }

    return videoId;
  }

  static Future playTrack(List tracks,int i) async {

    queue=tracks;
    index=i;

    final track=queue[index];

    final videoId=await _getVideoId(track.title,track.artist);

    if(videoId==null) return;

    if(controller==null){

      controller=YoutubePlayerController(
        initialVideoId:videoId,
        flags:const YoutubePlayerFlags(
          autoPlay:true,
          mute:false,
          hideControls:true,
        ),
      );

    }else{

      controller!.load(videoId);

    }

    _preloadNext();

  }

  static Future next() async {

    if(index+1>=queue.length) return;

    index++;

    final track=queue[index];

    final videoId=await _getVideoId(track.title,track.artist);

    if(videoId!=null){
      controller!.load(videoId);
    }

    _preloadNext();

  }

  static Future previous() async {

    if(index-1<0) return;

    index--;

    final track=queue[index];

    final videoId=await _getVideoId(track.title,track.artist);

    if(videoId!=null){
      controller!.load(videoId);
    }

  }

  static void pause(){
    controller?.pause();
  }

  static void resume(){
    controller?.play();
  }

  static Future _preloadNext() async {

    if(index+1>=queue.length) return;

    final next=queue[index+1];

    final query="${next.artist} ${next.title}";

    if(!cache.containsKey(query)){
      final id=await YoutubeService.search(query);
      if(id!=null){
        cache[query]=id;
      }
    }

  }

}