/// Endpoints dos webservices SEFAZ por UF e ambiente.
class SefazEndpoints {
  SefazEndpoints._();

  static const int ambienteProducao = 1;
  static const int ambienteHomologacao = 2;

  /// Mapa: UF -> ambiente -> serviço -> URL
  static const Map<String, Map<int, Map<String, String>>> endpoints = {
    'SP': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfce.fazenda.sp.gov.br/ws/NFeAutorizacao4.asmx',
        'NFeRetAutorizacao': 'https://nfce.fazenda.sp.gov.br/ws/NFeRetAutorizacao4.asmx',
        'NFeConsultaProtocolo': 'https://nfce.fazenda.sp.gov.br/ws/NFeConsultaProtocolo4.asmx',
        'NFeInutilizacao': 'https://nfce.fazenda.sp.gov.br/ws/NFeInutilizacao4.asmx',
        'RecepcaoEvento': 'https://nfce.fazenda.sp.gov.br/ws/NFeRecepcaoEvento4.asmx',
        'NFeStatusServico': 'https://nfce.fazenda.sp.gov.br/ws/NFeStatusServico4.asmx',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://homologacao.nfce.fazenda.sp.gov.br/ws/NFeAutorizacao4.asmx',
        'NFeRetAutorizacao': 'https://homologacao.nfce.fazenda.sp.gov.br/ws/NFeRetAutorizacao4.asmx',
        'NFeConsultaProtocolo': 'https://homologacao.nfce.fazenda.sp.gov.br/ws/NFeConsultaProtocolo4.asmx',
        'NFeInutilizacao': 'https://homologacao.nfce.fazenda.sp.gov.br/ws/NFeInutilizacao4.asmx',
        'RecepcaoEvento': 'https://homologacao.nfce.fazenda.sp.gov.br/ws/NFeRecepcaoEvento4.asmx',
        'NFeStatusServico': 'https://homologacao.nfce.fazenda.sp.gov.br/ws/NFeStatusServico4.asmx',
      },
    },
    // Contingência SVRS
    'SVRS': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfce.svrs.rs.gov.br/ws/NfeAutorizacao/NFeAutorizacao4.asmx',
        'NFeRetAutorizacao': 'https://nfce.svrs.rs.gov.br/ws/NfeRetAutorizacao/NFeRetAutorizacao4.asmx',
        'NFeConsultaProtocolo': 'https://nfce.svrs.rs.gov.br/ws/NfeConsulta/NfeConsulta4.asmx',
        'NFeInutilizacao': 'https://nfce.svrs.rs.gov.br/ws/nfeinutilizacao/nfeinutilizacao4.asmx',
        'RecepcaoEvento': 'https://nfce.svrs.rs.gov.br/ws/recepcaoevento/recepcaoevento4.asmx',
        'NFeStatusServico': 'https://nfce.svrs.rs.gov.br/ws/NfeStatusServico/NfeStatusServico4.asmx',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://nfce-homologacao.svrs.rs.gov.br/ws/NfeAutorizacao/NFeAutorizacao4.asmx',
        'NFeRetAutorizacao': 'https://nfce-homologacao.svrs.rs.gov.br/ws/NfeRetAutorizacao/NFeRetAutorizacao4.asmx',
        'NFeConsultaProtocolo': 'https://nfce-homologacao.svrs.rs.gov.br/ws/NfeConsulta/NfeConsulta4.asmx',
        'NFeInutilizacao': 'https://nfce-homologacao.svrs.rs.gov.br/ws/nfeinutilizacao/nfeinutilizacao4.asmx',
        'RecepcaoEvento': 'https://nfce-homologacao.svrs.rs.gov.br/ws/recepcaoevento/recepcaoevento4.asmx',
        'NFeStatusServico': 'https://nfce-homologacao.svrs.rs.gov.br/ws/NfeStatusServico/NfeStatusServico4.asmx',
      },
    },
  };

  /// Códigos UF IBGE
  static const Map<String, int> ufCodigos = {
    'AC': 12, 'AL': 27, 'AM': 13, 'AP': 16, 'BA': 29, 'CE': 23,
    'DF': 53, 'ES': 32, 'GO': 52, 'MA': 21, 'MG': 31, 'MS': 50,
    'MT': 51, 'PA': 15, 'PB': 25, 'PE': 26, 'PI': 22, 'PR': 41,
    'RJ': 33, 'RN': 24, 'RO': 11, 'RR': 14, 'RS': 43, 'SC': 42,
    'SE': 28, 'SP': 35, 'TO': 17,
  };

  /// Retorna a URL do webservice
  static String? getUrl(String uf, int ambiente, String servico) {
    return endpoints[uf]?[ambiente]?[servico];
  }

  /// Retorna o código IBGE da UF
  static int? getCodigoUf(String uf) {
    return ufCodigos[uf.toUpperCase()];
  }
}
