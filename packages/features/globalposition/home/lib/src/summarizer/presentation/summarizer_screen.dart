import 'package:components/components.dart';
import 'package:flutter/widgets.dart';

class SummarizerScreen extends StatelessWidget {
  const SummarizerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureScaffold(
      title: 'Summarizer',
      body: Center(child: Text('Summarizer feature base ready')),
    );
  }
}
