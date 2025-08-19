import 'dart:io' as io;

import 'package:appwrite/appwrite.dart';
import 'package:wapp/features/app/const/app_const.dart';

class StorageProviderRemoteDataSource {
  static final Client _client = Client()
    ..setEndpoint('https://cloud.appwrite.io/v1')
    ..setProject('6891cf000030d35e8817');

  static final Storage _storage = Storage(_client);
  static const String bucketId = '6891da3200318d9dc2d3';

  static Future<String> uploadProfileImage({
    required io.File file,
    Function(bool isUploading)? onComplete,
    String? previousFileId, // ← Pass this when updating image
  }) async {
    onComplete?.call(true);

    // Delete old image if file ID is available
    if (previousFileId != null && previousFileId.isNotEmpty) {
      try {
        await _storage.deleteFile(bucketId: bucketId, fileId: previousFileId);
      } catch (e) {
        toast('Error deleting old image: $e');
      }
    }

    // Upload new image
    final fileId = DateTime.now().millisecondsSinceEpoch.toString();

    final result = await _storage.createFile(
      bucketId: bucketId,
      fileId: fileId,
      file: InputFile.fromPath(path: file.path),
    );

    final imageUrl =
        'https://cloud.appwrite.io/v1/storage/buckets/$bucketId/files/${result.$id}/view?project=6891cf000030d35e8817';

    onComplete?.call(false);

    // ⚠️ Make sure to store result.$id (fileId) and imageUrl in Firebase for future
    return imageUrl;
  }

  static Future<String> uploadStatus({
    required io.File file,
    Function(bool isUploading)? onComplete,
  }) async {
    onComplete?.call(true);

    final fileId = DateTime.now().millisecondsSinceEpoch.toString();

    final result = await _storage.createFile(
      bucketId: bucketId,
      fileId: fileId,
      file: InputFile.fromPath(path: file.path),
    );

    final imageUrl =
        'https://cloud.appwrite.io/v1/storage/buckets/$bucketId/files/${result.$id}/view?project=6891cf000030d35e8817';

    onComplete?.call(false);
    return imageUrl;
  }

  static Future<List<String>> uploadStatuses({
    required List<io.File> files,
    Function(bool isUploading)? onComplete,
  }) async {
    onComplete?.call(true);

    List<String> imageUrls = [];

    for (int i = 0; i < files.length; i++) {
      final fileId = '${DateTime.now().millisecondsSinceEpoch}_${i + 1}';

      final result = await _storage.createFile(
        bucketId: bucketId,
        fileId: fileId,
        file: InputFile.fromPath(path: files[i].path),
      );

      final imageUrl =
          'https://cloud.appwrite.io/v1/storage/buckets/$bucketId/files/${result.$id}/view?project=6891cf000030d35e8817';

      imageUrls.add(imageUrl);
    }

    onComplete?.call(false);
    return imageUrls;
  }

  static Future<String> uploadMessageFile({
    required io.File file,
    Function(bool isUploading)? onComplete,
    String? uid,
    String? otherUid,
    String? type,
  }) async {
    onComplete?.call(true);

    if (!await file.exists()) {
      onComplete?.call(false);
      throw Exception("File does not exist");
    }

    final length = await file.length();
    if (length == 0) {
      onComplete?.call(false);
      throw Exception("Cannot upload empty file");
    }

    try {
      final result = await _storage.createFile(
        bucketId: bucketId,
        fileId: ID.unique(),
        file: InputFile.fromPath(path: file.path),
      );

      final fileUrl =
          'https://cloud.appwrite.io/v1/storage/buckets/$bucketId/files/${result.$id}/view?project=6891cf000030d35e8817';

      onComplete?.call(false);
      return fileUrl;
    } catch (e) {
      onComplete?.call(false);
      rethrow;
    }
  }

  // static Future<String> uploadMessageFile({
  //   required io.File file,
  //   Function(bool isUploading)? onComplete,
  //   String? uid,
  //   String? otherUid,
  //   String? type,
  // }) async {
  //   onComplete?.call(true);

  //   final result = await _storage.createFile(
  //     bucketId: bucketId,
  //     fileId: ID.unique(),
  //     file: InputFile.fromPath(path: file.path),
  //   );

  //   final imageUrl =
  //       'https://cloud.appwrite.io/v1/storage/buckets/$bucketId/files/${result.$id}/view?project=6891cf000030d35e8817';

  //   onComplete?.call(false);
  //   return imageUrl;
  // }
}
