// lib/core/utils/helpers/file_helper.dart
import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:flutter/foundation.dart';

class FileHelper {
  FileHelper._();

  // File size formatting
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
    }
  }

  // File extension validation
  static bool isValidExtension(
    String fileName,
    List<String> allowedExtensions,
  ) {
    final extension = path.extension(fileName).toLowerCase();
    return allowedExtensions.any(
      (ext) => extension == '.$ext' || extension == ext,
    );
  }

  // Get file extension
  static String getFileExtension(String fileName) {
    return path.extension(fileName).toLowerCase().replaceFirst('.', '');
  }

  // Get file name without extension
  static String getFileNameWithoutExtension(String fileName) {
    return path.basenameWithoutExtension(fileName);
  }

  // Audio file validation
  static bool isAudioFile(String fileName) {
    const audioExtensions = ['mp3', 'wav', 'm4a', 'aac', 'ogg', 'flac', 'wma'];
    return isValidExtension(fileName, audioExtensions);
  }

  // Image file validation
  static bool isImageFile(String fileName) {
    const imageExtensions = ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'svg', 'webp'];
    return isValidExtension(fileName, imageExtensions);
  }

  // Video file validation
  static bool isVideoFile(String fileName) {
    const videoExtensions = ['mp4', 'avi', 'mov', 'wmv', 'flv', 'webm', 'mkv'];
    return isValidExtension(fileName, videoExtensions);
  }

  // Document file validation
  static bool isDocumentFile(String fileName) {
    const documentExtensions = ['pdf', 'doc', 'docx', 'txt', 'rtf', 'odt'];
    return isValidExtension(fileName, documentExtensions);
  }

  // MIME type detection
  static String getMimeType(String fileName) {
    final extension = getFileExtension(fileName);

    switch (extension) {
      // Audio
      case 'mp3':
        return 'audio/mpeg';
      case 'wav':
        return 'audio/wav';
      case 'm4a':
        return 'audio/m4a';
      case 'aac':
        return 'audio/aac';
      case 'ogg':
        return 'audio/ogg';
      case 'flac':
        return 'audio/flac';

      // Images
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'svg':
        return 'image/svg+xml';
      case 'webp':
        return 'image/webp';

      // Videos
      case 'mp4':
        return 'video/mp4';
      case 'avi':
        return 'video/x-msvideo';
      case 'mov':
        return 'video/quicktime';
      case 'webm':
        return 'video/webm';

      // Documents
      case 'pdf':
        return 'application/pdf';
      case 'doc':
        return 'application/msword';
      case 'docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      case 'txt':
        return 'text/plain';

      default:
        return 'application/octet-stream';
    }
  }

  // Create temporary file (for non-web platforms)
  static Future<File?> createTempFile(String fileName, Uint8List data) async {
    if (kIsWeb) return null;

    try {
      final tempDir = Directory.systemTemp;
      final file = File(path.join(tempDir.path, fileName));
      await file.writeAsBytes(data);
      return file;
    } catch (e) {
      debugPrint('Error creating temp file: $e');
      return null;
    }
  }

  // Delete file safely
  static Future<bool> deleteFile(String filePath) async {
    if (kIsWeb) return false;

    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
    } catch (e) {
      debugPrint('Error deleting file: $e');
    }
    return false;
  }

  // Check if file exists
  static Future<bool> fileExists(String filePath) async {
    if (kIsWeb) return false;

    try {
      final file = File(filePath);
      return await file.exists();
    } catch (e) {
      debugPrint('Error checking file existence: $e');
      return false;
    }
  }

  // Get file size
  static Future<int?> getFileSize(String filePath) async {
    if (kIsWeb) return null;

    try {
      final file = File(filePath);
      if (await file.exists()) {
        final stat = await file.stat();
        return stat.size;
      }
    } catch (e) {
      debugPrint('Error getting file size: $e');
    }
    return null;
  }
}
