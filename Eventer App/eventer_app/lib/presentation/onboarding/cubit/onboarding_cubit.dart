import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingPageState(0));

  static const int totalPages = 3;

  int get currentPage =>
      state is OnboardingPageState
          ? (state as OnboardingPageState).currentPage
          : 0;

  bool get isLastPage => currentPage == totalPages - 1;

  void onPageChanged(int index) => emit(OnboardingPageState(index));
}