class FagerstromQuestion {
  final String question;
  final List<FagerstromAnswer> answers;

  const FagerstromQuestion({required this.question, required this.answers});
}

class FagerstromAnswer {
  final String text;
  final int score;

  const FagerstromAnswer({required this.text, required this.score});
}

const fagerstromQuestions = [
  FagerstromQuestion(
    question:
        '¿Cuánto tiempo después de despertarse fuma su primer cigarrillo?',
    answers: [
      FagerstromAnswer(text: 'Dentro de los 5 minutos', score: 3),
      FagerstromAnswer(text: 'Entre 6 y 30 minutos', score: 2),
      FagerstromAnswer(text: 'Entre 31 y 60 minutos', score: 1),
      FagerstromAnswer(text: 'Después de 60 minutos', score: 0),
    ],
  ),

  FagerstromQuestion(
    question: '¿Le resulta difícil abstenerse de fumar en lugares donde está prohibido?',
    answers: [
      FagerstromAnswer(text: 'Sí', score: 1),
      FagerstromAnswer(text: 'No', score: 0),
    ],
  ),

  FagerstromQuestion(
    question: '¿A qué cigarrillo le costaría más renunciar?',
    answers: [
      FagerstromAnswer(text: 'Al primero de la mañana', score: 1),
      FagerstromAnswer(text: 'A cualquier otro', score: 0),
    ],
  ),

  FagerstromQuestion(
    question: '¿Cuántos cigarrillos fuma al día?',
    answers: [
      FagerstromAnswer(text: '10 o menos', score: 0),
      FagerstromAnswer(text: '11–20', score: 1),
      FagerstromAnswer(text: '21–30', score: 2),
      FagerstromAnswer(text: '31 o más', score: 3),
    ],
  ),

  FagerstromQuestion(
    question: '¿Fuma con más frecuencia durante las primeras horas después de despertarse que durante el resto del día?',
    answers: [
      FagerstromAnswer(text: 'Sí', score: 1),
      FagerstromAnswer(text: 'No', score: 0),
    ],
  ),

  FagerstromQuestion(
    question: '¿Fuma incluso cuando está tan enfermo que pasa la mayor parte del día en cama?',
    answers: [
      FagerstromAnswer(text: 'Sí', score: 1),
      FagerstromAnswer(text: 'No', score: 0),
    ],
  ),
];
