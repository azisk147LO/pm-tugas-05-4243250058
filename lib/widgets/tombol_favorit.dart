import 'package:material_ui/material_ui.dart';

/// Tombol favorit (ikon hati) yang menyimpan state "suka/tidak suka".
///
/// Ini adalah satu-satunya bagian Stateful di halaman menu,
/// sesuai aturan praktis: "jadikan bagian Stateful sekecil mungkin".
class TombolFavorit extends StatefulWidget {
  final String namaMenu;

  const TombolFavorit({super.key, required this.namaMenu});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false;

  void _ubah() {
    setState(() {
      _favorit = !_favorit;
    });
    // Tampilkan SnackBar saat status berubah (Spesifikasi 4)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _favorit
              ? '${widget.namaMenu} ditambahkan ke favorit'
              : '${widget.namaMenu} dihapus dari favorit',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _ubah,
      icon: Icon(
        _favorit ? Icons.favorite : Icons.favorite_border,
        color: _favorit
            ? Theme.of(context).colorScheme.error
            : Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      tooltip: _favorit ? 'Hapus dari favorit' : 'Tandai favorit',
    );
  }
}