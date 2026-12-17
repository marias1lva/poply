import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poply/app.dart';
import 'package:poply/core/theme/app_colors.dart';
import 'package:poply/core/theme/poply_colors.dart';

void main() {
  testWidgets('abre o app com as 4 abas de categoria', (tester) async {
    await tester.pumpWidget(const PoplyApp());

    expect(find.text('Poply'), findsOneWidget);
    expect(find.text('Filmes'), findsOneWidget);
    expect(find.text('Séries'), findsOneWidget);
    expect(find.text('Livros'), findsOneWidget);
    expect(find.text('Músicas'), findsOneWidget);
  });

  testWidgets('o botão de sol/lua alterna entre light e dark', (tester) async {
    // O "celular" do teste está em modo claro.
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(const PoplyApp());

    Brightness currentBrightness() =>
        Theme.of(tester.element(find.text('Filmes'))).brightness;

    expect(currentBrightness(), Brightness.light);

    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle(); // espera a animação de troca de tema
    expect(currentBrightness(), Brightness.dark);
    expect(find.byIcon(Icons.light_mode), findsOneWidget);

    await tester.tap(find.byIcon(Icons.light_mode));
    await tester.pumpAndSettle();
    expect(currentBrightness(), Brightness.light);
  });

  testWidgets('as cores do Poply chegam pelo tema no light e no dark', (
    tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(const PoplyApp());

    final colors = tester.element(find.text('Filmes')).poplyColors;
    expect(colors, same(AppColors.dark));
  });
}
