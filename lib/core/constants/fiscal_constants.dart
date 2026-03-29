/// Constantes fiscais usadas em todo o sistema NFCe.
class FiscalConstants {
  FiscalConstants._();

  /// Modelo do documento fiscal
  static const int modeloNFCe = 65;
  static const int modeloNFe = 55;

  /// Versão do layout XML
  static const String versaoLayout = '4.00';

  /// Tipos de emissão
  static const int tpEmisNormal = 1;
  static const int tpEmisContingenciaSVCAN = 6;
  static const int tpEmisContingenciaSVCRS = 7;
  static const int tpEmisContingenciaOffline = 9;

  /// Tipos de ambiente
  static const int tpAmbProducao = 1;
  static const int tpAmbHomologacao = 2;

  /// Finalidade de emissão
  static const int finNFeNormal = 1;
  static const int finNFeComplementar = 2;
  static const int finNFeAjuste = 3;
  static const int finNFeDevolucao = 4;

  /// Indicador de presença
  static const int indPresNaoAplica = 0;
  static const int indPresPresencial = 1;
  static const int indPresInternet = 2;
  static const int indPresTeleatendimento = 3;
  static const int indPresEntregaDomicilio = 4;
  static const int indPresPresencialForaEstab = 5;
  static const int indPresOutros = 9;

  /// Tipo de operação
  static const int tpNFEntrada = 0;
  static const int tpNFSaida = 1;

  /// CRT - Código de Regime Tributário
  static const int crtSimplesNacional = 1;
  static const int crtSimplesNacExcesso = 2;
  static const int crtRegimeNormal = 3;

  /// Formas de pagamento
  static const Map<String, String> formasPagamento = {
    '01': 'Dinheiro',
    '02': 'Cheque',
    '03': 'Cartão de Crédito',
    '04': 'Cartão de Débito',
    '05': 'Crédito Loja',
    '10': 'Vale Alimentação',
    '11': 'Vale Refeição',
    '12': 'Vale Presente',
    '13': 'Vale Combustível',
    '14': 'Duplicata Mercantil',
    '15': 'Boleto Bancário',
    '16': 'Depósito Bancário',
    '17': 'PIX',
    '18': 'Transferência',
    '19': 'Cashback',
    '90': 'Sem Pagamento',
    '99': 'Outros',
  };

  /// Origens da mercadoria
  static const Map<int, String> origens = {
    0: 'Nacional',
    1: 'Estrangeira - Importação direta',
    2: 'Estrangeira - Adquirida no mercado interno',
    3: 'Nacional - Conteúdo importação > 40%',
    4: 'Nacional - Processos produtivos',
    5: 'Nacional - Conteúdo importação <= 40%',
    6: 'Estrangeira - Importação direta sem similar',
    7: 'Estrangeira - Mercado interno sem similar',
    8: 'Nacional - Conteúdo importação > 70%',
  };

  /// CST ICMS (Regime Normal)
  static const Map<String, String> cstIcms = {
    '00': 'Tributada integralmente',
    '10': 'Tributada com cobrança de ICMS por ST',
    '20': 'Com redução de base de cálculo',
    '30': 'Isenta/não tributada com cobrança ICMS ST',
    '40': 'Isenta',
    '41': 'Não tributada',
    '50': 'Suspensão',
    '51': 'Diferimento',
    '60': 'ICMS cobrado anteriormente por ST',
    '70': 'Com redução BC e cobrança ICMS ST',
    '90': 'Outros',
  };

  /// CSOSN (Simples Nacional)
  static const Map<String, String> csosn = {
    '101': 'Tributada com permissão de crédito',
    '102': 'Tributada sem permissão de crédito',
    '103': 'Isenção do ICMS para faixa de receita bruta',
    '201': 'Tributada com permissão crédito e ST',
    '202': 'Tributada sem permissão crédito e ST',
    '203': 'Isenção ICMS para faixa receita bruta e ST',
    '300': 'Imune',
    '400': 'Não tributada',
    '500': 'ICMS cobrado anteriormente por ST',
    '900': 'Outros',
  };

  /// CST PIS/COFINS
  static const Map<String, String> cstPisCofins = {
    '01': 'Operação tributável BC = valor operação alíquota normal',
    '02': 'Operação tributável BC = valor operação alíquota diferenciada',
    '03': 'Operação tributável BC = quantidade vendida x alíquota por unidade',
    '04': 'Operação tributável monofásica - revenda alíquota zero',
    '05': 'Operação tributável por ST',
    '06': 'Operação tributável alíquota zero',
    '07': 'Operação isenta',
    '08': 'Operação sem incidência',
    '09': 'Operação com suspensão',
    '49': 'Outras operações de saída',
    '50': 'Operação com direito a crédito',
    '99': 'Outras operações',
  };

  /// Unidades de medida comuns
  static const List<String> unidadesMedida = [
    'UN', 'KG', 'LT', 'MT', 'M2', 'M3', 'PC', 'CX',
    'DZ', 'PR', 'CT', 'FD', 'GL', 'SC', 'TB', 'TN',
  ];
}
