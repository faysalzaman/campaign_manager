import 'package:campaign_manager/core/constants/constants.dart';

class AppImage {
  static String image(String? path, {String baseUrl = kCampaignManagerUrl}) {
    if (path == null) return '';

    print('Original image path: $path');

    String clean = path.trim();

    // replace backslashes with forward slashes (safe, no raw regex)
    clean = clean.replaceAll('\\', '/');

    // collapse multiple forward slashes into one
    clean = clean.replaceAll(RegExp(r'/+'), '/');

    // remove any leading slashes
    clean = clean.replaceFirst(RegExp(r'^/+'), '');

    print('Cleaned image path: $clean');

    return '$baseUrl/$clean';
  }
}
