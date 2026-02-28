import 'package:go_router/go_router.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/global_variable.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:flutter/material.dart';

import '../cubit/main_cubit.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>
    with MorphemeStatePage<MainPage, MainCubit> {
  @override
  MainCubit setCubit() => locator<MainCubit>();

  @override
  Widget buildWidget(BuildContext context) {
    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: widget.navigationShell.currentIndex,
        onTap: context.read<MainCubit>().onBottomNavigationBarPressed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: context.s.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.history),
            label: context.s.history,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: context.s.profile,
          ),
        ],
      ),
    );
  }
}
