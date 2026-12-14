
import 'package:flutter/material.dart';

void main() {
  runApp(const SmartLearnApp());
}

class SmartLearnApp extends StatelessWidget {
  const SmartLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartLearn',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String language = 'English';

  final List<String> stages = [
    'Baby Class',
    'Middle Class',
    'Reception',
    'Grade 1',
    'Grade 2',
    'Grade 3',
    'Grade 4',
    'Grade 5',
    'Grade 6',
    'Form 1',
    'Form 2',
    'Form 3',
    'Form 4',
  ];

  void openStage(String stage) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StageScreen(stage: stage),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SmartLearn',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1565C0),
        actions: [
          DropdownButton<String>(
            value: language,
            dropdownColor: Colors.white,
            underline: const SizedBox(),
            items: ['English', 'Nyanja']
                .map((item) => DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    ))
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  language = value;
                });
              }
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            color: Color(0xFFE3F2FD),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to SmartLearn!',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Learn, practise and grow with Zambia CBC.',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Choose your learning level',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...stages.map(
            (stage) => Card(
              child: ListTile(
                leading: const Icon(
                  Icons.school,
                  color: Color(0xFF2E7D32),
                ),
                title: Text(stage),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => openStage(stage),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StageScreen extends StatelessWidget {
  final String stage;

  const StageScreen({super.key, required this.stage});

  static const List<String> subjects = [
    'English Language',
    'Mathematics',
    'Integrated Science',
    'Social Studies',
    'Creative and Technology Studies',
    'Physical Education',
    'Music',
    'Zambian Language',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(stage),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '$stage Learning',
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Choose a subject to continue learning.'),
          const SizedBox(height: 16),
          ...subjects.map(
            (subject) => Card(
              child: ListTile(
                leading: const Icon(
                  Icons.menu_book,
                  color: Color(0xFF2E7D32),
                ),
                title: Text(subject),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SubjectScreen(
                        stage: stage,
                        subject: subject,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SubjectScreen extends StatelessWidget {
  final String stage;
  final String subject;

  const SubjectScreen({
    super.key,
    required this.stage,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.school,
                size: 70,
                color: Color(0xFF2E7D32),
              ),
              const SizedBox(height: 16),
              Text(
                subject,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text('$stage learning materials'),
              const SizedBox(height: 16),
              const Text(
                'Lessons, notes, videos and quizzes will be added here.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
