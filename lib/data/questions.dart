import '../models/question.dart';

const quizQuestions = <QuizQuestion>[
  QuizQuestion(
    id: 'capital-australia',
    prompt: 'What is the capital city of Australia?',
    options: ['Sydney', 'Melbourne', 'Canberra', 'Perth'],
    correctAnswerIndex: 2,
    explanation: 'Canberra became Australia\'s capital in 1913.',
  ),
  QuizQuestion(
    id: 'largest-planet',
    prompt: 'Which is the largest planet in our solar system?',
    options: ['Earth', 'Jupiter', 'Saturn', 'Mars'],
    correctAnswerIndex: 1,
    explanation: 'Jupiter is more massive than all the other planets combined.',
  ),
  QuizQuestion(
    id: 'flutter-language',
    prompt: 'Which programming language is used to build Flutter apps?',
    options: ['Kotlin', 'Swift', 'Dart', 'JavaScript'],
    correctAnswerIndex: 2,
    explanation: 'Flutter applications are written in the Dart language.',
  ),
  QuizQuestion(
    id: 'chemical-water',
    prompt: 'What is the chemical formula for water?',
    options: ['CO₂', 'H₂O', 'O₂', 'NaCl'],
    correctAnswerIndex: 1,
    explanation:
        'A water molecule contains two hydrogen atoms and one oxygen atom.',
  ),
  QuizQuestion(
    id: 'red-planet',
    prompt: 'Which planet is commonly called the Red Planet?',
    options: ['Venus', 'Mercury', 'Neptune', 'Mars'],
    correctAnswerIndex: 3,
    explanation: 'Iron minerals in the soil give Mars its reddish appearance.',
  ),
  QuizQuestion(
    id: 'continents',
    prompt: 'How many continents are there on Earth?',
    options: ['Five', 'Six', 'Seven', 'Eight'],
    correctAnswerIndex: 2,
    explanation:
        'The commonly taught model divides Earth into seven continents.',
  ),
  QuizQuestion(
    id: 'author-1984',
    prompt: 'Who wrote the novel “1984”?',
    options: ['George Orwell', 'Jane Austen', 'Mark Twain', 'Virginia Woolf'],
    correctAnswerIndex: 0,
    explanation: 'George Orwell published the dystopian novel in 1949.',
  ),
  QuizQuestion(
    id: 'fastest-animal',
    prompt: 'What is the fastest land animal?',
    options: ['Lion', 'Pronghorn', 'Cheetah', 'Greyhound'],
    correctAnswerIndex: 2,
    explanation: 'A cheetah can reach short-burst speeds of roughly 100 km/h.',
  ),
];
