import 'package:load_data_to_firestore/data/bikes.dart';
import 'package:load_data_to_firestore/load_service.dart';
import 'package:material_ui/material_ui.dart';

const double kSpacing = 16;

class LoadScreen extends StatefulWidget {
  const LoadScreen({super.key});

  @override
  State<LoadScreen> createState() => _LoadScreenState();
}

class _LoadScreenState extends State<LoadScreen> {
  String _message = 'Ready';
  bool _isLoading = false;

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _message = 'Loading...';
    });

    String message;
    try {
      await LoadService().loadBikes();
      message = '${kBikes.length} bikes loaded';
    } on Exception catch (error) {
      message = 'Error: $error';
    }

    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _message = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_message, textAlign: TextAlign.center),
            const SizedBox(height: kSpacing),
            FilledButton(
              onPressed: _isLoading ? null : _load,
              child: const Text('Load bikes'),
            ),
          ],
        ),
      ),
    );
  }
}
