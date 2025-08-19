import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:giphy_get/giphy_get.dart';
import 'package:wapp/features/app/theme/style.dart';

void toast(String message) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 2,
    backgroundColor: tabColor,
    textColor: whiteColor,
    fontSize: 16.0,
  );
}

Future<GiphyGif?> pickGIF(BuildContext context) async {
  GiphyGif? gif;
  try {
    gif = await GiphyGet.getGif(
      context: context,
      apiKey: 'KvAQRijbJ6rBXTASCSEWLCCBtt5CZj3s', // ✅ Replace with your key
      lang: GiphyLanguage.english,
      searchText: 'Search a GIF',
      randomID: 'user123',
    );
  } catch (e) {
    toast(e.toString());
  }

  return gif;
}
