import 'package:dio/dio.dart';

/// Serviço para consulta de Inscrição Estadual (IE) via APIs externas.
/// 
/// A IE não está presente nos certificados digitais ICP-Brasil,
/// portanto é necessário consultar APIs externas ou cadastros estaduais.
class InscricaoEstadualService {
  final Dio _dio;
  
  InscricaoEstadualService({Dio? dio}) : _dio = dio ?? Dio();
  
  /// Consulta informações da empresa via BrasilAPI (gratuita)
  /// 
  /// Nota: A BrasilAPI retorna dados cadastrais da Receita Federal,
  /// mas NÃO retorna a Inscrição Estadual.
  /// URL: https://brasilapi.com.br/api/cnpj/v1/{cnpj}
  Future<EmpresaInfo?> consultarBrasilApi(String cnpj) async {
    final cnpjLimpo = cnpj.replaceAll(RegExp(r'[^\d]'), '');
    
    if (cnpjLimpo.length != 14) {
      throw ArgumentError('CNPJ deve ter 14 dígitos');
    }
    
    try {
      final response = await _dio.get(
        'https://brasilapi.com.br/api/cnpj/v1/$cnpjLimpo',
        options: Options(
          headers: {'Accept': 'application/json'},
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return EmpresaInfo.fromBrasilApi(data);
      } else if (response.statusCode == 404) {
        return null; // CNPJ não encontrado
      } else {
        throw Exception('Erro na consulta: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return null; // CNPJ não encontrado
      }
      throw Exception('Erro ao consultar BrasilAPI: ${e.message}');
    } catch (e) {
      throw Exception('Erro ao consultar BrasilAPI: $e');
    }
  }
  
  /// Lista de URLs dos sistemas SINTEGRA por estado
  /// 
  /// ATENÇÃO: Estes sistemas geralmente requerem CAPTCHA
  /// e não possuem API pública oficial.
  static const Map<String, String> urlsSintegra = {
    'AC': 'http://www.sintegra.ac.gov.br/',
    'AL': 'http://www.sintegra.al.gov.br/',
    'AM': 'http://www.sintegra.am.gov.br/',
    'AP': 'http://www.sintegra.ap.gov.br/',
    'BA': 'http://www.sintegra.ba.gov.br/',
    'CE': 'http://www.sintegra.ce.gov.br/',
    'DF': 'http://www.sintegra.df.gov.br/',
    'ES': 'http://www.sintegra.es.gov.br/',
    'GO': 'http://www.sintegra.go.gov.br/',
    'MA': 'http://www.sintegra.ma.gov.br/',
    'MG': 'http://www.sintegra.fazenda.mg.gov.br/',
    'MS': 'http://www.sintegra.ms.gov.br/',
    'MT': 'http://www.sintegra.mt.gov.br/',
    'PA': 'http://www.sintegra.pa.gov.br/',
    'PB': 'http://www.sintegra.pb.gov.br/',
    'PE': 'http://www.sintegra.pe.gov.br/',
    'PI': 'http://www.sintegra.pi.gov.br/',
    'PR': 'http://www.sintegra.pr.gov.br/',
    'RJ': 'http://www.sintegra.rj.gov.br/',
    'RN': 'http://www.sintegra.rn.gov.br/',
    'RO': 'http://www.sintegra.ro.gov.br/',
    'RR': 'http://www.sintegra.rr.gov.br/',
    'RS': 'http://www.sintegra.rs.gov.br/',
    'SC': 'http://www.sintegra.sc.gov.br/',
    'SE': 'http://www.sintegra.se.gov.br/',
    'SP': 'https://www.cadesp.fazenda.sp.gov.br/',
    'TO': 'http://www.sintegra.to.gov.br/',
  };
  
  /// Retorna URL do SINTEGRA para o estado especificado
  static String? getUrlSintegra(String uf) {
    return urlsSintegra[uf.toUpperCase()];
  }
}

/// Informações da empresa obtidas via consulta externa
class EmpresaInfo {
  final String cnpj;
  final String razaoSocial;
  final String nomeFantasia;
  final String uf;
  final String municipio;
  final String bairro;
  final String logradouro;
  final String numero;
  final String complemento;
  final String cep;
  final String? telefone;
  final String? email;
  final String situacaoCadastral;
  final int cnaeFiscal;
  final String cnaeFiscalDescricao;
  final String naturezaJuridica;
  final double capitalSocial;
  final String porte;
  
  /// Inscrição Estadual - geralmente NÃO disponível via BrasilAPI
  final String? inscricaoEstadual;
  
  /// Inscrição Municipal - geralmente NÃO disponível via BrasilAPI
  final String? inscricaoMunicipal;
  
  EmpresaInfo({
    required this.cnpj,
    required this.razaoSocial,
    required this.nomeFantasia,
    required this.uf,
    required this.municipio,
    required this.bairro,
    required this.logradouro,
    required this.numero,
    required this.complemento,
    required this.cep,
    this.telefone,
    this.email,
    required this.situacaoCadastral,
    required this.cnaeFiscal,
    required this.cnaeFiscalDescricao,
    required this.naturezaJuridica,
    required this.capitalSocial,
    required this.porte,
    this.inscricaoEstadual,
    this.inscricaoMunicipal,
  });
  
  factory EmpresaInfo.fromBrasilApi(Map<String, dynamic> json) {
    return EmpresaInfo(
      cnpj: json['cnpj']?.toString() ?? '',
      razaoSocial: json['razao_social']?.toString() ?? '',
      nomeFantasia: json['nome_fantasia']?.toString() ?? '',
      uf: json['uf']?.toString() ?? '',
      municipio: json['municipio']?.toString() ?? '',
      bairro: json['bairro']?.toString() ?? '',
      logradouro: json['logradouro']?.toString() ?? '',
      numero: json['numero']?.toString() ?? '',
      complemento: json['complemento']?.toString() ?? '',
      cep: json['cep']?.toString() ?? '',
      telefone: _formatTelefone(json['ddd_telefone_1']?.toString()),
      email: json['email']?.toString(),
      situacaoCadastral: json['descricao_situacao_cadastral']?.toString() ?? '',
      cnaeFiscal: json['cnae_fiscal'] as int? ?? 0,
      cnaeFiscalDescricao: json['cnae_fiscal_descricao']?.toString() ?? '',
      naturezaJuridica: json['natureza_juridica']?.toString() ?? '',
      capitalSocial: (json['capital_social'] as num?)?.toDouble() ?? 0.0,
      porte: json['porte']?.toString() ?? '',
      // IE e IM não são retornados pela BrasilAPI
      inscricaoEstadual: null,
      inscricaoMunicipal: null,
    );
  }
  
  static String? _formatTelefone(String? dddTelefone) {
    if (dddTelefone == null || dddTelefone.isEmpty) return null;
    // Formato esperado: "1123851939" -> "(11) 2385-1939"
    if (dddTelefone.length >= 10) {
      final ddd = dddTelefone.substring(0, 2);
      final numero = dddTelefone.substring(2);
      if (numero.length == 8) {
        return '($ddd) ${numero.substring(0, 4)}-${numero.substring(4)}';
      } else if (numero.length == 9) {
        return '($ddd) ${numero.substring(0, 5)}-${numero.substring(5)}';
      }
    }
    return dddTelefone;
  }
  
  /// Verifica se a empresa está ativa
  bool get isAtiva => situacaoCadastral.toUpperCase() == 'ATIVA';
  
  /// Endereço completo formatado
  String get enderecoCompleto {
    final partes = <String>[];
    if (logradouro.isNotEmpty) partes.add(logradouro);
    if (numero.isNotEmpty) partes.add(numero);
    if (complemento.isNotEmpty) partes.add(complemento);
    if (bairro.isNotEmpty) partes.add(bairro);
    if (municipio.isNotEmpty && uf.isNotEmpty) {
      partes.add('$municipio/$uf');
    }
    if (cep.isNotEmpty) partes.add('CEP: $cep');
    return partes.join(', ');
  }
  
  @override
  String toString() => 'EmpresaInfo($cnpj - $razaoSocial)';
}
