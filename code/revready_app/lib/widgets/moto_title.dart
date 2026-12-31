import 'package:material_ui/material_ui.dart';

class MotoTitle extends StatelessWidget {
  const MotoTitle({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Text(name);
  }
}