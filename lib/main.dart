import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop Kampus',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  final List<Map<String, String>> workshops = [
    {"judul": "Flutter Basics", "tanggal": "12 Mei 2026", "lokasi": "Aula Kampus", "kuota": "50"},
    {"judul": "UI/UX Design", "tanggal": "15 Mei 2026", "lokasi": "Lab Multimedia", "kuota": "30"},
    {"judul": "Data Science Intro", "tanggal": "20 Mei 2026", "lokasi": "Ruang Seminar", "kuota": "40"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // warna background lembut
      appBar: AppBar(
        title: Text("Workshop Kampus"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: workshops.length,
        itemBuilder: (context, index) {
          final workshop = workshops[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 6,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workshop["judul"]!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(children: [
                    Icon(Icons.calendar_today, size: 16, color: Colors.blue),
                    SizedBox(width: 6),
                    Text(workshop["tanggal"]!),
                  ]),
                  Row(children: [
                    Icon(Icons.location_on, size: 16, color: Colors.red),
                    SizedBox(width: 6),
                    Text(workshop["lokasi"]!),
                  ]),
                  Row(children: [
                    Icon(Icons.people, size: 16, color: Colors.green),
                    SizedBox(width: 6),
                    Text("Kuota: ${workshop["kuota"]}"),
                  ]),
                  SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Daftar ke ${workshop["judul"]}")),
                        );
                      },
                      child: Text("Daftar"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
