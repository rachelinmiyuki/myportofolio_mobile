import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final e = experience;
    return Scaffold(
      appBar: AppBar(
        title: Text(e.title),
        backgroundColor: AppColors.oldCopper,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (e.thumbnail.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  e.thumbnail,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(e.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                Chip(label: Text(e.categoryDisplay)),
                Chip(label: Text(e.isOngoing ? 'Berlangsung' : 'Selesai')),
              ],
            ),
            const SizedBox(height: 16),
            Text('Periode: ${e.periodLabel}'),
            const SizedBox(height: 16),
            Text(e.description),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  e.isStarred ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                ),
                const SizedBox(width: 4),
                Text('${e.starCount}'),
              ],
            ),
            if (e.starredByNames.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Di-star oleh: ${e.starredByNames}'),
            ],
          ],
        ),
      ),
    );
  }
}
