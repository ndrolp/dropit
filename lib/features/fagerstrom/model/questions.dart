import 'package:dropit/l10n/app_localizations.dart';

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

List<FagerstromQuestion> fagerstromQuestions(AppLocalizations l10n) => [
  FagerstromQuestion(
    question: 'How soon after waking do you smoke your first cigarette?',
    answers: [
      FagerstromAnswer(text: 'Within 5 minutes', score: 3),
      FagerstromAnswer(text: '6–30 minutes', score: 2),
      FagerstromAnswer(text: '31–60 minutes', score: 1),
      FagerstromAnswer(text: 'After 60 minutes', score: 0),
    ],
  ),

  FagerstromQuestion(
    question: 'Is it difficult not to smoke where smoking is forbidden?',
    answers: [
      FagerstromAnswer(text: l10n.yes, score: 1),
      FagerstromAnswer(text: l10n.no, score: 0),
    ],
  ),

  FagerstromQuestion(
    question: 'Which cigarette would be hardest to give up?',
    answers: [
      FagerstromAnswer(text: 'The first one in the morning', score: 1),
      FagerstromAnswer(text: 'Any other', score: 0),
    ],
  ),

  FagerstromQuestion(
    question: 'How many cigarettes do you smoke a day?',
    answers: [
      FagerstromAnswer(text: '10 or fewer', score: 0),
      FagerstromAnswer(text: '11–20', score: 1),
      FagerstromAnswer(text: '21–30', score: 2),
      FagerstromAnswer(text: '31 or more', score: 3),
    ],
  ),

  FagerstromQuestion(
    question: 'Do you smoke more often in the first hours after waking than during the rest of the day?',
    answers: [
      FagerstromAnswer(text: l10n.yes, score: 1),
      FagerstromAnswer(text: l10n.no, score: 0),
    ],
  ),

  FagerstromQuestion(
    question: 'Do you smoke even when you are so ill that you stay in bed?',
    answers: [
      FagerstromAnswer(text: l10n.yes, score: 1),
      FagerstromAnswer(text: l10n.no, score: 0),
    ],
  ),
];
