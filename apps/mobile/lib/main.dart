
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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> stages = const [
    'Baby Class', 'Middle Class', 'Reception',
    'Grade 1', 'Grade 2', 'Grade 3',
    'Grade 4', 'Grade 5', 'Grade 6',
    'Form 1', 'Form 2', 'Form 3', 'Form 4'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartLearn',
            style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            color: Color(0xFFE3F2FD),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Welcome to SmartLearn!\nLearn, practise and grow with Zambia CBC.',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text('Choose your learning level',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          ...stages.map((stage) => Card(
            child: ListTile(
              leading: const Icon(Icons.school,
                  color: Color(0xFF2E7D32)),
              title: Text(stage),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(context,
                MaterialPageRoute(
                  builder: (_) => StageScreen(stage: stage))),
            ),
          )),
        ],
      ),
    );
  }
}

const subjects = [
  'English Language',
  'Mathematics',
  'Integrated Science',
  'Social Studies',
  'Creative and Technology Studies',
  'Physical Education',
  'Music',
  'Zambian Language',
];

class StageScreen extends StatelessWidget {
  final String stage;

  const StageScreen({super.key, required this.stage});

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
          Text('$stage Learning',
              style: const TextStyle(fontSize: 23,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('Choose a subject to continue learning.'),
          const SizedBox(height: 12),
          ...subjects.map((subject) => Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book,
                  color: Color(0xFF2E7D32)),
              title: Text(subject),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(context,
                MaterialPageRoute(
                  builder: (_) => SubjectScreen(
                    stage: stage, subject: subject))),
            ),
          )),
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
    final sections = [
      {'name': 'Notes', 'icon': Icons.menu_book},
      {'name': 'Exercises', 'icon': Icons.edit_note},
      {'name': 'Quizzes', 'icon': Icons.quiz},
      {'name': 'Videos', 'icon': Icons.play_circle},
      {'name': 'PDF Worksheets', 'icon': Icons.picture_as_pdf},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(subject),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('$stage - $subject',
              style: const TextStyle(fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Choose a learning activity.'),
          const SizedBox(height: 16),
          ...sections.map((section) => Card(
            child: ListTile(
              leading: Icon(section['icon'] as IconData,
                  color: const Color(0xFF2E7D32), size: 30),
              title: Text(section['name'] as String),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(context,
                MaterialPageRoute(
                  builder: (_) => MaterialScreen(
                    stage: stage,
                    subject: subject,
                    type: section['name'] as String,
                  ))),
            ),
          )),
        ],
      ),
    );
  }
}

class MaterialScreen extends StatelessWidget {
  final String stage;
  final String subject;
  final String type;

  const MaterialScreen({
    super.key,
    required this.stage,
    required this.subject,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    if (stage == 'Baby Class' && subject == 'English Language') {
      if (type == 'Notes') return const NotesScreen();
      if (type == 'Exercises') return const ExercisesScreen();
      if (type == 'Quizzes') return const QuizScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(type),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                type == 'Videos'
                    ? Icons.video_library
                    : Icons.picture_as_pdf,
                size: 65,
                color: const Color(0xFF2E7D32),
              ),
              const SizedBox(height: 16),
              Text(type,
                  style: const TextStyle(fontSize: 24,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(
                type == 'Videos'
                    ? 'Video lessons will appear here when uploaded.'
                    : 'Printable PDF worksheets will appear here when uploaded.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 17),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('English Notes'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text('BABY CLASS ENGLISH',
              style: TextStyle(fontSize: 23,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 18),
          Text('1. The Alphabet',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text(
            'The English alphabet has 26 letters.',
            style: TextStyle(fontSize: 18)),
          SizedBox(height: 12),
          Text('A B C D E F G H I J K L M',
              style: TextStyle(fontSize: 22,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('N O P Q R S T U V W X Y Z',
              style: TextStyle(fontSize: 22,
                  fontWeight: FontWeight.bold)),
          Divider(height: 30),
          Text('2. Recognising Letters',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          Text('A is for Apple.',
              style: TextStyle(fontSize: 18)),
          Text('B is for Ball.',
              style: TextStyle(fontSize: 18)),
          Text('C is for Cat.',
              style: TextStyle(fontSize: 18)),
          Divider(height: 30),
          Text('3. Simple Greetings',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          Text('Good morning.',
              style: TextStyle(fontSize: 18)),
          Text('Good afternoon.',
              style: TextStyle(fontSize: 18)),
          Text('Hello!',
              style: TextStyle(fontSize: 18)),
          Text('Thank you.',
              style: TextStyle(fontSize: 18)),
          Divider(height: 30),
          Text('4. Simple Words',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          Text('Boy, girl, book, pen, cup and bag.',
              style: TextStyle(fontSize: 18)),
          SizedBox(height: 20),
          Text('Teacher activity: Help learners say the letters, '
              'repeat the greetings and name familiar objects.',
              style: TextStyle(fontSize: 17)),
        ],
      ),
    );
  }
}

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('English Exercises'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text('Activity 1: Say the letters',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Ask the learner to say A, B, C, D and E.',
              style: TextStyle(fontSize: 18)),
          Divider(height: 30),
          Text('Activity 2: Name the objects',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Show a book, a pen and a cup. Ask the learner '
              'to name each object.',
              style: TextStyle(fontSize: 18)),
          Divider(height: 30),
          Text('Activity 3: Practise greetings',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Practise saying Hello and Good morning.',
              style: TextStyle(fontSize: 18)),
          Divider(height: 30),
          Text('Activity 4: Letter recognition',
              style: TextStyle(fontSize: 21,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Ask the learner to point to the letter A '
              'on an alphabet chart.',
              style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'How many letters are in the English alphabet?',
      'answers': ['10', '26', '5'],
      'correct': '26',
    },
    {
      'question': 'Which letter comes after A?',
      'answers': ['B', 'D', 'Z'],
      'correct': 'B',
    },
    {
      'question': 'Which word is a greeting?',
      'answers': ['Table', 'Hello', 'Book'],
      'correct': 'Hello',
    },
    {
      'question': 'Which word starts with B?',
      'answers': ['Apple', 'Ball', 'Cat'],
      'correct': 'Ball',
    },
    {
      'question': 'Which object can you read?',
      'answers': ['Book', 'Cup', 'Shoe'],
      'correct': 'Book',
    },
  ];

  int current = 0;
  int score = 0;
  String? selected;
  bool finished = false;

  void checkAnswer() {
    if (selected == null) return;

    if (selected == questions[current]['correct']) {
      score++;
    }

    setState(() {
      if (current == questions.length - 1) {
        finished = true;
      } else {
        current++;
        selected = null;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      current = 0;
      score = 0;
      selected = null;
      finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('English Quiz'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: finished
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.emoji_events,
                        size: 75, color: Colors.orange),
                    const Text('Quiz completed!',
                        style: TextStyle(fontSize: 25,
                            fontWeight: FontWeight.bold)),
                    Text('Your score: $score / ${questions.length}',
                        style: const TextStyle(fontSize: 22)),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: restartQuiz,
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Question ${current + 1} of ${questions.length}',
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 20),
                  Text(questions[current]['question'],
                      style: const TextStyle(fontSize: 23,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  ...(questions[current]['answers'] as List<String>)
                      .map((answer) => Card(
                    child: RadioListTile<String>(
                      title: Text(answer),
                      value: answer,
                      groupValue: selected,
                      onChanged: (value) {
                        setState(() {
                          selected = value;
                        });
                      },
                    ),
                  )),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: selected == null ? null : checkAnswer,
                    child: const Text('Next'),
                  ),
                ],
              ),
      ),
    );
  }
}
