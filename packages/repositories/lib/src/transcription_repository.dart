import 'package:core/core.dart';

abstract interface class TranscriptionRepository {
  Future<Result<String>> transcribe({required String audioPath});
}
