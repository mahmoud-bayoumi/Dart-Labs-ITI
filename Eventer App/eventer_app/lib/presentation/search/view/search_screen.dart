import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/presentation/search/view/views/search_app_bar.dart';
import 'package:eventer_app/presentation/search/view/views/search_bar_row.dart';
import 'package:eventer_app/presentation/search/view/views/search_event_tile.dart';
import 'package:eventer_app/presentation/search/viewmodel/search_viewmodel.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

/// Search screen — Figma-matched layout.
/// - Simple white app bar with back arrow + "Search" title
/// - Search bar with Filters pill
/// - List of event cards (square image + date/time/title/venue)
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final SearchViewModel _vm;
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _vm = SearchViewModel();
    _ctrl.addListener(() => _vm.onQueryChanged(_ctrl.text));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _vm,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── App bar ───────────────────────────────────────────────
                SearchAppBar(
                  title: 'Search',
                  onBack: () => Navigator.pop(context),
                ),
                const SizedBox(height: 16),
                // ── Search bar + Filters ──────────────────────────────────
                SearchBarRow(controller: _ctrl),
                const SizedBox(height: 16),
                // ── Results list ──────────────────────────────────────────
                Expanded(
                  child: _vm.isLoading
                      ? const LoadingIndicator()
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppDimens.pagePadding),
                          itemCount: _vm.results.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 0),
                          itemBuilder: (_, i) => SearchEventTile(
                            event: _vm.results[i],
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.eventDetails,
                              arguments: _vm.results[i].id,
                            ),
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
