import 'package:material_ui/material_ui.dart';
import 'package:revready_app/models/finder_answers.dart';
import 'package:revready_app/styles/finder_labels.dart';

// The drawing of a bike type
class StyleImage extends StatelessWidget {
  const StyleImage({super.key, required this.type, required this.width});

  final String type;
  final double width;

  @override
  Widget build(BuildContext context) {
    final style = styleOfType(type) ?? BikeStyle.roadster;
    return Image.asset(styleImage(style), width: width);
  }
}
