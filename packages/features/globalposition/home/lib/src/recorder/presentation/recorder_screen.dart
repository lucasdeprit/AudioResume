import 'package:components/components.dart';
import 'package:flutter/widgets.dart';

class RecorderScreen extends StatelessWidget {
  const RecorderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureScaffold(
      title: 'Recorder',
      body: Center(child: Text('Recorder feature base ready')),
    );
  }
}
