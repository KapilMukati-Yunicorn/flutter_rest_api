import 'dart:io';
import 'package:equatable/equatable.dart';

class PickImageState extends Equatable {
  final File? imageFile;
  final bool? isLoading;
  final String message;

  const PickImageState({
    this.imageFile,
    this.isLoading,
    this.message = '',
  });

  PickImageState copyWith({
    final File? imageFile,
    final bool? isLoading,
    final String? message,
}){
    return PickImageState(
      imageFile: imageFile ?? this.imageFile,
      isLoading: isLoading ?? this.isLoading,
      message:  message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [imageFile, isLoading, message];
}
