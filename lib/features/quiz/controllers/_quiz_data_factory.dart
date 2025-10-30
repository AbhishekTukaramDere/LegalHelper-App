// lib/features/quiz/controllers/_quiz_data_factory.dart
import 'package:flutter/material.dart';
import 'package:legal_helper/data/models/quiz_model.dart';

class QuizDataFactory {
  static List<QuizTest> generateTests() {
    List<QuizTest> tests = [];
    // Generate 15 tests for each difficulty
    for (int i = 0; i < 15; i++) {
      tests.add(_createTest(i, QuizDifficulty.beginner));
      tests.add(_createTest(i, QuizDifficulty.intermediate));
      tests.add(_createTest(i, QuizDifficulty.advanced));
    }
    return tests;
  }

  static QuizTest _createTest(int index, QuizDifficulty difficulty) {
    // This factory generates sample data.
    // In a real app, this data would come from a database.
    // We'll create unique titles and reuse question sets for this demo.
    Map<String, dynamic> data = _getSampleData(difficulty, index);

    return QuizTest(
      id: '${difficulty.name}_$index',
      title: data['title'],
      description: data['description'],
      icon: data['icon'],
      difficulty: difficulty,
      questions: data['questions'],
    );
  }

  static Map<String, dynamic> _getSampleData(
      QuizDifficulty difficulty, int index) {
    switch (difficulty) {
      case QuizDifficulty.beginner:
        return {
          'title': 'Test B${index + 1}: Fundamental Rights',
          'description': 'Basic concepts of Fundamental Rights in India.',
          'icon': Icons.shield_outlined,
          'questions': _beginnerQuestions1
        };
      case QuizDifficulty.intermediate:
        return {
          'title': 'Test I${index + 1}: IPC Sections',
          'description': 'Key sections of the Indian Penal Code.',
          'icon': Icons.gavel_outlined,
          'questions': _intermediateQuestions1
        };
      case QuizDifficulty.advanced:
        return {
          'title': 'Test A${index + 1}: Landmark Judgments',
          'description': 'Analysis of major Supreme Court cases.',
          'icon': Icons.balance_outlined,
          'questions': _advancedQuestions1
        };
    }
  }

  // --- Sample Question Sets ---

