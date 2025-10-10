// lib/utils/launch_helper.dart
import 'package:url_launcher/url_launcher.dart';

void launchUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    launchUrl("$uri");
  } else {
    throw 'Could not launch $url';
  }
}
