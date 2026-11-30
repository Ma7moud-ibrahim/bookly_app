import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookly_app/Features/search/presentation/view_model/search_books/search_books_cubit.dart';

class CustomSearchTextFeild extends StatefulWidget {
  const CustomSearchTextFeild({super.key});

  @override
  State<CustomSearchTextFeild> createState() => _CustomSearchTextFeildState();
}

class _CustomSearchTextFeildState extends State<CustomSearchTextFeild> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onSubmitted: _search,
      decoration: InputDecoration(
        hintText: 'Search',
        suffixIcon: IconButton(
          onPressed: () => _search(_controller.text),
          icon: const Icon(Icons.search),
        ),
        border: _buildBorder(),
        enabledBorder: _buildBorder(),
        focusedBorder: _buildBorder(),
      ),
    );
  }

  void _search(String title) {
    final query = title.trim();
    if (query.isEmpty) return;

    FocusScope.of(context).unfocus();
    context.read<SearchBooksCubit>().featchSearchBooks(title: query);
  }

  OutlineInputBorder _buildBorder() {
    return OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white),
      borderRadius: BorderRadius.circular(14),
    );
  }
}
