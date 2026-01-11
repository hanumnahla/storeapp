import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storeapp/main.dart';

void main() {
  testWidgets('Splash screen tampil lalu ke halaman login', (
    WidgetTester tester,
  ) async {
    // Build app
    await tester.pumpWidget(const WarungSamiLarisApp());

    // Cek logo di splash screen
    expect(find.byType(Image), findsOneWidget);

    // Tunggu animasi / delay splash
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Pastikan masuk ke halaman login
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Belum punya akun?'), findsOneWidget);
    expect(find.text('Daftar'), findsOneWidget);
  });

  testWidgets('Navigasi dari Login ke Daftar', (WidgetTester tester) async {
    await tester.pumpWidget(const WarungSamiLarisApp());

    // Tunggu splash selesai
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Tap teks "Daftar"
    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();

    // Verifikasi halaman daftar
    expect(find.text('Daftar Akun'), findsOneWidget);
    expect(find.text('Sudah punya akun?'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Konfirmasi Kata Sandi'), findsOneWidget);
  });

  testWidgets('Komponen penting ada di halaman login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WarungSamiLarisApp());

    // Tunggu splash selesai
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Cek komponen login
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Ingat Saya'), findsOneWidget);
    expect(find.text('Lupa Kata Sandi?'), findsOneWidget);
    expect(find.text('Atau lanjutkan dengan'), findsOneWidget);

    // Social login
    expect(find.text('Facebook'), findsOneWidget);
    expect(find.text('Google'), findsOneWidget);
  });
}
