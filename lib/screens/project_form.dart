import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class ProjectFormPage extends StatefulWidget {
  const ProjectFormPage({super.key});

  @override
  State<ProjectFormPage> createState() => _ProjectFormPageState();
}

class _ProjectFormPageState extends State<ProjectFormPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;

  String _title = "";
  String _description = "";
  String _projectType = "web"; // default, harus salah satu key di bawah
  String _thumbnail = "";
  String _tag1 = "";
  String _tag2 = "";
  String _tag3 = "";
  String _tag4 = "";
  String _detailUrl = "";

  // PENTING: key = value choices di model Django (yang dikirim ke API),
  // value = label yang tampil di dropdown. Sesuaikan dengan models.py-mu!
  final Map<String, String> _projectTypes = const {
    'web': 'Web Development',
    'mobile': 'Mobile Development',
    'ml': 'Machine Learning',
    'data': 'Data Science',
    'other': 'Other',
  };

  String? _validateOptionalUrl(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final uri = Uri.tryParse(value.trim());
    if (uri == null || !uri.isAbsolute || !uri.hasAuthority) {
      return "URL tidak valid (contoh: https://example.com)";
    }
    return null;
  }

  Widget _field({
    required String label,
    String? hint,
    int maxLines = 1,
    required ValueChanged<String> onChanged,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint ?? label,
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }

  void _resetFields() {
    _formKey.currentState!.reset();
    setState(() {
      _title = "";
      _description = "";
      _projectType = _projectTypes.keys.first;
      _thumbnail = "";
      _tag1 = "";
      _tag2 = "";
      _tag3 = "";
      _tag4 = "";
      _detailUrl = "";
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!await ensureLoggedIn(context)) return;
    if (!mounted) return;

    final auth = context.read<AuthState>();
    final api = context.read<ApiClient>();
    final token = auth.token;
    if (token == null) return;

    final newProject = Project(
      title: _title.trim(),
      description: _description.trim(),
      projectType: _projectType,
      thumbnail: _thumbnail.trim(),
      tag1: _tag1.trim(),
      tag2: _tag2.trim(),
      tag3: _tag3.trim(),
      tag4: _tag4.trim(),
      detailUrl: _detailUrl.trim(),
    );

    setState(() {
      _isSubmitting = true;
    });

    try {
      await api.createProject(newProject, token: token);
      if (!mounted) return;
      await showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Proyek berhasil ditambahkan!'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Judul: ${newProject.title}'),
                Text('Deskripsi: ${newProject.description}'),
                Text('Tipe: ${_projectTypes[newProject.projectType]}'),
                if (newProject.tags.isNotEmpty)
                  Text('Tag: ${newProject.tags.join(', ')}'),
                if (newProject.detailUrl.isNotEmpty)
                  Text('Detail URL: ${newProject.detailUrl}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      );
      if (!mounted) return;
      _resetFields();
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.statusCode == 401) {
        // token tidak valid/kedaluwarsa: logout lalu minta login ulang
        await auth.logout();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sesi habis, silakan login ulang.')),
        );
        await ensureLoggedIn(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan (${e.statusCode})')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Add Project Form')),
        backgroundColor: AppColors.oldCopper,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Title ===
              _field(
                label: "Judul Proyek",
                onChanged: (v) => _title = v,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Judul proyek tidak boleh kosong!"
                    : null,
              ),

              // === Description ===
              _field(
                label: "Deskripsi Proyek",
                maxLines: 5,
                onChanged: (v) => _description = v,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Deskripsi proyek tidak boleh kosong!"
                    : null,
              ),

              // === Project Type ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Tipe Proyek",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  initialValue: _projectType,
                  items: _projectTypes.entries
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        ),
                      )
                      .toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _projectType = newValue!;
                    });
                  },
                ),
              ),

              // === Thumbnail URL ===
              _field(
                label: "Thumbnail URL (opsional)",
                hint: "https://example.com/gambar.png",
                onChanged: (v) => _thumbnail = v,
                validator: _validateOptionalUrl,
              ),

              // === Tags ===
              // Kalau tag1 wajib di model-mu, tambahkan validator not-empty.
              _field(label: "Tag 1", onChanged: (v) => _tag1 = v),
              _field(label: "Tag 2 (opsional)", onChanged: (v) => _tag2 = v),
              _field(label: "Tag 3 (opsional)", onChanged: (v) => _tag3 = v),
              _field(label: "Tag 4 (opsional)", onChanged: (v) => _tag4 = v),

              // === Detail URL ===
              _field(
                label: "Detail URL (opsional)",
                hint: "https://github.com/...",
                onChanged: (v) => _detailUrl = v,
                validator: _validateOptionalUrl,
              ),

              // === Tombol Simpan ===
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        AppColors.oldCopper,
                      ),
                    ),
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            "Save",
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
