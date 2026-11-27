import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ordem_servicos/main.dart';

void main() {
  testWidgets('Renderiza tela inicial e navega para Ordem de Serviço',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('AUTOS'), findsOneWidget);
    expect(find.text('PAINEL INICIAL'), findsOneWidget);
    expect(find.text('Nova Ordem de Serviço'), findsOneWidget);

    // Navega para a tela de Ordem de Serviço pelo menu principal
    await tester.tap(find.text('Nova Ordem de Serviço'));
    await tester.pumpAndSettle();

    expect(find.text('DADOS DO CLIENTE'), findsOneWidget);
    expect(find.text('ORDEM DE SERVIÇO'), findsWidgets);

    // Adiciona um item ao tocar no botão +
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();

    expect(find.text('ITEM'), findsOneWidget);
  });
}
