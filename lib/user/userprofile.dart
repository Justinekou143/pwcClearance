import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({Key? key}) : super(key: key);

  @override
  _UserProfileState createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  File? _image;
  final picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _removeImage() {
    setState(() {
      _image = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Half (50% of screen)
        Expanded(
          flex: 1,
          child: GestureDetector(
            onTap: _pickImage,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Image background
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: _image != null
                          ? FileImage(_image!)
                          : const AssetImage('assets/placeholder.png')
                              as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Dark overlay for readability
                Container(
                  color: Colors.black.withOpacity(0.4),
                ),
                // Info box at bottom without overflow
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    color: Colors.black54,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'Name',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'ID: 22-2726',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'BS-IT',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
                // Camera icon if no image
                if (_image == null)
                  const Center(
                    child: Icon(Icons.camera_alt, size: 40, color: Colors.white),
                  ),
                // Remove button if image exists (moved further down)
                if (_image != null)
                  Positioned(
                    top: 10,  // Increased the top value to move it further down
                    right: 16,
                    child: GestureDetector(
                      onTap: _removeImage,
                      child: const CircleAvatar(
                        backgroundColor: Colors.black54,
                        child: Icon(Icons.delete, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),

        // Bottom Half (50% of screen)
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.white,
            child: const Center(
              child: Text(
                'Other Content Goes Here',
                style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 226, 6, 6)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
