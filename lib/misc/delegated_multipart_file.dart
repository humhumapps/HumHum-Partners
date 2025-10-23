import 'package:dio_smart_retry/dio_smart_retry.dart';

abstract class DelegatedMultipartFile {
  String getKeyName();

  Future<MultipartFileRecreatable> getMultipartFile();
}
