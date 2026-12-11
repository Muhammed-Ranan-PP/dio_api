import 'package:dio_practice/bloc/post_bloc.dart';
import 'package:dio_practice/bloc/post_event.dart';
import 'package:dio_practice/bloc/post_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  @override
  void initState(){
    super.initState();
    context.read<PostBloc>().add(FetchPosts());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dio practice"),
      ),
      body: BlocBuilder<PostBloc,PostState>(builder: (context,state){
         if(state is PostLoading){
          return Center(
            child: CircularProgressIndicator(),
          );
          
         }
         if(state is PostLoaded){
          return ListView.builder(
            itemCount: state.posts.length,
            itemBuilder: (context,index){
           final post = state.posts[index];
           return ListTile(
            title: Text(post.title),
            subtitle: Text(post.body),
           );
          }
          );
         }
         if(state is PostError){
          return Center(
            child: Text("No posts Avilabale"),
          );
         }
         return Center(
          child: Text('No posts Availabale'),
         );
      }),
    );
  }
}