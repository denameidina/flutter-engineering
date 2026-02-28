import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/global_variable.dart';
import 'package:flutter/material.dart';

import '../cubit/history_cubit.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import '../widgets/history_filter_section.dart';
import '../widgets/history_summary_section.dart';
import '../widgets/history_list_section.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage>
    with MorphemeStatePage<HistoryPage, HistoryCubit> {
  @override
  HistoryCubit setCubit() => locator<HistoryCubit>();

  @override
  Widget buildWidget(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Absensi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(ConstantSizes.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HistoryFilterSection(),
            AtomSpacing.vertical24(),
            const HistorySummarySection(),
            AtomSpacing.vertical24(),
            const HistoryListSection(),
          ],
        ),
      ),
    );
  }
}
