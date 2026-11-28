import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // We use this package's ImagePicker

import 'dart:io';

// 1. Renamed your widget to avoid collision
class UserImagePicker extends StatefulWidget {
  const UserImagePicker({super.key, required this.PickedImageFile});
  final void Function(File pickedImage) PickedImageFile;

  @override
  State<UserImagePicker> createState() => _UserImagePickerState();
}

class _UserImagePickerState extends State<UserImagePicker> {
  File? _pickedImageFile;

  void _pickedImage() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 50,
      maxWidth: 150,
    );

    if (pickedImage == null) {
      return;
    }

    setState(() {
      _pickedImageFile = File(pickedImage.path);
    });

    widget.PickedImageFile(_pickedImageFile!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: Colors.grey,
          backgroundImage: _pickedImageFile != null
              ? FileImage(_pickedImageFile!)
              : null,
          child: _pickedImageFile == null
              ? const Icon(Icons.person, size: 40, color: Colors.white)
              : null,
        ),
        TextButton.icon(
          onPressed: _pickedImage,
          icon: Icon(Icons.image, color: Theme.of(context).colorScheme.primary),
          label: Text(
            'Add Image!',
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
        ),
      ],
    );
  }
}
