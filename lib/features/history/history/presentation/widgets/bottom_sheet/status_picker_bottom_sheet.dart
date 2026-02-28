import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';

class StatusPickerBottomSheet extends StatefulWidget {
  const StatusPickerBottomSheet({super.key, required this.initialStatus});

  final String? initialStatus;

  @override
  State<StatusPickerBottomSheet> createState() =>
      _StatusPickerBottomSheetState();
}

class _StatusPickerBottomSheetState extends State<StatusPickerBottomSheet> {
  late String? selectedStatus;

  @override
  void initState() {
    super.initState();
    selectedStatus = widget.initialStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          title: Text(context.s.allStatus),
          trailing: (selectedStatus == null || selectedStatus!.isEmpty)
              ? Icon(Icons.check, color: context.color.primary)
              : null,
          onTap: () {
            setState(() {
              selectedStatus = '';
            });
          },
        ),
        ListTile(
          title: Text(context.s.onTime),
          trailing: selectedStatus == 'ON_TIME'
              ? Icon(Icons.check, color: context.color.primary)
              : null,
          onTap: () {
            setState(() {
              selectedStatus = 'ON_TIME';
            });
          },
        ),
        ListTile(
          title: Text(context.s.late),
          trailing: selectedStatus == 'LATE'
              ? Icon(Icons.check, color: context.color.primary)
              : null,
          onTap: () {
            setState(() {
              selectedStatus = 'LATE';
            });
          },
        ),
        AtomSpacing.vertical24(),
        AtomButton.elevated(
          text: context.s.apply,
          onPressed: () => Navigator.pop(context, selectedStatus),
        ),
      ],
    );
  }
}
