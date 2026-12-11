import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio_practice/bloc/post_event.dart';
import 'package:dio_practice/bloc/post_state.dart';
import 'package:dio_practice/services/post_service.dart';

class PostBloc extends Bloc<PostEvent,PostState>{
  final PostService postService;
  PostBloc(this.postService) : super(PostInitial()){
    on<FetchPosts>((event,emit)async{
      emit(PostLoading());
      try{
        final posts = await postService.fetchPosts();
        emit(PostLoaded(posts));

      }catch(e){
        emit(PostError(e.toString()));
      }
    });
  }
}