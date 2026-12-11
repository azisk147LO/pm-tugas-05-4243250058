import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_05_4243250058/widgets/tombol_favorit.dart';

void main() {
  testWidgets('TombolFavorit berubah ikon dan menampilkan SnackBar saat ditekan', 
      (WidgetTester tester) async {
    
    // 1. Bangun widget dengan MaterialApp ancestor (wajib untuk ScaffoldMessenger/SnackBar)
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: TombolFavorit(namaMenu: 'Bika Ambon'),
        ),
      ),
    );

    // 2. Verifikasi kondisi awal: ikon hati kosong (border)
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    // 3. Tekan tombol
    await tester.tap(find.byType(TombolFavorit));
    await tester.pump(); // Memicu rebuild setelah setState()

    // 4. Verifikasi kondisi setelah ditekan: ikon berubah jadi hati penuh
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);

    // 5. Verifikasi SnackBar muncul
    expect(find.text('Bika Ambon ditambahkan ke favorit'), findsOneWidget);
  });
}