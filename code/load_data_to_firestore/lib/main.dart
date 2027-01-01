import 'package:firebase_core/firebase_core.dart';
import 'package:load_data_to_firestore/firebase_options.dart';
import 'package:load_data_to_firestore/load_screen.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: LoadScreen());
  }
}
