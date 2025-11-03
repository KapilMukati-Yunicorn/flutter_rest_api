import 'package:api_implementation/logic/users/user_bloc.dart';
import 'package:api_implementation/logic/users/user_event.dart';
import 'package:api_implementation/logic/users/user_state.dart';
import 'package:api_implementation/screen/edit_user_data.dart';
import 'package:api_implementation/screen/user_post_screen.dart';
import 'package:api_implementation/utils/user_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserBloc()..add(FetchUserData()),
      child: Scaffold(
        appBar: AppBar(
          title: Text("See all Users"),
          centerTitle: true,
          backgroundColor: Colors.cyan.shade100,
        ),
        body: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            switch (state.usersStatus) {
              case UsersStatus.loading:
                return Center(child: CircularProgressIndicator());

              case UsersStatus.failure:
                return Center(child: Text(state.message));

              case UsersStatus.updated:
                return Center(child: CircularProgressIndicator());

              case UsersStatus.success:
                return ListView.builder(
                  itemCount: state.userLists!.length,
                  itemBuilder: (context, index) {
                    final data = state.userLists![index];
                    return GestureDetector(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (_)=> EditUserData(id: data.id)));
                      },
                      child: ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.green),
                        title: Text("Username: ${data.name}"),
                        subtitle: Text("email: ${data.email}"),
                      ),
                    );
                  },
                );
            }
          },
        ),
        // floatingActionButton: FloatingActionButton(
        //   onPressed: () {
        //     Navigator.of(
        //       context,
        //     ).push(MaterialPageRoute(builder: (_) => EditUserData()));
        //   },
        //   child: Icon(Icons.arrow_forward),
        // ),
      ),
    );
  }
}
