import 'dart:io';

import 'package:api_implementation/logic/pick_image/pick_image_bloc.dart';
import 'package:api_implementation/logic/pick_image/pick_image_event.dart';
import 'package:api_implementation/logic/pick_image/pick_image_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImagePickerScreen extends StatefulWidget {

  const ImagePickerScreen({super.key});

  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  File? file;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PickImageBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Upload Image"),
          centerTitle: true,
          backgroundColor: Colors.deepOrangeAccent.shade100,
        ),
        body: BlocListener<PickImageBloc, PickImageState>(
          listener: (context, state) {
            if (state.isLoading == false && state.message != "") {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: BlocBuilder<PickImageBloc, PickImageState>(
            builder: (context, state) {
              file = state.imageFile;
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 20,
                children: [
                  GestureDetector(
                    onTap: (){
                      context.read<PickImageBloc>().add(
                        PickImageFromGallery(),
                      );
                    },
                    child: Container(
                      height: 200,
                      width: 300,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: state.imageFile != null ? Image.file(state.imageFile!, fit: BoxFit.cover): Container(
                        height: 200,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(child: Text("Pls Select Image First", style: TextStyle(fontSize: 22),)),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 20,
                    children: [
                      // ElevatedButton(
                      //   onPressed: () {
                      //     context.read<PickImageBloc>().add(
                      //       PickImageFromCamera(),
                      //     );
                      //   },
                      //   child: state.isLoading == true
                      //       ? CircularProgressIndicator()
                      //       : Text("Camera Image"),
                      // ),
                      ElevatedButton(
                        onPressed: (){
                          state.imageFile != null && state.imageFile ?.path != "" ?
                          context.read<PickImageBloc>().add(
                            UploadPickedImage(imageFile: state.imageFile!),
                          ): (){};
                        },
                        child: state.isLoading == true
                            ? CircularProgressIndicator()
                            : Text("Gallery Image"),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
