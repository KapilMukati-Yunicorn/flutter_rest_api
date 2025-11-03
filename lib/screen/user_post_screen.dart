import 'package:api_implementation/logic/user_req/post_req_bloc.dart';
import 'package:api_implementation/logic/user_req/post_req_event.dart';
import 'package:api_implementation/logic/user_req/post_req_state.dart';
import 'package:api_implementation/screen/users_screen.dart';
import 'package:api_implementation/utils/post_req_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserPostScreen extends StatefulWidget {
  const UserPostScreen({super.key});

  @override
  State<UserPostScreen> createState() => _UserPostScreenState();
}

class _UserPostScreenState extends State<UserPostScreen> {
  final TextEditingController _postTittleController = TextEditingController();
  final TextEditingController _userIdController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Create New Post"),
          centerTitle: true,
          backgroundColor: Colors.cyan.shade100,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 5),
          child: BlocListener<PostBloc, PostReqState>(
            listener: (context, state) {
              if (state.postReqStatus == PostReqStatus.loaded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Column(
                      spacing: 5,
                      children: [
                        Text("Post Uploaded Successfully"),
                        Text("id: ${state.post!.id}"),
                        Text("Title: ${state.post!.title}"),
                        Text("userId: ${state.post!.userId}"),
                      ],
                    ),
                  ),
                );
              } else if (state.postReqStatus == PostReqStatus.failure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            child: BlocBuilder<PostBloc, PostReqState>(
              builder: (context, state) {
                return Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyCustomTextFormWidget(
                      postTittleController: _postTittleController,
                      textTitle: "Write Post here....",
                    ),
                    MyCustomTextFormWidget(
                      postTittleController: _userIdController,
                      textTitle: "Enter user_Id",
                      inputType: TextInputType.number,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.cyan.shade100,
                            ),
                            onPressed: () {
                              context.read<PostBloc>().add(
                                SubmitPost(
                                  title: _postTittleController.text,
                                  userId: int.parse(_userIdController.text),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Post",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (_)=> UsersScreen() ));
        }, child: Icon(Icons.add),),
      ),
    );
  }
}

class MyCustomTextFormWidget extends StatelessWidget {
  const MyCustomTextFormWidget({
    super.key,
    required TextEditingController postTittleController,
    this.textTitle,
    this.inputType = TextInputType.text,
  }) : _postTittleController = postTittleController;

  final TextEditingController _postTittleController;
  final String? textTitle;
  final TextInputType inputType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: inputType,
      controller: _postTittleController,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        hintText: textTitle,
      ),
    );
  }
}
