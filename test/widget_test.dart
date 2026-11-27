import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ordem_servicos/main.dart';

void main() {
  testWidgets('Renderiza tela principal da Ordem de Serviço',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('AUTOS'), findsOneWidget);
    expect(find.text('DADOS DO CLIENTE'), findsOneWidget);
    expect(find.text('ORDEM DE SERVIÇO'), findsWidgets);

    // Adiciona um item ao tocar no botão +
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();

    expect(find.text('ITEM'), findsOneWidget);
  });
}