  static final List<QuizQuestion> _beginnerQuestions1 = [
    QuizQuestion(
      id: 'bq1_1',
      question:
          'Which article of the Constitution guarantees the "Right to Equality"?',
      options: ['Article 14', 'Article 19', 'Article 21', 'Article 32'],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'bq1_2',
      question: 'What does "IPC" stand for in the context of Indian law?',
      options: [
        'Indian Public Code',
        'Indian Penal Code',
        'Indian Police Code',
        'Internal Penal Code'
      ],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'bq1_3',
      question: 'What is the purpose of Article 21 of the Indian Constitution?',
      options: [
        'Right to Freedom of Religion',
        'Protection of Life and Personal Liberty',
        'Reservation in Employment',
        'Right to Education'
      ],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'bq1_4',
      question:
          'Which part of the Constitution deals with the Directive Principles of State Policy?',
      options: ['Part III', 'Part IV', 'Part V', 'Part VI'],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'bq1_5',
      question: 'Who is known as the "Father of the Indian Constitution"?',
      options: [
        'Mahatma Gandhi',
        'Jawaharlal Nehru',
        'Dr. B.R. Ambedkar',
        'Sardar Patel'
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      id: 'bq1_6',
      question: 'Which Fundamental Right is guaranteed under Article 19?',
      options: [
        'Right to Freedom of Speech',
        'Right to Education',
        'Right against Exploitation',
        'Right to Equality'
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'bq1_7',
      question:
          'How many Fundamental Rights are there in the Indian Constitution?',
      options: ['5', '6', '7', '8'],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'bq1_8',
      question:
          'Which governmental body has the power to amend the Constitution?',
      options: [
        'President',
        'Supreme Court',
        'Parliament',
        'Election Commission'
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      id: 'bq1_9',
      question:
          'What is the minimum age required to become the President of India?',
      options: ['30 years', '35 years', '40 years', '45 years'],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'bq1_10',
      question: 'Which Article guarantees the Right to Education?',
      options: ['Article 15', 'Article 21A', 'Article 19', 'Article 29'],
      correctAnswerIndex: 1,
    ),
  ];

  static final List<QuizQuestion> _intermediateQuestions1 = [
    QuizQuestion(
      id: 'iq1_1',
      question:
          'What is the punishment for "Culpable Homicide not amounting to Murder" under Section 304 of IPC?',
      options: [
        'Death',
        'Imprisonment for life or imprisonment up to 10 years + fine',
        'Imprisonment up to 7 years + fine',
        'Fine only'
      ],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'iq1_2',
      question:
          'The 42nd Amendment to the Constitution, 1976, is also known as?',
      options: [
        'The Right to Property Act',
        'The Anti-Defection Law',
        'The Mini-Constitution',
        'The GST Act'
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      id: 'iq1_3',
      question: 'Which section of IPC deals with theft?',
      options: ['Section 378', 'Section 304', 'Section 420', 'Section 377'],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'iq1_4',
      question: 'The IPC was drafted during which year?',
      options: ['1860', '1947', '1950', '1935'],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'iq1_5',
      question: 'What is the legal term for "causing death by negligence"?',
      options: [
        'Murder',
        'Culpable Homicide',
        'Negligent Homicide',
        'Accidental Death'
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      id: 'iq1_6',
      question: 'Which section of the Indian Penal Code deals with cheating?',
      options: ['Section 406', 'Section 420', 'Section 302', 'Section 34'],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'iq1_7',
      question: 'What kind of offence is punishable under Section 377 of IPC?',
      options: ['Murder', 'Theft', 'Unnatural Offence', 'Fraud'],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      id: 'iq1_8',
      question: 'Which Article in IPC provides for punishment of defamation?',
      options: ['Section 499', 'Section 420', 'Section 354', 'Section 120B'],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'iq1_9',
      question:
          'The IPC is applicable to offences committed outside India under?',
      options: [
        'Section 3',
        'Section 44',
        'Section 20',
        'Section 120',
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'iq1_10',
      question: 'Which law deals with anti-defection in India?',
      options: [
        '52nd Amendment',
        '61st Amendment',
        '84th Amendment',
        '10th Amendment',
      ],
      correctAnswerIndex: 0,
    ),
  ];

  static final List<QuizQuestion> _advancedQuestions1 = [
    QuizQuestion(
      id: 'aq1_1',
      question:
          'In which landmark case did the Supreme Court lay down the "Basic Structure Doctrine"?',
      options: [
        'Maneka Gandhi vs. Union of India',
        'Kesavananda Bharati vs. State of Kerala',
        'Indra Sawhney vs. Union of India',
        'Vishaka vs. State of Rajasthan'
      ],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'aq1_2',
      question:
          'What legal principle was established in "Donoghue v. Stevenson"?',
      options: [
        'Strict Liability',
        'Vicarious Liability',
        'The "Neighbour" Principle (Duty of Care)',
        'Absolute Liability'
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      id: 'aq1_3',
      question:
          'Which case established the doctrine of Judicial Review in India?',
      options: [
        'Kesavananda Bharati vs. State of Kerala',
        'Golaknath vs. State of Punjab',
        'Marbury v. Madison',
        'Maneka Gandhi vs. Union of India'
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'aq1_4',
      question:
          'What does the landmark case "Vishaka vs. State of Rajasthan" primarily address?',
      options: [
        'Sexual Harassment at Workplace',
        'Right to Privacy',
        'Environmental Protection',
        'Freedom of Speech'
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'aq1_5',
      question:
          'Which Article of the Constitution protects the "Right to Privacy"?',
      options: ['Article 19', 'Article 21', 'Article 32', 'Article 14'],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      id: 'aq1_6',
      question:
          'What is the significance of the "Maneka Gandhi vs Union of India" case?',
      options: [
        'Expanded the definition of personal liberty',
        'Restricted freedom of speech',
        'Defined Right to Property',
        'Limited Judicial Review'
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'aq1_7',
      question:
          'Which doctrine restricts Parliament’s power to amend the Constitution?',
      options: [
        'Basic Structure Doctrine',
        'Doctrine of Sublimation',
        'Doctrine of Implied Powers',
        'Separation of Powers'
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'aq1_8',
      question: 'Who was the Chief Justice in the Kesavananda Bharati case?',
      options: [
        'Justice Sikri',
        'Justice Beg',
        'Justice Chandrachud',
        'Justice K.K. Mathew'
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'aq1_9',
      question:
          'The principle of "Vicarious Liability" holds whom responsible?',
      options: [
        'Employer for employee’s acts',
        'Individual for own acts',
        'Government for corporations',
        'Court for judges'
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      id: 'aq1_10',
      question:
          'What is the main subject of the "Indra Sawhney vs Union of India" case?',
      options: [
        'Reservation policy',
        'Fundamental Rights',
        'Right to Education',
        'Environmental law'
      ],
      correctAnswerIndex: 0,
    ),
  ];
}
