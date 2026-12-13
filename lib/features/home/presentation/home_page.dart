import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../dua/presentation/dua_presenter.dart';
import '../domain/home_state.dart';
import 'home_notifier.dart';
import 'widgets/home_content.dart';
import 'widgets/home_navigation.dart';
import 'widgets/home_placeholders.dart';
import 'widgets/home_ui.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key, required this.onOpen, required this.onOpenKhatma});

  final void Function(BuildContext, HomeDestination) onOpen;
  final void Function(BuildContext, String) onOpenKhatma;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      DuaPresenter(child: _buildHome(context, ref));

  Widget _buildHome(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);
    final colors = context.colors;
    return Scaffold(
      drawer: Drawer(
        backgroundColor: colors.surface,
        child: SafeArea(
          child: ListView(
            children: [
              for (final destination in HomeDestination.values)
                if (destination != HomeDestination.appearance &&
                    destination != HomeDestination.help)
                  ListTile(
                    title: Text(destination.label),
                    onTap: () {
                      Navigator.pop(context);
                      onOpen(context, destination);
                    },
                  ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomBar(
        onOpen: (target) => onOpen(context, target),
      ),
      body: Column(
        children: [
          HomeHeader(onOpen: (target) => onOpen(context, target)),
          Expanded(
            child: SafeArea(
              top: false,
              bottom: false,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                children: [
                  state.when(
                    loading: () => const HomeSkeleton(),
                    error: (error, _) => Column(
                      spacing: 12.h,
                      children: [
                        Text(
                          error is Failure
                              ? error.message
                              : 'تعذّر تحميل الختمات.',
                          style: homeText(15, 24, colors.ink),
                        ),
                        TextButton(
                          onPressed: () => ref.invalidate(homeProvider),
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    ),
                    data: (data) => HomeContent(
                      data: data,
                      onOpen: (target) => onOpen(context, target),
                      onOpenKhatma: (id) => onOpenKhatma(context, id),
                      onRead: (card) => _markRead(context, ref, card),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _markRead(
    BuildContext context,
    WidgetRef ref,
    HomeKhatma card,
  ) async {
    final failure = await ref.read(homeProvider.notifier).markRead(card);
    if (context.mounted && failure != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.message)));
    }
  }
}
