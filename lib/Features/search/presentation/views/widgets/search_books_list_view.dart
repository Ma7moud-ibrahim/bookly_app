import 'package:bookly_app/Features/Home/presentation/views/widgets/books_list_view_item.dart';
import 'package:bookly_app/Features/search/presentation/view_model/search_books/search_books_cubit.dart';
import 'package:bookly_app/core/widgets/best_seller_books_shimmer.dart';
import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBooksListView extends StatelessWidget {
  const SearchBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBooksCubit, SearchBooksState>(
      builder: (context, state) {
        if (state is SearchBooksInitial) {
          return const Center(child: Text('Search for a book'));
        } else if (state is SearchBooksSuccess) {
          if (state.books.isEmpty) {
            return const Center(child: Text('No books found'));
          }
          return ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return BooksListViewItem(state.books[index]);
            },
          );
        } else if (state is SearchBooksFailure) {
          return Center(child: CustomErrorWidget(state.errorMessage));
        } else {
          return const BestSellerBooksShimmer();
        }
      },
    );
  }
}
