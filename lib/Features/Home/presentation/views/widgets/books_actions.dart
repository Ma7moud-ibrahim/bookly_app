import 'package:bookly_app/Features/Home/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/Home/presentation/views/widgets/custom_button.dart';
import 'package:bookly_app/core/function/custom_launch_url.dart';
import 'package:flutter/material.dart';

class BooksActions extends StatelessWidget {
  const BooksActions({super.key, required this.bookModel});
  final BookModel bookModel;

  static const _previewableViews = {'PARTIAL', 'ALL_PAGES'};

  @override
  Widget build(BuildContext context) {
    final previewUrl = _previewUrl(bookModel);
    return Padding(
      padding: const EdgeInsets.only(right: 40, left: 40),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              backgroundColor: Colors.white,
              text: 'Free',
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              textColor: Colors.black,
            ),
          ),
          Expanded(
            child: CustomButton(
              onPressed: previewUrl == null
                  ? null
                  : () => customLaunchUri(context, previewUrl),
              backgroundColor: previewUrl == null
                  ? const Color(0xff9E9E9E)
                  : const Color(0xffEf8262),
              text: previewUrl == null ? 'No preview' : 'Preview',
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              textColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  String? _previewUrl(BookModel bookModel) {
    final id = bookModel.id;
    if (id == null ||
        !_previewableViews.contains(bookModel.accessInfo?.viewability)) {
      return null;
    }
    return 'https://books.google.com/books?id=$id&printsec=frontcover&hl=en';
  }
}
