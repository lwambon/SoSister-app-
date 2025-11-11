import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  bool _quizCompleted = false;
  int? _selectedAnswer;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is gender-based violence (GBV)?',
      'options': [
        'Violence directed against a person because of their gender',
        'Only physical violence against women',
        'A rare occurrence worldwide',
        'Not a serious social issue'
      ],
      'correctIndex': 0,
      'explanation': 'GBV includes any harmful act directed against a person\'s will based on gender differences. It affects people of all genders and can be physical, sexual, emotional, or economic.'
    },
    {
      'question': 'Which of these is a form of gender-based violence?',
      'options': [
        'Economic abuse and financial control',
        'Emotional and psychological abuse',
        'Digital harassment and cyberstalking',
        'All of the above'
      ],
      'correctIndex': 3,
      'explanation': 'GBV takes many forms including physical, sexual, emotional, economic, and digital abuse. All forms are serious and can have lasting impacts.'
    },
    {
      'question': 'What should you do if you witness gender-based violence?',
      'options': [
        'Ignore it to avoid getting involved',
        'Support the survivor and report to authorities if safe',
        'Blame the survivor for their situation',
        'Share details on social media immediately'
      ],
      'correctIndex': 1,
      'explanation': 'Always prioritize the survivor\'s safety and wellbeing. Offer support, believe them, and help them contact appropriate authorities or support services.'
    },
    {
      'question': 'What is consent in relationships?',
      'options': [
        'Assuming permission unless someone says no',
        'Freely given, reversible, informed, enthusiastic agreement',
        'Only necessary for sexual activities',
        'Not required in committed relationships'
      ],
      'correctIndex': 2,
      'explanation': 'Consent must be freely given, reversible, informed, enthusiastic, and specific. It\'s required for all types of physical and intimate interactions, regardless of relationship status.'
    },
    {
      'question': 'Which statement about gender equality is true?',
      'options': [
        'It means treating everyone exactly the same',
        'It benefits only women and girls',
        'It involves ensuring equal rights and opportunities for all genders',
        'It has already been achieved in most countries'
      ],
      'correctIndex': 2,
      'explanation': 'Gender equality means equal rights, responsibilities, and opportunities for all genders. It benefits everyone and creates a more just society.'
    },
  ];

  void _answerQuestion(int selectedIndex) {
    setState(() {
      _selectedAnswer = selectedIndex;
    });

    // Check if answer is correct
    if (selectedIndex == _questions[_currentQuestion]['correctIndex']) {
      setState(() {
        _score++;
      });
    }

    // Move to next question or complete quiz
    Future.delayed(Duration(seconds: 2), () {
      if (_currentQuestion + 1 < _questions.length) {
        setState(() {
          _currentQuestion++;
          _selectedAnswer = null;
        });
      } else {
        setState(() {
          _quizCompleted = true;
        });
      }
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestion = 0;
      _score = 0;
      _quizCompleted = false;
      _selectedAnswer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Learn & Quiz'),
        backgroundColor: Colors.orange,
      ),
      body: _quizCompleted ? _buildResults() : _buildQuiz(),
    );
  }

  Widget _buildQuiz() {
    var question = _questions[_currentQuestion];
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: (_currentQuestion + 1) / _questions.length,
            backgroundColor: Colors.grey[200],
            color: Colors.orange,
          ),
          SizedBox(height: 20),
          
          // Question counter
          Text(
            'Question ${_currentQuestion + 1}/${_questions.length}',
            style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 10),
          
          // Question
          Text(
            question['question'],
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, height: 1.3),
          ),
          SizedBox(height: 30),
          
          // Options
          Expanded(
            child: ListView.builder(
              itemCount: question['options'].length,
              itemBuilder: (context, index) {
                final isSelected = _selectedAnswer == index;
                final isCorrect = index == question['correctIndex'];
                Color? cardColor;
                
                if (_selectedAnswer != null) {
                  if (isCorrect) {
                    cardColor = Colors.green.shade50;
                  } else if (isSelected) {
                    cardColor = Colors.red.shade50;
                  }
                }
                
                return Card(
                  color: cardColor,
                  elevation: 2,
                  margin: EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(
                      question['options'][index],
                      style: TextStyle(
                        color: _selectedAnswer != null && isCorrect ? Colors.green : null,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    leading: _selectedAnswer != null
                        ? Icon(
                            isCorrect ? Icons.check_circle : (isSelected ? Icons.cancel : null),
                            color: isCorrect ? Colors.green : (isSelected ? Colors.red : Colors.grey),
                          )
                        : null,
                    onTap: _selectedAnswer == null ? () => _answerQuestion(index) : null,
                  ),
                );
              },
            ),
          ),
          
          // Explanation (shown after answer)
          if (_selectedAnswer != null) ...[
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explanation:',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                  ),
                  SizedBox(height: 8),
                  Text(
                    question['explanation'],
                    style: TextStyle(height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResults() {
    final percentage = (_score / _questions.length) * 100;
    String message;
    Color color;
    String emoji;
    
    if (percentage >= 80) {
      message = 'Excellent! You have great knowledge about gender equality and GBV prevention.';
      color = Colors.green;
      emoji = '🎉';
    } else if (percentage >= 60) {
      message = 'Good job! You have a solid understanding of gender equality concepts.';
      color = Colors.orange;
      emoji = '👍';
    } else {
      message = 'Keep learning! Understanding these concepts is important for creating safe communities.';
      color = Colors.blue;
      emoji = '📚';
    }
    
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                emoji,
                style: TextStyle(fontSize: 40),
              ),
            ),
          ),
          SizedBox(height: 30),
          Text(
            'Quiz Completed!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Your Score: $_score/${_questions.length}',
            style: TextStyle(fontSize: 24, color: color, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.4),
            ),
          ),
          SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _resetQuiz,
                  child: Text('Try Again'),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to resources
                  },
                  child: Text('Learn More'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}