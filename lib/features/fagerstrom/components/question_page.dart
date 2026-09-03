import 'package:dropit/features/fagerstrom/model/questions.dart';
import 'package:flutter/material.dart';

class QuestionPage extends StatelessWidget {
  final FagerstromQuestion question;
  final int? selectedAnswer;
  final void Function(int index) onAnswerSelected;

  const QuestionPage({
    super.key,
    required this.question,
    required this.selectedAnswer,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question.question, style: theme.textTheme.headlineSmall),

          const SizedBox(height: 24),

          ...List.generate(question.answers.length, (index) {
            final answer = question.answers[index];
            final isSelected = selectedAnswer == index;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => onAnswerSelected(index),
                borderRadius: BorderRadius.circular(12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? primaryColor
                          : theme.colorScheme.outline,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          answer.text,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),

                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 150),
                        opacity: isSelected ? 1 : 0,
                        child: Icon(Icons.check, color: primaryColor),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
