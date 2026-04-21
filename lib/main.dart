import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Screen',
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // CONTENT
          SingleChildScrollView(
            child: Column(
              children: [
                headerImage(),
                const SizedBox(height: 60),
                personalInfo(),
                const SizedBox(height: 20),
                followButton(),
                const SizedBox(height: 40),
              ],
            ),
          ),

          // FLOATING CARD
          numberInfo(),
        ],
      ),
    );
  }

  // ================= HEADER =================
  Widget headerImage() {
  return Container(
    width: double.infinity,
    height: 320,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFF8E0E00), // merah gelap
          Color(0xFF1F1C18), // hitam elegan
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: Container(
      padding: const EdgeInsets.only(top: 50),
      child: Column(
        children: [
          // FOTO PROFILE
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black45,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                )
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/profile.png',
                fit: BoxFit.contain,
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Dandi Nur Ramadhan',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Software Development Engineer',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    ),
  );
}

  // ================= INFO =================
  Widget personalInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: const [
          SizedBox(height: 20),

          Row(
            children: [
              Icon(Icons.mail, color: Color.fromRGBO(4, 79, 79, 0.7)),
              SizedBox(width: 15),
              Text('ramadhandandi502@gmail.com'),
            ],
          ),

          SizedBox(height: 15),

          Row(
            children: [
              Icon(Icons.phone_android,
                  color: Color.fromRGBO(4, 79, 79, 0.7)),
              SizedBox(width: 15),
              Text('08995113016'),
            ],
          ),

          SizedBox(height: 15),

          Row(
            children: [
              Icon(Icons.group_add, color: Color.fromRGBO(4, 79, 79, 0.7)),
              SizedBox(width: 15),
              Text('Add to Group'),
            ],
          ),

          SizedBox(height: 15),

          Row(
            children: [
              Icon(Icons.comment, color: Color.fromRGBO(4, 79, 79, 0.7)),
              SizedBox(width: 15),
              Text('Show all Comments'),
            ],
          ),
        ],
      ),
    );
  }
  // Future
  Future<void> openLinkedIn() async {
  final Uri url = Uri.parse('https://www.linkedin.com/in/dandiramadhan/');

  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
    throw 'Tidak bisa membuka LinkedIn';
  }
}


  // ================= BUTTON =================
  Widget followButton() {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: const Color.fromARGB(177, 141, 215, 215),
    ),
    onPressed: () {
      openLinkedIn(); // ⬅️ konek ke LinkedIn
    },
    child: const Text('FOLLOW ME'),
  );
}

  // ================= FLOATING CARD =================
  Widget numberInfo() {
    return Positioned(
      top: 250,
      left: 24,
      right: 24,
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
                color: Colors.black26, blurRadius: 8, offset: Offset(2, 4)),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            InfoItem(title: 'Photos', value: '150'),
            InfoItem(title: 'Followers', value: '3275'),
            InfoItem(title: 'Following', value: '1250'),
          ],
        ),
      ),
    );
  }
}

// ================= REUSABLE =================
class InfoItem extends StatelessWidget {
  final String title;
  final String value;

  const InfoItem({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.black38,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Color.fromARGB(255, 8, 177, 166),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}