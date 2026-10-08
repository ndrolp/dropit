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
    question: l10n.fagerstromQuestionFirstCigarette,
    answers: [
      FagerstromAnswer(text: l10n.fagerstromWithinFiveMinutes, score: 3),
      FagerstromAnswer(text: l10n.fagerstromSixToThirtyMinutes, score: 2),
      FagerstromAnswer(text: l10n.fagerstromThirtyOneToSixtyMinutes, score: 1),
      FagerstromAnswer(text: l10n.fagerstromAfterSixtyMinutes, score: 0),
    ],
  ),

  FagerstromQuestion(
    question: l10n.fagerstromQuestionForbidden,
    answers: [
      FagerstromAnswer(text: l10n.yes, score: 1),
      FagerstromAnswer(text: l10n.no, score: 0),
    ],
  ),

  FagerstromQuestion(
    question: l10n.fagerstromQuestionHardestToGiveUp,
    answers: [
      FagerstromAnswer(text: l10n.fagerstromFirstInMorning, score: 1),
      FagerstromAnswer(text: l10n.fagerstromAnyOther, score: 0),
    ],
  ),

  FagerstromQuestion(
    question: l10n.fagerstromQuestionCigarettesPerDay,
    answers: [
      FagerstromAnswer(text: l10n.fagerstromTenOrFewer, score: 0),
      FagerstromAnswer(text: l10n.fagerstromElevenToTwenty, score: 1),
      FagerstromAnswer(text: l10n.fagerstromTwentyOneToThirty, score: 2),
      FagerstromAnswer(text: l10n.fagerstromThirtyOneOrMore, score: 3),
    ],
  ),

  FagerstromQuestion(
    question: l10n.fagerstromQuestionMorningMore,
    answers: [
      FagerstromAnswer(text: l10n.yes, score: 1),
      FagerstromAnswer(text: l10n.no, score: 0),
    ],
  ),

  FagerstromQuestion(
    question: l10n.fagerstromQuestionSmokeWhenIll,
    answers: [
      FagerstromAnswer(text: l10n.yes, score: 1),
      FagerstromAnswer(text: l10n.no, score: 0),
    ],
  ),
];
