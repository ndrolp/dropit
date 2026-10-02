import 'package:dropit/features/fagerstrom/components/question_page.dart';
import 'package:dropit/features/fagerstrom/model/questions.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class FagerstromTest extends StatefulWidget {
  final List<FagerstromQuestion> questions;
  final void Function(int score, List<int> answers) onCompleted;

  const FagerstromTest({
    super.key,
    required this.questions,
    required this.onCompleted,
  });

  @override
  State<FagerstromTest> createState() => _FagerstromTestState();
}

class _FagerstromTestState extends State<FagerstromTest> {
  final PageController _pageController = PageController();

  late List<int?> _answers;

  int _currentPage = 0;

  @override
  void initState() {
    super.initState();

    _answers = List<int?>.filled(widget.questions.length, null);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _selectAnswer(int answerIndex) {
    setState(() {
      _answers[_currentPage] = answerIndex;
    });
  }

  void _next() {
    if (_answers[_currentPage] == null) {
      return;
    }

    if (_currentPage < widget.questions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _complete();
    }
  }

  void _previous() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _complete() {
    int score = 0;

    for (int i = 0; i < widget.questions.length; i++) {
      final answerIndex = _answers[i];

      if (answerIndex != null) {
        score += widget.questions[i].answers[answerIndex].score;
      }
    }

    widget.onCompleted(score, _answers.map((e) => e!).toList());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.fact_check_outlined,
                size: 20,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              l10n.questionNumber(_currentPage + 1),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            Text(
              l10n.ofTotal(widget.questions.length),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: (_currentPage + 1) / widget.questions.length,
          minHeight: 4,
          borderRadius: BorderRadius.circular(4),
        ),

        Expanded(
          child: PageView.builder(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.questions.length,
            onPageChanged: (page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return QuestionPage(
                question: widget.questions[index],
                selectedAnswer: _answers[index],
                onAnswerSelected: _selectAnswer,
              );
            },
          ),
        ),

        Row(
          children: [
            if (_currentPage > 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: _previous,
                  child: Text(l10n.previous),
                ),
              ),

            if (_currentPage > 0) const SizedBox(width: 8),

            Expanded(
              child: FilledButton(
                onPressed: _answers[_currentPage] != null ? _next : null,
                child: Text(
                  _currentPage == widget.questions.length - 1
                      ? l10n.finish
                      : l10n.next,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
