import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;

  final List<Map<String, dynamic>> questions = [
    {'question': 'The sky is blue.', 'answer': true},
    {'question': '2 + 2 = 5.', 'answer': false},
    {'question': 'Flutter is developed by Google.', 'answer': true},
    {'question': 'Earth is the third planet from the Sun.', 'answer': true},
    {'question': 'Cats are mammals.', 'answer': true},
    {'question': 'The Great Wall of China is visible from space.', 'answer': false},
    {'question': 'Lightning never strikes the same place twice.', 'answer': false},
    {'question': 'The Pacific Ocean is the largest ocean on Earth.', 'answer': true},
    {'question': 'Humans have walked on Mars.', 'answer': false},
    {'question': 'Sharks are fish.', 'answer': true},
    {'question': 'An octopus has 8 legs.', 'answer': true},
    {'question': 'Bats are birds.', 'answer': false},
  ];

  List<Widget> scoreIcons = [];

  void checkAnswer(bool userAnswer) {
    bool correctAnswer = questions[currentQuestion]['answer'];

    setState(() {
      if (userAnswer == correctAnswer) {
        scoreIcons.add(const Icon(Icons.check_circle, color: Colors.green, size: 28));
      } else {
        scoreIcons.add(const Icon(Icons.cancel, color: Colors.red, size: 28));
      }

      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
      } else {
        showFinishDialog();
      }
    });
  }

  void showFinishDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hoàn thành!"),
        content: const Text("Bạn đã trả lời xong tất cả các câu hỏi."),
        actions: [
          TextButton(
            child: const Text("Làm lại"),
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                currentQuestion = 0;
                scoreIcons.clear();
              });
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nền gradient
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff6D5DF6), Color(0xffA88BFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Tiêu đề quiz
              const Text(
                "TRUE or FALSE Quiz",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              // Card câu hỏi
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Card(
                    elevation: 12,
                    shadowColor: Colors.purpleAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Text(
                          questions[currentQuestion]['question'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Nút TRUE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () => checkAnswer(true),
                  child: const Text(
                    "TRUE",
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: const Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () => checkAnswer(false),
                  child: const Text(
                    "FALSE",
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: scoreIcons),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
