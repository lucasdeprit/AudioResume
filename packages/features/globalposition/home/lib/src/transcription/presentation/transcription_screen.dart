import 'package:components/components.dart';
import 'package:flutter/widgets.dart';

class TranscriptionScreen extends StatelessWidget {
  const TranscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureScaffold(
      title: 'Transcription',
      body: Center(child: Text('Transcription feature base ready')),
    );
  }
}
