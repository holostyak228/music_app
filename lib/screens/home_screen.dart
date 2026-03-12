import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../services/api_service.dart';
import '../services/player_service.dart';
import '../widgets/mini_player.dart';
import '../models/track.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState()=>_HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{

  final TextEditingController searchController=TextEditingController();

  List<Track> tracks=[];
  Track? currentTrack;

  void search() async{

    final result=await ApiService.search(searchController.text);

    setState(()=>tracks=result);

  }

  void play(Track track,int index){

    PlayerService.playTrack(tracks,index);

    setState(()=>currentTrack=track);

  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar:AppBar(title:const Text("Wave Music")),

      body:Column(

        children:[

          if(PlayerService.controller!=null)
            SizedBox(
              height:1,
              child:YoutubePlayer(
                controller:PlayerService.controller!,
              ),
            ),

          Padding(
            padding:const EdgeInsets.all(10),
            child:TextField(
              controller:searchController,
              decoration:InputDecoration(
                hintText:"Search music",
                suffixIcon:IconButton(
                  icon:const Icon(Icons.search),
                  onPressed:search,
                ),
              ),
            ),
          ),

          Expanded(

            child:ListView.builder(

              itemCount:tracks.length,

              itemBuilder:(context,index){

                final track=tracks[index];

                return ListTile(

                  leading:Image.network(track.cover,width:50),

                  title:Text(track.title),

                  subtitle:Text(track.artist),

                  onTap:(){
                    play(track,index);
                  },

                );

              },

            ),

          ),

          if(currentTrack!=null)
            MiniPlayer(track:currentTrack!)

        ],

      ),

    );

  }

}