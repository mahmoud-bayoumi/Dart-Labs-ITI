import 'package:flutter/material.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/presentation/filter/view/filter_screen.dart';
import 'package:eventer_app/presentation/search/view/views/search_app_bar.dart';
import 'package:eventer_app/presentation/search/view/views/search_bar_row.dart';
import 'package:eventer_app/presentation/search/view/views/search_event_tile.dart';
import 'package:eventer_app/presentation/search/viewmodel/search_viewmodel.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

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
          listenable: Listenable.merge([_vm, FavoritesService.instance]),
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchAppBar(
                  title: context.l10n.search,
                  onBack: () => Navigator.pop(context),
                ),
                const SizedBox(height: 16),
                SearchBarRow(
                  controller: _ctrl,
                  onFilters: () => FilterScreen.show(context),
                ),
                const SizedBox(height: 16),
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
