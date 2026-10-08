import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class CustomTimeField extends StatelessWidget {
  final String label;
  final TimeOfDay? selectedTime;
  final ValueChanged<TimeOfDay> onChanged;

  const CustomTimeField({
    super.key,
    required this.label,
    required this.selectedTime,
    required this.onChanged,
  });

  Future<void> _selectTime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );

    if (time != null) {
      onChanged(time);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _selectTime(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          suffixIcon: const Icon(Icons.access_time),
        ),
        child: Text(
          selectedTime?.format(context) ??
              AppLocalizations.of(context)!.selectTime,
          style: TextStyle(
            color: selectedTime == null
                ? Colors.grey
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
