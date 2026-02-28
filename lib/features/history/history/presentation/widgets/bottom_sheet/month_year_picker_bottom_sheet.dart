import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:intl/intl.dart';

class MonthYearPickerBottomSheet extends StatefulWidget {
  const MonthYearPickerBottomSheet({
    super.key,
    required this.initialMonth,
    required this.initialYear,
  });

  final int initialMonth;
  final int initialYear;

  @override
  State<MonthYearPickerBottomSheet> createState() =>
      _MonthYearPickerBottomSheetState();
}

class _MonthYearPickerBottomSheetState
    extends State<MonthYearPickerBottomSheet> {
  late int selectedMonth;
  late int selectedYear;

  @override
  void initState() {
    super.initState();
    selectedMonth = widget.initialMonth;
    selectedYear = widget.initialYear;
  }

  @override
  Widget build(BuildContext context) {
    final years = List.generate(5, (index) => DateTime.now().year - index);
    final months = List.generate(12, (index) => index + 1);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<int>(
                initialValue: selectedMonth,
                isExpanded: true,
                items: months.map((month) {
                  final date = DateTime(2024, month);
                  return DropdownMenuItem<int>(
                    value: month,
                    child: Text(DateFormat('MMMM', 'id_ID').format(date)),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedMonth = value);
                  }
                },
              ),
            ),
            AtomSpacing.horizontal16(),
            Expanded(
              child: DropdownButtonFormField<int>(
                initialValue: selectedYear,
                isExpanded: true,
                items: years.map((year) {
                  return DropdownMenuItem<int>(
                    value: year,
                    child: Text(year.toString()),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedYear = value);
                  }
                },
              ),
            ),
          ],
        ),
        AtomSpacing.vertical24(),
        AtomButton.elevated(
          text: context.s.apply,
          onPressed: () {
            Navigator.pop(context, {
              'month': selectedMonth,
              'year': selectedYear,
            });
          },
        ),
      ],
    );
  }
}
