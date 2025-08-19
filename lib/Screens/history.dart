import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:notesapp/Screens/editscreen.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  Future<List<Map<String, dynamic>>> fetchnote() async {
    final snapshot = await FirebaseFirestore.instance.collection('notes').get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id; // Add the document ID
      return data;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.purple.shade50,
      body: FutureBuilder(
        future: fetchnote(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData && snapshot.data!.isEmpty) {
  return Center(
    child: SizedBox(
      height: 250,
      width: double.infinity,
      child: Lottie.network(
        'https://lottie.host/fd228375-4660-4b18-8049-202d5246a437/aB7ZaYw22c.json',
        fit: BoxFit.contain,
      ),
    ),
  );
}
else if (snapshot.hasError) {
            return Center(child: Text('Error :${snapshot.error}'));
          }
          final notes = snapshot.data!;
          return Padding(
            
            padding: const EdgeInsets.all(12.0),
            child: ListView.separated(
              itemBuilder: (context, index) {
                final note = notes[index];
                return Dismissible(
                  key: Key(note['id']),
                  direction: DismissDirection.endToStart, // Swipe left to delete
                  background: Container(
                    color: Colors.purple.shade200,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    FirebaseFirestore.instance
                        .collection('notes')
                        .doc(note['id'])
                        .delete();
            
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Note deleted Succefully")),
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: Colors.purple.shade100,
                    elevation: 10,
                    child: ListTile(
                      onTap: () {
                        Navigator.pushNamed(context, '/diarypage',
                        arguments: note
                        );
                      },
                      title: Text(note['title'] ?? 'no title'),
                      subtitle: Text(note['data'] ?? 'no data',
                      maxLines: 1,),
                      leading: IconButton(onPressed: (){
 Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditNotePage(note: note),
      ),
    );
                        
                      }, icon: Icon(Icons.edit),)
            
                      // tileColor: Colors.purple.shade100,
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 5),
              itemCount: notes.length,
            
            ),
            
          );
        },
        
      ),
    );
  }
}
