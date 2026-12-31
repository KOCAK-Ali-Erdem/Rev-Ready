import 'package:material_ui/material_ui.dart';
import 'package:revready_app/screens/finder_screen.dart';
import 'package:revready_app/screens/garage_screen.dart';
import 'package:revready_app/screens/profile_screen.dart';
import 'package:revready_app/widgets/app_nav_bar.dart';
import 'package:revready_app/widgets/app_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 1; // garage first

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      child: Column(
        children: [
          Expanded(
            // Keeps the state of each tab
            child: IndexedStack(
              index: _selectedIndex,
              children: [
                const FinderScreen(),
                GarageScreen(
                  onFindBike: () => setState(() => _selectedIndex = 0),
                ),
                const ProfileScreen(),
              ],
            ),
          ),
          AppNavBar(
            selectedIndex: _selectedIndex,
            onSelected: (index) {
              setState(() => _selectedIndex = index);
            },
          ),
        ],
      ),
    );
  }
}
