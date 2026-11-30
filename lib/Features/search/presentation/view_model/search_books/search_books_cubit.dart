import 'package:bloc/bloc.dart';
import 'package:bookly_app/Features/Home/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/Home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'search_books_state.dart';

class SearchBooksCubit extends Cubit<SearchBooksState> {
  SearchBooksCubit({required this.homeRepo}) : super(SearchBooksInitial());
  final HomeRepo homeRepo;

  Future<void> featchSearchBooks({required String title}) async {
    if (title.trim().isEmpty) {
      emit(SearchBooksFailure('No title is available for this book.'));
      return;
    }

    emit(SearchBooksLoading());
    final result = await homeRepo.fetchSearchBooks(title: title.trim());
    if (isClosed) return;
    result.fold(
      (failure) {
        emit(SearchBooksFailure(failure.errorMessage));
      },
      (books) {
        emit(SearchBooksSucsses(books));
      },
    );
  }
}
