import 'package:bookly_app/Features/search/presentation/views/widgets/custom_search_text_feild.dart';
import 'package:bookly_app/Features/search/presentation/views/widgets/search_books_list_view.dart';
import 'package:bookly_app/core/utils/text_styles.dart';
import 'package:flutter/material.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50),
                CustomSearchTextFeild(),
                SizedBox(height: 20),
                Text('Search Results', style: Styles.textStyle20),
                SizedBox(height: 10),
                SearchBooksListView(),
                SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
