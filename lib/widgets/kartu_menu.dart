import 'package:material_ui/material_ui.dart';
import '../models/menu.dart';
import 'tombol_favorit.dart';

/// Kartu tampilan satu menu. StatelessWidget karena tampilannya
/// hanya bergantung pada parameter [menu] dari luar.
class KartuMenu extends StatelessWidget {
  final Menu menu;

  const KartuMenu({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: skema.primaryContainer,
          child: Text(
            menu.nama.isNotEmpty ? menu.nama[0].toUpperCase() : '?',
            style: teks.titleMedium?.copyWith(color: skema.onPrimaryContainer),
          ),
        ),
        title: Text(menu.nama, style: teks.titleMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(menu.hargaRupiah, style: teks.bodyMedium),
            const SizedBox(height: 4),
            // Chip kategori (Spesifikasi 3 & 5: komponen Material 3)
            Chip(
              label: Text(menu.kategori),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ],
        ),
        trailing: TombolFavorit(namaMenu: menu.nama),
      ),
    );
  }
}