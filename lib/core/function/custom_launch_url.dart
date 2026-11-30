import 'package:bookly_app/core/function/custom_error_snack_bar.dart';
import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> customLaunchUri(BuildContext context, String? uri) async {
  if (uri != null) {
    final Uri url = Uri.parse(uri);
    if (!await launchUrl(url)) {
      if (!context.mounted) return;
      customErrorSnackBar(context, "Cannot lunch $uri");
    }
  }
}
