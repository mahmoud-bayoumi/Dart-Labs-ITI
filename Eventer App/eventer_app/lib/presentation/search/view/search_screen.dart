import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eventer_app/app/routes.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_dimens.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';
import 'package:eventer_app/data/repositories/favorites_service.dart';
import 'package:eventer_app/presentation/filter/view/filter_screen.dart';
import 'package:eventer_app/presentation/search/cubit/search_cubit.dart';
import 'package:eventer_app/presentation/search/view/views/search_app_bar.dart';
import 'package:eventer_app/presentation/search/view/views/search_bar_row.dart';
import 'package:eventer_app/presentation/search/view/views/search_event_tile.dart';
import 'package:eventer_app/widgets/loading_indicator.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: const _SearchBody(),
    );
  }
}

class _SearchBody extends StatefulWidget {
  const _SearchBody();

  @override
  State<_SearchBody> createState() => _SearchBodyState();
}

class _SearchBodyState extends State<_SearchBody> {
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() => context.read<SearchCubit>().search(_ctrl.text));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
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
              child: ListenableBuilder(
                listenable: FavoritesService.instance,
                builder: (context, _) {
                  return BlocBuilder<SearchCubit, SearchState>(
                    builder: (context, state) {
                      if (state is SearchLoading) {
                        return const LoadingIndicator();
                      }
                      final events = switch (state) {
                        SearchInitial() => state.results,
                        SearchLoaded() => state.results,
                        _ => const [],
                      };
                      return ListView.separated(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppDimens.pagePadding),
                        itemCount: events.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 0),
                        itemBuilder: (_, i) => SearchEventTile(
                          event: events[i],
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.eventDetails,
                            arguments: events[i].id,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
