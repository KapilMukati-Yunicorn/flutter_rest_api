import 'dart:io';
import 'package:api_implementation/repository/upload_image.dart';
import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../logic/pick_image/pick_image_state.dart';
import '../../logic/pick_image/pick_image_event.dart';

class PickImageBloc extends Bloc<PickImageEvent, PickImageState> {
  UploadImageRepo uploadImageRepo = UploadImageRepo();
  final ImagePicker _picker = ImagePicker();
  PickImageBloc() : super(PickImageState()) {
    on<PickImageFromCamera>(_pickImageFromCamera);
    on<PickImageFromGallery>(_pickImageFromGallery);
    on<UploadPickedImage>(_uploadPickedImage);
  }

  Future<void> _pickImageFromCamera(
    PickImageFromCamera event,
    Emitter<PickImageState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final pickedImage = await _picker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        emit(
          state.copyWith(
            imageFile: File(pickedImage.path),
            isLoading: false,
            message: "Success",
          ),
        );
        uploadImageRepo.uploadImage(File(pickedImage.path));
      } else {
        emit(state.copyWith(isLoading: false, message: "Image Not Selected"));
      }
    } catch (error) {
      emit(state.copyWith(isLoading: false, message: error.toString()));
    }
  }

  void _pickImageFromGallery(
    PickImageFromGallery event,
    Emitter<PickImageState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final pickedImage = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedImage != null) {
        emit(state.copyWith(
          imageFile: File(pickedImage.path),
          isLoading: false,
          // message: "Success",
        ));
      }else{
        emit(state.copyWith(isLoading: false, message: "Image not Selected"));
      }
    } catch (error) {
      emit(state.copyWith(isLoading: false, message: error.toString()));
    }
  }

  void _uploadPickedImage(UploadPickedImage event, Emitter<PickImageState> emit) async{
    try{
      emit(state.copyWith(isLoading: true, message: "Uploading...."));
      final response = await uploadImageRepo.uploadImage(event.imageFile);
      if(response == "success"){
        emit(state.copyWith(
          isLoading: false,
          message: response,
        ));
      }else{
        emit(state.copyWith(isLoading: false, message: response));
      }
    }catch(error){
      emit(state.copyWith(message: error.toString()));
    }
  }
}
