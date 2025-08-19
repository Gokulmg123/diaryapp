import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class Diarypage extends StatelessWidget {
  const Diarypage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args == null || args is! Map<String, dynamic>) {
      return const Scaffold(
        body: Center(child: Text('No data passed to this page')),
      );
    }
    final note = args;
    final Timestamp firestoreTimestamp = note['time'];
    final DateTime datetime = firestoreTimestamp.toDate();

    return Scaffold(
      backgroundColor: const Color(0xFFEDE7F6), // Light purple background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.brown.shade200, width: 2),
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFFFEFBF3), // Paper-like feel
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Diary Title
                  Text(
                    note['title'] ?? 'Untitled',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown.shade800,
                    ),
                  ),
                  const SizedBox(height: 8), // Space between title and date
                  
                  // Date
                  Text(
                    DateFormat('dd MMMM yyyy').format(datetime),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  const SizedBox(height: 20), // Space before content

                  // Diary Content
                  Text(
                    note['data'] ?? 'No content written.',
                    style: GoogleFonts.dancingScript(
                      fontSize: 22,
                      height: 1.6,
                      color: Colors.brown.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
