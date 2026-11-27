import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/params/params.dart';
import '../../../core/utils/formatters.dart';
import '../../domain/entities/item_entity.dart';
import '../../domain/usecases/share_document/share_nf_usecase.dart';

class NfController extends ChangeNotifier {
  final itens = <ItemEntity>[];

  String totalNF = '';

  final TextEditingController name = TextEditingController();
  final TextEditingController contact = TextEditingController();
  final TextEditingController placa = TextEditingController();
  final TextEditingController veiculo = TextEditingController();
  final TextEditingController km = TextEditingController();

  final ShareDocumentUsecase shareDocumentUsecase;

  NfController(this.shareDocumentUsecase);

  Future<void> addItem() async {
    itens.add(
      ItemEntity(
        id: Random().nextInt(2424242424),
        qtd: TextEditingController(text: '1'),
        description: TextEditingController(),
        onDelete: () {},
        price: TextEditingController(text: 'R\$ 0,00'),
      ),
    );
    notifyListeners();
  }

  double _parsePrice(String text) {
    return double.tryParse(
          text
              .replaceAll('R\$', '')
              .replaceAll(' ', '')
              .replaceAll('.', '')
              .replaceAll(',', '.'),
        ) ??
        0.0;
  }

  double _itemSubtotal(ItemEntity item) {
    final qtd = int.tryParse(item.qtd.text.isEmpty ? '0' : item.qtd.text) ?? 0;
    return qtd * _parsePrice(item.price.text);
  }

  String totalItemPrice(ItemEntity item) {
    return formatter.format(_itemSubtotal(item));
  }

  Future<void> gettotalNF(List<ItemEntity> items) async {
    double value = 0.0;
    for (var item in items) {
      value += _itemSubtotal(item);
    }
    totalNF = formatter.format(value);
    notifyListeners();
  }

  Future<void> notfyListners() async {
    notifyListeners();
  }

  Future<void> delete(int id) async {
    itens.removeWhere((element) => element.id == id);
    await gettotalNF(itens);
  }

  Future<void> clearAll() async {
    name.clear();
    contact.clear();
    placa.clear();
    veiculo.clear();
    km.clear();
    itens.clear();
    totalNF = '';
    notifyListeners();
  }

  Future<void> exportextPDF() async {
    final pdf = pw.Document();

    final logo = pw.MemoryImage(await _readImageData('logo.png'));

    final textStyle = pw.TextStyle(
      fontSize: 14,
      fontWeight: pw.FontWeight.bold,
    );

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) => [
          pw.Column(children: [
            pw.Image(logo),
            pw.SizedBox(height: 10),
            pw.Container(
              padding: const pw.EdgeInsets.all(5),
              decoration: pw.BoxDecoration(border: pw.Border.all()),
              child: pw.Center(
                child: pw.Text(
                  'ORDEM DE SERVIÇO',
                  style: pw.TextStyle(
                    fontSize: 23,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Container(
              decoration: pw.BoxDecoration(border: pw.Border.all()),
              padding: const pw.EdgeInsets.all(10),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('Nome: ${name.text}', style: textStyle),
                  pw.SizedBox(height: 10),
                  pw.Text('Contato: ${contact.text}', style: textStyle),
                  pw.SizedBox(height: 10),
                  pw.Row(
                    children: [
                      pw.Text('Veículo: ${veiculo.text}', style: textStyle),
                      pw.SizedBox(width: 10),
                      pw.Text('Placa: ${placa.text}', style: textStyle),
                      pw.SizedBox(width: 10),
                      pw.Text('KM: ${km.text}', style: textStyle),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 10),
            pw.ListView.builder(
              itemCount: itens.length,
              itemBuilder: (context, index) {
                final item = itens[index];
                return pw.Column(children: [
                  if (index == 0)
                    pw.Column(children: [
                      pw.Container(
                        width: double.infinity,
                        height: 2,
                        color: PdfColors.indigo900,
                      ),
                      pw.SizedBox(height: 10),
                    ]),
                  if (index == 0)
                    pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          _headerCell('Qtd', 50, textStyle),
                          _headerCell('Descrição', 275, textStyle),
                          pw.Row(children: [
                            _headerCell('Preço Unit.', 77.5, textStyle),
                            _headerCell('Preço Total', 77.5, textStyle),
                          ]),
                        ]),
                  pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        _dataCell(item.qtd.text, 50, textStyle),
                        _dataCell(item.description.text, 275, textStyle),
                        pw.Row(children: [
                          _dataCell(
                            formatter.format(
                              double.tryParse(
                                    item.price.text
                                        .replaceAll('R\$', '')
                                        .replaceAll(' ', '')
                                        .replaceAll('.', '')
                                        .replaceAll(',', '.'),
                                  ) ??
                                  0.0,
                            ),
                            77.5,
                            textStyle,
                          ),
                          _dataCell(totalItemPrice(item), 77.5, textStyle),
                        ]),
                      ]),
                  if (index == itens.length - 1)
                    pw.Column(children: [
                      pw.SizedBox(height: 10),
                      pw.Container(
                        alignment: pw.Alignment.centerRight,
                        padding:
                            const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        decoration: const pw.BoxDecoration(
                          color: PdfColors.indigo900,
                        ),
                        child: pw.Text(
                          'TOTAL: $totalNF',
                          style: pw.TextStyle(
                            fontSize: 18,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.white,
                          ),
                        ),
                      ),
                    ]),
                ]);
              },
            ),
          ]),
        ],
      ),
    );

    final bytes = await pdf.save();
    final output = await getTemporaryDirectory();
    final file = await File(
            '${output.path}/os-autos-${Random().nextInt(2424242424)}.pdf')
        .writeAsBytes(bytes);

    await shareDocumentUsecase.call(
      ShareDocumentParam(
        filesPath: {file.path},
        message: veiculo.text,
      ),
    );
  }

  pw.Widget _headerCell(String text, double width, pw.TextStyle style) {
    return pw.Container(
      width: width,
      padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(),
        color: PdfColors.indigo50,
      ),
      child: pw.Center(child: pw.Text(text, style: style)),
    );
  }

  pw.Widget _dataCell(String text, double width, pw.TextStyle style) {
    return pw.Container(
      width: width,
      padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: pw.BoxDecoration(border: pw.Border.all()),
      child: pw.Center(child: pw.Text(text, style: style)),
    );
  }

  Future<Uint8List> _readImageData(String name) async {
    final data = await rootBundle.load('assets/images/$name');
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }
}
