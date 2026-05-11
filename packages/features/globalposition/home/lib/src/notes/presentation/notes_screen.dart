import 'package:components/components.dart';
import 'package:flutter/widgets.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureScaffold(
      title: 'Notes',
      body: Center(child: Text('Notes feature base ready')),
    );
  }
}
