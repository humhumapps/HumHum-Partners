import 'dart:typed_data';

import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http_parser/http_parser.dart';
import 'package:humhum_partner/misc/delegated_multipart_file.dart';
import 'package:path/path.dart' as path;

class CompressedImageMultipartFile extends DelegatedMultipartFile {
  final String keyName;
  final String filePath;
  final int quality;

  CompressedImageMultipartFile(
      {required this.keyName, required this.filePath, this.quality = 80});

  @override
  String getKeyName() => keyName;

  @override
  Future<MultipartFileRecreatable> getMultipartFile() async {
    String extension = path.extension(filePath);

    if (extension.isEmpty) extension = "*";

    final Uint8List? imageBytes =
        await FlutterImageCompress.compressWithFile(filePath, quality: quality);

    final stream = Stream.value(
      List<int>.from(imageBytes!),
    );

    return MultipartFileRecreatable(
        stream, imageBytes!.length, path.basename(filePath), filePath,
        contentType: MediaType.parse("image/$extension"));
  }
}
