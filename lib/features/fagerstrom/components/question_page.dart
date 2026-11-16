import 'package:dropit/app/theme.dart';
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
    final mint = Pastels.of(context).mint;

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question.question, style: theme.textTheme.headlineMedium),

          const SizedBox(height: 24),

          ...List.generate(question.answers.length, (index) {
            final answer = question.answers[index];
            final isSelected = selectedAnswer == index;

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                decoration: BoxDecoration(
                  color: isSelected ? mint.fill : theme.colorScheme.surface,
                  border: Border.all(
                    color: isSelected
                        ? mint.solid
                        : theme.colorScheme.outlineVariant,
                    width: isSelected ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    onTap: () => onAnswerSelected(index),
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              answer.text,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: isSelected ? mint.ink : null,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isSelected ? mint.solid : null,
                              border: Border.all(
                                color: isSelected
                                    ? mint.solid
                                    : theme.colorScheme.outline,
                                width: 1.5,
                              ),
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check_rounded,
                                    size: 15,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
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
