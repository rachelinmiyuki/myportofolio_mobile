import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/models/project.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({required this.project, super.key});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(project.title),
        backgroundColor: AppColors.oldCopper,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar hanya ditampilkan kalau URL-nya tidak kosong
            if (project.thumbnail.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  project.thumbnail,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              project.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            if (project.projectTypeDisplay.isNotEmpty)
              Chip(label: Text(project.projectTypeDisplay)),
            const SizedBox(height: 16),
            Text(project.description),
            if (project.tags.isNotEmpty) ...[
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: project.tags
                    .map((t) => Chip(label: Text(t)))
                    .toList(),
              ),
            ],
            if (project.detailUrl.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Detail: ${project.detailUrl}'),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  project.isStarred ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                ),
                const SizedBox(width: 4),
                Text('${project.starCount}'),
              ],
            ),
            if (project.starredByNames.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Di-star oleh: ${project.starredByNames}'),
            ],
          ],
        ),
      ),
    );
  }
}
