/// OIDs específicos da ICP-Brasil para certificados digitais.
/// 
/// Referência: DOC-ICP-04.01 - Atribuição de OID na ICP-Brasil
/// https://oidref.com/2.16.76.1.3
library;

/// OIDs para campos obrigatórios em certificados ICP-Brasil
class IcpBrasilOids {
  /// Arco base ICP-Brasil
  static const String icpBrasil = '2.16.76.1';
  
  /// Arco para atributos obrigatórios
  static const String reqAttribute = '2.16.76.1.3';
  
  /// Dados de pessoa física (data nascimento, CPF, PIS, RG)
  /// Formato: DDMMAAAACPF (11 dígitos) + PIS (11 dígitos) + RG
  static const String dadosPf = '2.16.76.1.3.1';
  
  /// Nome do responsável em certificado de pessoa jurídica
  static const String nomePj = '2.16.76.1.3.2';
  
  /// CNPJ da pessoa jurídica titular do certificado (14 dígitos)
  static const String cnpj = '2.16.76.1.3.3';
  
  /// Dados do responsável pelo certificado PJ
  /// Formato: DDMMAAAACPF (data nascimento + CPF do responsável)
  static const String dadosPj = '2.16.76.1.3.4';
  
  /// Título de eleitor (pessoa física)
  /// Formato: zona (4 dígitos) + seção (4 dígitos) + município
  static const String tituloEleitorPf = '2.16.76.1.3.5';
  
  /// CEI (Cadastro Específico do INSS) - Pessoa Física
  static const String ceiPf = '2.16.76.1.3.6';
  
  /// CEI (Cadastro Específico do INSS) - Pessoa Jurídica
  static const String ceiPj = '2.16.76.1.3.7';
  
  /// Nome empresarial/Razão social constante no CNPJ
  static const String nomeCnpj = '2.16.76.1.3.8';
  
  /// RIC - Registro de Identidade Civil (pessoa física)
  static const String ric = '2.16.76.1.3.9';
  
  /// Dados para certificados CF-e SAT
  /// Formato: número série (10 pos) + CNPJ contribuinte (14 pos) + versão software
  static const String cfeSatOtherName = '2.16.76.1.3.10';
}

/// Campos disponíveis em certificados e-CNPJ ICP-Brasil
/// 
/// IMPORTANTE: IE (Inscrição Estadual) e IM (Inscrição Municipal)
/// NÃO estão disponíveis nos certificados digitais ICP-Brasil.
/// Essas informações devem ser obtidas via APIs externas ou cadastro manual.
class CertificadoEcnpjCampos {
  /// Campos disponíveis no certificado e-CNPJ
  static const List<String> camposDisponiveis = [
    'CNPJ (14 dígitos)',
    'Razão Social',
    'Nome do Responsável',
    'CPF do Responsável',
    'Data de Nascimento do Responsável',
    'CEI (se aplicável)',
    'Validade do Certificado',
    'Número de Série',
    'AC Emissora',
  ];
  
  /// Campos NÃO disponíveis no certificado
  static const List<String> camposNaoDisponiveis = [
    'Inscrição Estadual (IE)',
    'Inscrição Municipal (IM)',
    'CNAE',
    'Endereço',
    'Telefone',
    'E-mail',
    'Regime Tributário',
  ];
}
