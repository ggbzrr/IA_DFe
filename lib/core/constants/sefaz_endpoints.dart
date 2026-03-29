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
    'RS': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfce.sefazrs.rs.gov.br/ws/NfeAutorizacao/NFeAutorizacao4.asmx',
        'NFeRetAutorizacao': 'https://nfce.sefazrs.rs.gov.br/ws/NfeRetAutorizacao/NFeRetAutorizacao4.asmx',
        'NFeConsultaProtocolo': 'https://nfce.sefazrs.rs.gov.br/ws/NfeConsulta/NfeConsulta4.asmx',
        'NFeInutilizacao': 'https://nfce.sefazrs.rs.gov.br/ws/nfeinutilizacao/nfeinutilizacao4.asmx',
        'RecepcaoEvento': 'https://nfce.sefazrs.rs.gov.br/ws/recepcaoevento/recepcaoevento4.asmx',
        'NFeStatusServico': 'https://nfce.sefazrs.rs.gov.br/ws/NfeStatusServico/NfeStatusServico4.asmx',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://nfce-homologacao.sefazrs.rs.gov.br/ws/NfeAutorizacao/NFeAutorizacao4.asmx',
        'NFeRetAutorizacao': 'https://nfce-homologacao.sefazrs.rs.gov.br/ws/NfeRetAutorizacao/NFeRetAutorizacao4.asmx',
        'NFeConsultaProtocolo': 'https://nfce-homologacao.sefazrs.rs.gov.br/ws/NfeConsulta/NfeConsulta4.asmx',
        'NFeInutilizacao': 'https://nfce-homologacao.sefazrs.rs.gov.br/ws/nfeinutilizacao/nfeinutilizacao4.asmx',
        'RecepcaoEvento': 'https://nfce-homologacao.sefazrs.rs.gov.br/ws/recepcaoevento/recepcaoevento4.asmx',
        'NFeStatusServico': 'https://nfce-homologacao.sefazrs.rs.gov.br/ws/NfeStatusServico/NfeStatusServico4.asmx',
      },
    },
    'PR': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfce.sefa.pr.gov.br/nfce/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://nfce.sefa.pr.gov.br/nfce/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://nfce.sefa.pr.gov.br/nfce/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://nfce.sefa.pr.gov.br/nfce/NFeInutilizacao4',
        'RecepcaoEvento': 'https://nfce.sefa.pr.gov.br/nfce/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://nfce.sefa.pr.gov.br/nfce/NFeStatusServico4',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://homologacao.nfce.sefa.pr.gov.br/nfce/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://homologacao.nfce.sefa.pr.gov.br/nfce/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://homologacao.nfce.sefa.pr.gov.br/nfce/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://homologacao.nfce.sefa.pr.gov.br/nfce/NFeInutilizacao4',
        'RecepcaoEvento': 'https://homologacao.nfce.sefa.pr.gov.br/nfce/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://homologacao.nfce.sefa.pr.gov.br/nfce/NFeStatusServico4',
      },
    },
    'MT': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfce.sefaz.mt.gov.br/nfcews/services/NfeAutorizacao4',
        'NFeRetAutorizacao': 'https://nfce.sefaz.mt.gov.br/nfcews/services/NfeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://nfce.sefaz.mt.gov.br/nfcews/services/NfeConsulta4',
        'NFeInutilizacao': 'https://nfce.sefaz.mt.gov.br/nfcews/services/NfeInutilizacao4',
        'RecepcaoEvento': 'https://nfce.sefaz.mt.gov.br/nfcews/services/RecepcaoEvento4',
        'NFeStatusServico': 'https://nfce.sefaz.mt.gov.br/nfcews/services/NfeStatusServico4',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://homologacao.sefaz.mt.gov.br/nfcews/services/NfeAutorizacao4',
        'NFeRetAutorizacao': 'https://homologacao.sefaz.mt.gov.br/nfcews/services/NfeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://homologacao.sefaz.mt.gov.br/nfcews/services/NfeConsulta4',
        'NFeInutilizacao': 'https://homologacao.sefaz.mt.gov.br/nfcews/services/NfeInutilizacao4',
        'RecepcaoEvento': 'https://homologacao.sefaz.mt.gov.br/nfcews/services/RecepcaoEvento4',
        'NFeStatusServico': 'https://homologacao.sefaz.mt.gov.br/nfcews/services/NfeStatusServico4',
      },
    },
    'MS': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfce.sefaz.ms.gov.br/ws/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://nfce.sefaz.ms.gov.br/ws/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://nfce.sefaz.ms.gov.br/ws/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://nfce.sefaz.ms.gov.br/ws/NFeInutilizacao4',
        'RecepcaoEvento': 'https://nfce.sefaz.ms.gov.br/ws/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://nfce.sefaz.ms.gov.br/ws/NFeStatusServico4',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://homologacao.nfce.sefaz.ms.gov.br/ws/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://homologacao.nfce.sefaz.ms.gov.br/ws/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://homologacao.nfce.sefaz.ms.gov.br/ws/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://homologacao.nfce.sefaz.ms.gov.br/ws/NFeInutilizacao4',
        'RecepcaoEvento': 'https://homologacao.nfce.sefaz.ms.gov.br/ws/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://homologacao.nfce.sefaz.ms.gov.br/ws/NFeStatusServico4',
      },
    },
    'GO': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfe.sefaz.go.gov.br/nfe/services/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://nfe.sefaz.go.gov.br/nfe/services/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://nfe.sefaz.go.gov.br/nfe/services/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://nfe.sefaz.go.gov.br/nfe/services/NFeInutilizacao4',
        'RecepcaoEvento': 'https://nfe.sefaz.go.gov.br/nfe/services/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://nfe.sefaz.go.gov.br/nfe/services/NFeStatusServico4',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://homologacao.sefaz.go.gov.br/nfe/services/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://homologacao.sefaz.go.gov.br/nfe/services/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://homologacao.sefaz.go.gov.br/nfe/services/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://homologacao.sefaz.go.gov.br/nfe/services/NFeInutilizacao4',
        'RecepcaoEvento': 'https://homologacao.sefaz.go.gov.br/nfe/services/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://homologacao.sefaz.go.gov.br/nfe/services/NFeStatusServico4',
      },
    },
    'MG': {
      ambienteProducao: {
        'NFeAutorizacao': 'https://nfce.fazenda.mg.gov.br/nfce/services/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://nfce.fazenda.mg.gov.br/nfce/services/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://nfce.fazenda.mg.gov.br/nfce/services/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://nfce.fazenda.mg.gov.br/nfce/services/NFeInutilizacao4',
        'RecepcaoEvento': 'https://nfce.fazenda.mg.gov.br/nfce/services/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://nfce.fazenda.mg.gov.br/nfce/services/NFeStatusServico4',
      },
      ambienteHomologacao: {
        'NFeAutorizacao': 'https://hnfce.fazenda.mg.gov.br/nfce/services/NFeAutorizacao4',
        'NFeRetAutorizacao': 'https://hnfce.fazenda.mg.gov.br/nfce/services/NFeRetAutorizacao4',
        'NFeConsultaProtocolo': 'https://hnfce.fazenda.mg.gov.br/nfce/services/NFeConsultaProtocolo4',
        'NFeInutilizacao': 'https://hnfce.fazenda.mg.gov.br/nfce/services/NFeInutilizacao4',
        'RecepcaoEvento': 'https://hnfce.fazenda.mg.gov.br/nfce/services/NFeRecepcaoEvento4',
        'NFeStatusServico': 'https://hnfce.fazenda.mg.gov.br/nfce/services/NFeStatusServico4',
      },
    },
    // SVRS - usado por todos os demais estados que não têm sistema próprio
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

  /// Mapa de quais UFs usam SVRS como autorizador de NFCe
  static const Set<String> _ufsSvrs = {
    'AC', 'AL', 'AP', 'BA', 'CE', 'DF', 'ES', 'MA', 'PA', 'PB', 'PE',
    'PI', 'RJ', 'RN', 'RO', 'RR', 'SC', 'SE', 'TO',
  };

  /// Códigos UF IBGE
  static const Map<String, int> ufCodigos = {
    'AC': 12, 'AL': 27, 'AM': 13, 'AP': 16, 'BA': 29, 'CE': 23,
    'DF': 53, 'ES': 32, 'GO': 52, 'MA': 21, 'MG': 31, 'MS': 50,
    'MT': 51, 'PA': 15, 'PB': 25, 'PE': 26, 'PI': 22, 'PR': 41,
    'RJ': 33, 'RN': 24, 'RO': 11, 'RR': 14, 'RS': 43, 'SC': 42,
    'SE': 28, 'SP': 35, 'TO': 17,
  };

  /// Retorna a URL do webservice.
  /// Faz fallback para SVRS se a UF não tem endpoint próprio.
  static String? getUrl(String uf, int ambiente, String servico) {
    final upperUf = uf.toUpperCase();
    // Tenta endpoint próprio da UF
    final url = endpoints[upperUf]?[ambiente]?[servico];
    if (url != null) return url;
    // Se UF usa SVRS ou não tem endpoint próprio, usa SVRS
    if (_ufsSvrs.contains(upperUf) || !endpoints.containsKey(upperUf)) {
      return endpoints['SVRS']?[ambiente]?[servico];
    }
    return null;
  }

  /// Retorna o código IBGE da UF
  static int? getCodigoUf(String uf) {
    return ufCodigos[uf.toUpperCase()];
  }
}
