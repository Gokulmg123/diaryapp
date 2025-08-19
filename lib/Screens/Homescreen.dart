import 'dart:io';

import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  File? savedImage;
  final ImagePicker _picker = ImagePicker();

  final titleController = TextEditingController();
  final textController = TextEditingController();

  // Pick image from gallery
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        savedImage = File(pickedFile.path);
      });
    }
  }

  // Save data to Firestore
  Future<void> _saveData() async {
    String title = titleController.text.trim();
    String data = textController.text.trim();
    String? imageUrl;

    if (title.isEmpty || data.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
      return;
    }

    // // Upload image to Firebase Storage
    // if (savedImage != null) {
    //   final imageRef = FirebaseStorage.instance
    //       .ref()
    //       .child('notes-images')
    //       .child('${DateTime.now().millisecondsSinceEpoch}.jpg');
    //   await imageRef.putFile(savedImage!);
    //   imageUrl = await imageRef.getDownloadURL();
    // }

    // Save all data to Firestore
    await FirebaseFirestore.instance.collection('notes').add({
      'title': title,
      'data': data,
      'image': imageUrl ?? '',
      'time': FieldValue.serverTimestamp(),
    });

    // Clear inputs and show success
    titleController.clear();
    textController.clear();
    setState(() {
      savedImage = null;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Data added successfully")));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.purple.shade50,
        body: Padding(
          padding: const EdgeInsets.all(50.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // 🔹 Title input
                Container(
                  width: 300,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: DottedDecoration(
                    strokeWidth: 1.5,
                    dash: [6, 3],
                    borderRadius: BorderRadius.circular(30),
                    shape: Shape.box,
                  ),
                  child: TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter Title',
                    ),
                  ),
                ),
                SizedBox(height: 10),

                // 🔹 Text input
                Container(
                  width: 300,
                  height: 500,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: DottedDecoration(
                    strokeWidth: 1.5,
                    dash: [6, 3],
                    borderRadius: BorderRadius.circular(30),
                    shape: Shape.box,
                  ),
                  child: TextField(
                    maxLines: null,
                    controller: textController,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter text',
                    ),
                  ),
                ),
                SizedBox(height: 10),

                //  Show image preview if selected
                if (savedImage != null)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        savedImage = null;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 10),
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: FileImage(savedImage!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                // Add Button and Image Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.purple.shade100,
                      ),
                      onPressed: _saveData,
                      child: Text('Add'),
                    ),
                    IconButton(onPressed: _pickImage, icon: Icon(Icons.image)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
