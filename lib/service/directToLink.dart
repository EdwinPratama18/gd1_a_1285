import 'package:url_launcher/url_launcher.dart';

class Direct {
  static Future<void> launchURL(String urlPass) async {
    Uri url = Uri.parse(urlPass);

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $urlPass';
    }
  }
}
