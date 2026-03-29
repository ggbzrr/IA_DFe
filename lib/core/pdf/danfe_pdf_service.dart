import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../data/database/app_database.dart';

/// Serviço para geração do DANFE da NFCe em formato PDF (layout de cupom).
class DanfePdfService {
  /// Gera o PDF do DANFE da NFCe.
  static Future<Uint8List> gerarDanfe({
    required Empresa empresa,
    required Nfce nfce,
    required List<ItensNfceData> itens,
    required List<Pagamento> pagamentos,
    String? qrCodeData,
  }) async {
    final pdf = pw.Document();

    // Largura padrão 80mm (~226 pontos)
    const pageWidth = 226.0;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat(pageWidth, double.infinity,
            marginAll: 5),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Cabeçalho
              _buildHeader(empresa, nfce),
              pw.Divider(thickness: 0.5),

              // Itens
              _buildItens(itens),
              pw.Divider(thickness: 0.5),

              // Totais
              _buildTotais(nfce),
              pw.Divider(thickness: 0.5),

              // Pagamentos
              _buildPagamentos(pagamentos, nfce),
              pw.Divider(thickness: 0.5),

              // Informações da NFCe
              _buildInfoNfce(nfce),

              // QR Code
              if (qrCodeData != null) ...[
                pw.SizedBox(height: 5),
                _buildQrCode(qrCodeData),
              ],

              pw.Divider(thickness: 0.5),

              // Rodapé
              _buildFooter(nfce),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  static pw.Widget _buildHeader(Empresa empresa, Nfce nfce) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Text(
          empresa.nomeFantasia ?? empresa.razaoSocial,
          style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
          textAlign: pw.TextAlign.center,
        ),
        pw.Text(
          'CNPJ: ${_formatCnpj(empresa.cnpj)}',
          style: const pw.TextStyle(fontSize: 7),
        ),
        if (empresa.logradouro != null)
          pw.Text(
            '${empresa.logradouro}, ${empresa.numero ?? "S/N"} - ${empresa.bairro ?? ""}',
            style: const pw.TextStyle(fontSize: 7),
            textAlign: pw.TextAlign.center,
          ),
        pw.Text(
          '${empresa.municipio ?? ""} - ${empresa.uf}',
          style: const pw.TextStyle(fontSize: 7),
        ),
        pw.SizedBox(height: 3),
        pw.Text(
          'DANFE NFC-e - Documento Auxiliar',
          style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold),
          textAlign: pw.TextAlign.center,
        ),
        pw.Text(
          'da Nota Fiscal de Consumidor Eletrônica',
          style: const pw.TextStyle(fontSize: 7),
          textAlign: pw.TextAlign.center,
        ),
        if (nfce.ambiente == 2)
          pw.Container(
            padding: const pw.EdgeInsets.all(2),
            decoration: pw.BoxDecoration(border: pw.Border.all()),
            child: pw.Text(
              'EMITIDA EM AMBIENTE DE HOMOLOGAÇÃO - SEM VALOR FISCAL',
              style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
              textAlign: pw.TextAlign.center,
            ),
          ),
      ],
    );
  }

  static pw.Widget _buildItens(List<ItensNfceData> itens) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          children: [
            pw.Expanded(flex: 1, child: pw.Text('#', style: pw.TextStyle(fontSize: 6, fontWeight: pw.FontWeight.bold))),
            pw.Expanded(flex: 1, child: pw.Text('Cód', style: pw.TextStyle(fontSize: 6, fontWeight: pw.FontWeight.bold))),
            pw.Expanded(flex: 3, child: pw.Text('Descrição', style: pw.TextStyle(fontSize: 6, fontWeight: pw.FontWeight.bold))),
            pw.Expanded(flex: 1, child: pw.Text('Qtd', style: pw.TextStyle(fontSize: 6, fontWeight: pw.FontWeight.bold), textAlign: pw.TextAlign.right)),
            pw.Expanded(flex: 1, child: pw.Text('Vlr Un', style: pw.TextStyle(fontSize: 6, fontWeight: pw.FontWeight.bold), textAlign: pw.TextAlign.right)),
            pw.Expanded(flex: 1, child: pw.Text('Total', style: pw.TextStyle(fontSize: 6, fontWeight: pw.FontWeight.bold), textAlign: pw.TextAlign.right)),
          ],
        ),
        pw.Divider(thickness: 0.3),
        ...itens.map((item) => pw.Padding(
              padding: const pw.EdgeInsets.symmetric(vertical: 1),
              child: pw.Row(
                children: [
                  pw.Expanded(flex: 1, child: pw.Text('${item.numeroItem}', style: const pw.TextStyle(fontSize: 6))),
                  pw.Expanded(flex: 1, child: pw.Text('${item.produtoId}', style: const pw.TextStyle(fontSize: 6))),
                  pw.Expanded(flex: 3, child: pw.Text(item.descricao, style: const pw.TextStyle(fontSize: 6))),
                  pw.Expanded(flex: 1, child: pw.Text(_formatQtd(item.quantidade), style: const pw.TextStyle(fontSize: 6), textAlign: pw.TextAlign.right)),
                  pw.Expanded(flex: 1, child: pw.Text(_formatMoeda(item.valorUnitario), style: const pw.TextStyle(fontSize: 6), textAlign: pw.TextAlign.right)),
                  pw.Expanded(flex: 1, child: pw.Text(_formatMoeda(item.valorTotal), style: const pw.TextStyle(fontSize: 6), textAlign: pw.TextAlign.right)),
                ],
              ),
            )),
      ],
    );
  }

  static pw.Widget _buildTotais(Nfce nfce) {
    return pw.Column(
      children: [
        _buildLinhaTotal('Subtotal', nfce.valorProdutos),
        if (nfce.valorDesconto > 0)
          _buildLinhaTotal('Desconto', -nfce.valorDesconto),
        if (nfce.valorFrete > 0)
          _buildLinhaTotal('Frete', nfce.valorFrete),
        if (nfce.valorOutros > 0)
          _buildLinhaTotal('Outras despesas', nfce.valorOutros),
        pw.SizedBox(height: 2),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text('TOTAL', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
            pw.Text('R\$ ${_formatMoeda(nfce.valorTotal)}',
                style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  static pw.Widget _buildLinhaTotal(String label, double valor) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(label, style: const pw.TextStyle(fontSize: 7)),
        pw.Text('R\$ ${_formatMoeda(valor)}', style: const pw.TextStyle(fontSize: 7)),
      ],
    );
  }

  static pw.Widget _buildPagamentos(List<Pagamento> pagamentos, Nfce nfce) {
    final formas = {
      '01': 'Dinheiro', '02': 'Cheque', '03': 'Cartão Crédito',
      '04': 'Cartão Débito', '05': 'Crédito Loja', '17': 'PIX',
      '99': 'Outros',
    };

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('FORMA DE PAGAMENTO',
            style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold)),
        ...pagamentos.map((p) => pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(formas[p.tipo] ?? p.tipo, style: const pw.TextStyle(fontSize: 7)),
                pw.Text('R\$ ${_formatMoeda(p.valor)}', style: const pw.TextStyle(fontSize: 7)),
              ],
            )),
        if (nfce.valorTroco > 0) ...[
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Troco', style: const pw.TextStyle(fontSize: 7)),
              pw.Text('R\$ ${_formatMoeda(nfce.valorTroco)}', style: const pw.TextStyle(fontSize: 7)),
            ],
          ),
        ],
      ],
    );
  }

  static pw.Widget _buildInfoNfce(Nfce nfce) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Text(
          'NFC-e nº ${nfce.numero} Série ${nfce.serie}',
          style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(
          'Emissão: ${_formatData(nfce.dataEmissao)}',
          style: const pw.TextStyle(fontSize: 7),
        ),
        if (nfce.chaveAcesso != null)
          pw.Text(
            'Chave: ${nfce.chaveAcesso}',
            style: const pw.TextStyle(fontSize: 6),
          ),
        if (nfce.protocolo != null)
          pw.Text(
            'Protocolo: ${nfce.protocolo}',
            style: const pw.TextStyle(fontSize: 6),
          ),
        if (nfce.destCpfCnpj != null && nfce.destCpfCnpj!.isNotEmpty)
          pw.Text(
            'Consumidor CPF/CNPJ: ${nfce.destCpfCnpj}',
            style: const pw.TextStyle(fontSize: 7),
          )
        else
          pw.Text(
            'CONSUMIDOR NÃO IDENTIFICADO',
            style: const pw.TextStyle(fontSize: 7),
          ),
      ],
    );
  }

  static pw.Widget _buildQrCode(String qrCodeData) {
    return pw.Center(
      child: pw.BarcodeWidget(
        barcode: pw.Barcode.qrCode(),
        data: qrCodeData,
        width: 120,
        height: 120,
      ),
    );
  }

  static pw.Widget _buildFooter(Nfce nfce) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        if (nfce.valorTotalTributos > 0)
          pw.Text(
            'Tributos Totais Incidentes (Lei Federal 12.741/2012): '
            'R\$ ${_formatMoeda(nfce.valorTotalTributos)}',
            style: const pw.TextStyle(fontSize: 6),
            textAlign: pw.TextAlign.center,
          ),
        pw.SizedBox(height: 3),
        pw.Text(
          'NFCE_APP v1.0',
          style: const pw.TextStyle(fontSize: 6),
        ),
      ],
    );
  }

  static String _formatCnpj(String cnpj) {
    if (cnpj.length != 14) return cnpj;
    return '${cnpj.substring(0, 2)}.${cnpj.substring(2, 5)}.${cnpj.substring(5, 8)}/'
        '${cnpj.substring(8, 12)}-${cnpj.substring(12, 14)}';
  }

  static String _formatMoeda(double valor) {
    return valor.toStringAsFixed(2).replaceAll('.', ',');
  }

  static String _formatQtd(double qtd) {
    if (qtd == qtd.roundToDouble()) {
      return qtd.toInt().toString();
    }
    return qtd.toStringAsFixed(3);
  }

  static String _formatData(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/'
        '${dt.year} '
        '${dt.hour.toString().padLeft(2, '0')}:'
        '${dt.minute.toString().padLeft(2, '0')}:'
        '${dt.second.toString().padLeft(2, '0')}';
  }
}
