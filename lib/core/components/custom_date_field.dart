import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class CustomDateField extends StatelessWidget {
  final String label;
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onChanged;

  const CustomDateField({
    super.key,
    required this.label,
    required this.selectedDate,
    required this.onChanged,
  });

  Future<void> _selectDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      onChanged(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _selectDate(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        child: Text(
          selectedDate != null
              ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
              : AppLocalizations.of(context)!.selectDate,
          style: TextStyle(
            color: selectedDate == null
                ? Colors.grey
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
