import 'package:bookly_app/Features/Home/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/Home/presentation/views/widgets/custom_button.dart';
import 'package:bookly_app/core/function/custom_lunch_url.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class BooksActions extends StatelessWidget {
  const BooksActions({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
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
              onPressed: () async {
                customLunchUri(context, bookModel.accessInfo?.webReaderLink);
              },
              backgroundColor: Color(0xffEf8262),
              text: checkText(bookModel),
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

  String checkText(BookModel bookModel) {
    if (bookModel.accessInfo?.webReaderLink == null) {
      return "Not Avaliable";
    } else {
      return "Preview";
    }
  }
}
