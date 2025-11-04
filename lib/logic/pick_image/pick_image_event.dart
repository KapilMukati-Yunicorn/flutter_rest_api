import 'dart:io';

import 'package:equatable/equatable.dart';

abstract class PickImageEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class PickImageFromCamera extends PickImageEvent{}
class PickImageFromGallery extends PickImageEvent{}

class UploadPickedImage extends PickImageEvent{
  final File imageFile;
  UploadPickedImage({required this.imageFile});
}