import 'package:bookly_app/core/function/custom_error_snak_bar.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> customLunchUri(context, String? uri) async {
  if (uri != null) {
    final Uri url = Uri.parse(uri);
    if (!await launchUrl(url)) {
      customErrorSnackBar(context, "Cannot lunch $uri");
    }
  }
}
