import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/screens/project_form.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/project_list_screen.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), backgroundColor: AppColors.oldCopper),
      );
  }

  Future<void> _handleTap(BuildContext context) async {
    switch (item.name) {
      case "Lihat Proyek":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProjectListScreen()),
        );
        break;

      case "Tambah Proyek":
        // Route guard: minta login dulu kalau belum
        if (!await ensureLoggedIn(context)) return;
        if (!context.mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProjectFormPage()),
        );
        break;

      case "Tambah Pengalaman":
        if (!await ensureLoggedIn(context)) return;
        if (!context.mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ExperienceFormPage()),
        );
        break;

      case "Logout":
        final auth = context.read<AuthState>();
        if (!auth.isLoggedIn) {
          _showSnackBar(context, "Kamu belum login.");
          return;
        }
        await auth.logout();
        if (!context.mounted) return;
        _showSnackBar(context, "Kamu berhasil logout.");
        break;

      case "Lihat Pengalaman":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ExperienceListScreen()),
        );
        break;

      default:
        _showSnackBar(context, "Kamu telah menekan tombol ${item.name}!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () => _handleTap(context),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: item.textColor, size: 26.0),
                const SizedBox(height: 2),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: item.textColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
