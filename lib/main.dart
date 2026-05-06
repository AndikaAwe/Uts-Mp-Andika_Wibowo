import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WorkshopListScreen(),
    );
  }
}

class WorkshopListScreen extends StatelessWidget {
  const WorkshopListScreen({super.key});

  static const List<Map<String, dynamic>> workshops = [
    {
      'title': 'Workshop Flutter Dasar',
      'date': '2023-10-15',
      'location': 'Jakarta',
      'quota': 20,
    },
    {
      'title': 'Workshop Advanced Dart',
      'date': '2023-10-22',
      'location': 'Bandung',
      'quota': 15,
    },
    {
      'title': 'Workshop UI/UX Design',
      'date': '2023-11-05',
      'location': 'Surabaya',
      'quota': 0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Workshop'),
      ),
      body: ListView.builder(
        itemCount: workshops.length,
        itemBuilder: (context, index) {
          final workshop = workshops[index];
          return Card(
            elevation: 4,
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workshop['title'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Text(
                        workshop['date'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Text(
                        workshop['location'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        workshop['quota'] > 0 ? 'Kuota: ${workshop['quota']}' : 'Penuh',
                        style: TextStyle(
                          fontSize: 13,
                          color: workshop['quota'] > 0 ? Colors.green : Colors.red,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: workshop['quota'] > 0 ? () {} : null,
                        child: Text('Daftar'),
                      ),
                    ],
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
