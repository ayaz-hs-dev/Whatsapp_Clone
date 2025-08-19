// // import 'dart:io';
// // import 'package:cached_network_image/cached_network_image.dart';
// // import 'package:flutter/material.dart';
// // import 'package:wapp/features/app/theme/style.dart';

// // Widget profileWidget({String? imageUrl, File? image}) {
// //   if (image == null) {
// //     if (imageUrl == null || imageUrl == "") {
// //       return Image.asset('assets/profile_default.png', fit: BoxFit.cover);
// //     } else {
// //       return CachedNetworkImage(
// //         imageUrl: imageUrl,
// //         fit: BoxFit.cover,
// //         progressIndicatorBuilder: (context, url, downloadProgress) {
// //           return const CircularProgressIndicator(color: tabColor);
// //         },
// //         errorWidget: (context, url, error) =>
// //             Image.asset('assets/profile_default.png', fit: BoxFit.cover),
// //       );
// //     }
// //   } else {
// //     return Image.file(image, fit: BoxFit.cover);
// //   }
// // }
// import 'dart:io';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:video_thumbnail/video_thumbnail.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:wapp/features/app/theme/style.dart';

// Widget profileWidget({String? imageUrl, File? image}) {
//   bool isVideoFile(String path) {
//     final ext = path.toLowerCase();
//     return ext.endsWith('.mp4') ||
//         ext.endsWith('.mov') ||
//         ext.endsWith('.avi') ||
//         ext.endsWith('.mkv');
//   }

//   // Local File
//   if (image != null) {
//     if (isVideoFile(image.path)) {
//       return FutureBuilder<String?>(
//         future: _generateVideoThumbnail(image.path),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(
//               child: CircularProgressIndicator(color: tabColor),
//             );
//           }
//           if (snapshot.hasData) {
//             return Image.file(File(snapshot.data!), fit: BoxFit.cover);
//           }
//           return Image.asset('assets/profile_default.png', fit: BoxFit.cover);
//         },
//       );
//     } else {
//       return Image.file(image, fit: BoxFit.cover);
//     }
//   }

//   // Network File
//   if (imageUrl != null && imageUrl.isNotEmpty) {
//     if (isVideoFile(imageUrl)) {
//       return FutureBuilder<String?>(
//         future: _generateVideoThumbnail(imageUrl),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(
//               child: CircularProgressIndicator(color: tabColor),
//             );
//           }
//           if (snapshot.hasData) {
//             return Image.file(File(snapshot.data!), fit: BoxFit.cover);
//           }
//           return Image.asset('assets/profile_default.png', fit: BoxFit.cover);
//         },
//       );
//     } else {
//       return CachedNetworkImage(
//         imageUrl: imageUrl,
//         fit: BoxFit.cover,
//         progressIndicatorBuilder: (context, url, downloadProgress) {
//           return const CircularProgressIndicator(color: tabColor);
//         },
//         errorWidget: (context, url, error) =>
//             Image.asset('assets/profile_default.png', fit: BoxFit.cover),
//       );
//     }
//   }

//   // Default
//   return Image.asset('assets/profile_default.png', fit: BoxFit.cover);
// }

// Future<String?> _generateVideoThumbnail(String videoPath) async {
//   final thumbPath = await VideoThumbnail.thumbnailFile(
//     video: videoPath,
//     thumbnailPath: (await getTemporaryDirectory()).path,
//     imageFormat: ImageFormat.JPEG,
//     maxWidth: 128,
//     quality: 50,
//   );
//   return thumbPath;
// }

import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wapp/features/app/theme/style.dart';

Widget profileWidget({String? imageUrl, File? image}) {
  bool isVideoFile(String path) {
    final ext = path.toLowerCase();
    return ext.endsWith('.mp4') ||
        ext.endsWith('.mov') ||
        ext.endsWith('.avi') ||
        ext.endsWith('.mkv');
  }

  // LOCAL FILE
  if (image != null) {
    if (isVideoFile(image.path)) {
      return _videoThumbnailWidget(image.path);
    } else {
      return Image.file(image, fit: BoxFit.cover);
    }
  }

  // NETWORK FILE
  if (imageUrl != null && imageUrl.isNotEmpty) {
    if (isVideoFile(imageUrl)) {
      return _videoThumbnailWidget(imageUrl);
    } else {
      return CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        progressIndicatorBuilder: (context, url, downloadProgress) {
          return const CircularProgressIndicator(color: tabColor);
        },
        errorWidget: (context, url, error) =>
            Image.asset('assets/profile_default.png', fit: BoxFit.cover),
      );
    }
  }

  // DEFAULT IMAGE
  return Image.asset('assets/profile_default.png', fit: BoxFit.cover);
}

Widget _videoThumbnailWidget(String pathOrUrl) {
  return FutureBuilder<String?>(
    future: _generateVideoThumbnail(pathOrUrl),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator(color: tabColor));
      }
      if (snapshot.hasData &&
          snapshot.data != null &&
          File(snapshot.data!).existsSync()) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.file(File(snapshot.data!), fit: BoxFit.cover),
            const Center(
              child: Icon(
                Icons.play_circle_fill,
                color: Colors.white,
                size: 40,
              ),
            ),
          ],
        );
      }
      return Image.asset('assets/profile_default.png', fit: BoxFit.cover);
    },
  );
}

Future<String?> _generateVideoThumbnail(String videoPath) async {
  try {
    final thumbPath = await VideoThumbnail.thumbnailFile(
      video: videoPath,
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: ImageFormat.JPEG,
      maxWidth: 128,
      quality: 50,
    );
    return thumbPath;
  } catch (e) {
    return null;
  }
}
