import 'package:dio/dio.dart';

/// Serviço que consulta dados cadastrais de CNPJ via BrasilAPI (gratuita, sem autenticação).
class CnpjService {
  static final _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  /// Consulta dados completos do CNPJ na BrasilAPI.
  /// Retorna null se não conseguir consultar.
  static Future<DadosCnpj?> consultar(String cnpj) async {
    final cnpjLimpo = cnpj.replaceAll(RegExp(r'[^\d]'), '');
    if (cnpjLimpo.length != 14) return null;

    try {
      final response = await _dio.get(
        'https://brasilapi.com.br/api/cnpj/v1/$cnpjLimpo',
      );

      if (response.statusCode == 200 && response.data is Map) {
        return DadosCnpj.fromJson(response.data as Map<String, dynamic>);
      }
    } on DioException {
      // fallback: tenta ReceitaWS
      try {
        final response = await _dio.get(
          'https://receitaws.com.br/v1/cnpj/$cnpjLimpo',
        );
        if (response.statusCode == 200 && response.data is Map) {
          return DadosCnpj.fromReceitaWs(response.data as Map<String, dynamic>);
        }
      } catch (_) {
        // silencioso
      }
    }
    return null;
  }
}

/// Dados cadastrais de um CNPJ
class DadosCnpj {
  final String cnpj;
  final String razaoSocial;
  final String nomeFantasia;
  final String logradouro;
  final String numero;
  final String complemento;
  final String bairro;
  final String cep;
  final String municipio;
  final String uf;
  final String telefone;
  final String email;
  final int codigoMunicipio;
  final String naturezaJuridica;
  final String situacaoCadastral;
  final int? porteEmpresa; // 1=ME, 3=EPP, 5=Demais

  DadosCnpj({
    required this.cnpj,
    required this.razaoSocial,
    required this.nomeFantasia,
    required this.logradouro,
    required this.numero,
    required this.complemento,
    required this.bairro,
    required this.cep,
    required this.municipio,
    required this.uf,
    required this.telefone,
    required this.email,
    required this.codigoMunicipio,
    required this.naturezaJuridica,
    required this.situacaoCadastral,
    this.porteEmpresa,
  });

  /// Construtor a partir da resposta da BrasilAPI
  factory DadosCnpj.fromJson(Map<String, dynamic> json) {
    // BrasilAPI retorna código município IBGE no campo codigo_municipio_ibge ou codigo_municipio
    final codMun = json['codigo_municipio_ibge'] ?? json['codigo_municipio'] ?? 0;

    return DadosCnpj(
      cnpj: _str(json['cnpj']),
      razaoSocial: _str(json['razao_social']),
      nomeFantasia: _str(json['nome_fantasia']),
      logradouro: _str(json['logradouro']),
      numero: _str(json['numero']),
      complemento: _str(json['complemento']),
      bairro: _str(json['bairro']),
      cep: _str(json['cep']).replaceAll(RegExp(r'[^\d]'), ''),
      municipio: _str(json['municipio']),
      uf: _str(json['uf']),
      telefone: _str(json['ddd_telefone_1']),
      email: _str(json['email']),
      codigoMunicipio: codMun is int ? codMun : int.tryParse(codMun.toString()) ?? 0,
      naturezaJuridica: _str(json['natureza_juridica']),
      situacaoCadastral: _str(json['descricao_situacao_cadastral']),
      porteEmpresa: json['porte'] is int ? json['porte'] as int : null,
    );
  }

  /// Construtor a partir da resposta do ReceitaWS (fallback)
  factory DadosCnpj.fromReceitaWs(Map<String, dynamic> json) {
    return DadosCnpj(
      cnpj: _str(json['cnpj']).replaceAll(RegExp(r'[^\d]'), ''),
      razaoSocial: _str(json['nome']),
      nomeFantasia: _str(json['fantasia']),
      logradouro: _str(json['logradouro']),
      numero: _str(json['numero']),
      complemento: _str(json['complemento']),
      bairro: _str(json['bairro']),
      cep: _str(json['cep']).replaceAll(RegExp(r'[^\d]'), ''),
      municipio: _str(json['municipio']),
      uf: _str(json['uf']),
      telefone: _str(json['telefone']),
      email: _str(json['email']),
      codigoMunicipio: 0, // ReceitaWS não retorna código IBGE
      naturezaJuridica: _str(json['natureza_juridica']),
      situacaoCadastral: _str(json['situacao']),
      porteEmpresa: _str(json['porte']).toLowerCase().contains('micro') ? 1 : null,
    );
  }

  static String _str(dynamic v) => (v ?? '').toString().trim();
}
