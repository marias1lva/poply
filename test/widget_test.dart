import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poply/app.dart';
import 'package:poply/core/theme/app_colors.dart';
import 'package:poply/core/theme/poply_colors.dart';
import 'package:poply/core/theme/theme_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Abre o app como no celular, com um armazenamento "de mentira" que já
/// começa com [saved] dentro.
Future<SharedPreferences> pumpPoply(
  WidgetTester tester, {
  Map<String, Object> saved = const {},
  Brightness phoneBrightness = Brightness.light,
}) async {
  tester.platformDispatcher.platformBrightnessTestValue = phoneBrightness;
  addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(PoplyApp(themeController: ThemeController(prefs)));
  await tester.pumpAndSettle();
  return prefs;
}

/// Brilho (claro/escuro) do tema que está na tela agora.
Brightness currentBrightness(WidgetTester tester) =>
    Theme.of(tester.element(find.byType(Scaffold).last)).brightness;

void main() {
  testWidgets('abre no Início com a barra de 4 abas', (tester) async {
    await pumpPoply(tester);

    // A aba ativa mostra o nome; as outras só o ícone.
    expect(find.text('Início'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byIcon(Icons.confirmation_number_outlined), findsOneWidget);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
    expect(find.text('Cidade de Deus'), findsOneWidget);
  });

  testWidgets('tocar numa aba troca de tela', (tester) async {
    await pumpPoply(tester);

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    expect(find.text('Início'), findsNothing);
    expect(find.textContaining('Em breve: busca'), findsOneWidget);
  });

  testWidgets('Perfil → Ajustes → Escuro muda o tema e salva a escolha', (
    tester,
  ) async {
    final prefs = await pumpPoply(tester);
    expect(currentBrightness(tester), Brightness.light);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Ajustes'));
    await tester.pumpAndSettle();

    expect(find.text('Aparência'), findsOneWidget);

    await tester.tap(find.text('Escuro'));
    await tester.pumpAndSettle();

    expect(currentBrightness(tester), Brightness.dark);
    expect(prefs.getString(ThemeController.storageKey), 'dark');
  });

  testWidgets('abre com o tema que estava salvo', (tester) async {
    // O celular está no claro, mas a pessoa tinha escolhido "Escuro".
    await pumpPoply(
      tester,
      saved: {ThemeController.storageKey: 'dark'},
      phoneBrightness: Brightness.light,
    );

    expect(currentBrightness(tester), Brightness.dark);
    final colors = tester.element(find.text('Início')).poplyColors;
    expect(colors, same(AppColors.dark));
  });

  testWidgets('sem escolha salva, segue o tema do celular', (tester) async {
    await pumpPoply(tester, phoneBrightness: Brightness.dark);

    expect(currentBrightness(tester), Brightness.dark);
  });
}
