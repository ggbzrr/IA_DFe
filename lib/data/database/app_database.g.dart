// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EmpresasTable extends Empresas with TableInfo<$EmpresasTable, Empresa> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmpresasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cnpjMeta = const VerificationMeta('cnpj');
  @override
  late final GeneratedColumn<String> cnpj = GeneratedColumn<String>(
    'cnpj',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 14,
      maxTextLength: 14,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _razaoSocialMeta = const VerificationMeta(
    'razaoSocial',
  );
  @override
  late final GeneratedColumn<String> razaoSocial = GeneratedColumn<String>(
    'razao_social',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeFantasiaMeta = const VerificationMeta(
    'nomeFantasia',
  );
  @override
  late final GeneratedColumn<String> nomeFantasia = GeneratedColumn<String>(
    'nome_fantasia',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inscricaoEstadualMeta = const VerificationMeta(
    'inscricaoEstadual',
  );
  @override
  late final GeneratedColumn<String> inscricaoEstadual =
      GeneratedColumn<String>(
        'inscricao_estadual',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _inscricaoMunicipalMeta =
      const VerificationMeta('inscricaoMunicipal');
  @override
  late final GeneratedColumn<String> inscricaoMunicipal =
      GeneratedColumn<String>(
        'inscricao_municipal',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _crtMeta = const VerificationMeta('crt');
  @override
  late final GeneratedColumn<int> crt = GeneratedColumn<int>(
    'crt',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _logradouroMeta = const VerificationMeta(
    'logradouro',
  );
  @override
  late final GeneratedColumn<String> logradouro = GeneratedColumn<String>(
    'logradouro',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<String> numero = GeneratedColumn<String>(
    'numero',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _complementoMeta = const VerificationMeta(
    'complemento',
  );
  @override
  late final GeneratedColumn<String> complemento = GeneratedColumn<String>(
    'complemento',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bairroMeta = const VerificationMeta('bairro');
  @override
  late final GeneratedColumn<String> bairro = GeneratedColumn<String>(
    'bairro',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codigoMunicipioMeta = const VerificationMeta(
    'codigoMunicipio',
  );
  @override
  late final GeneratedColumn<String> codigoMunicipio = GeneratedColumn<String>(
    'codigo_municipio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _municipioMeta = const VerificationMeta(
    'municipio',
  );
  @override
  late final GeneratedColumn<String> municipio = GeneratedColumn<String>(
    'municipio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ufMeta = const VerificationMeta('uf');
  @override
  late final GeneratedColumn<String> uf = GeneratedColumn<String>(
    'uf',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 2,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('SP'),
  );
  static const VerificationMeta _cepMeta = const VerificationMeta('cep');
  @override
  late final GeneratedColumn<String> cep = GeneratedColumn<String>(
    'cep',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telefoneMeta = const VerificationMeta(
    'telefone',
  );
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cscMeta = const VerificationMeta('csc');
  @override
  late final GeneratedColumn<String> csc = GeneratedColumn<String>(
    'csc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cscIdMeta = const VerificationMeta('cscId');
  @override
  late final GeneratedColumn<String> cscId = GeneratedColumn<String>(
    'csc_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ambienteMeta = const VerificationMeta(
    'ambiente',
  );
  @override
  late final GeneratedColumn<int> ambiente = GeneratedColumn<int>(
    'ambiente',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _serieMeta = const VerificationMeta('serie');
  @override
  late final GeneratedColumn<int> serie = GeneratedColumn<int>(
    'serie',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _proximoNumeroMeta = const VerificationMeta(
    'proximoNumero',
  );
  @override
  late final GeneratedColumn<int> proximoNumero = GeneratedColumn<int>(
    'proximo_numero',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _certificadoPathMeta = const VerificationMeta(
    'certificadoPath',
  );
  @override
  late final GeneratedColumn<String> certificadoPath = GeneratedColumn<String>(
    'certificado_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _certificadoBytesMeta = const VerificationMeta(
    'certificadoBytes',
  );
  @override
  late final GeneratedColumn<Uint8List> certificadoBytes =
      GeneratedColumn<Uint8List>(
        'certificado_bytes',
        aliasedName,
        true,
        type: DriftSqlType.blob,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _certificadoSenhaMeta = const VerificationMeta(
    'certificadoSenha',
  );
  @override
  late final GeneratedColumn<String> certificadoSenha = GeneratedColumn<String>(
    'certificado_senha',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _certificadoValidadeMeta =
      const VerificationMeta('certificadoValidade');
  @override
  late final GeneratedColumn<DateTime> certificadoValidade =
      GeneratedColumn<DateTime>(
        'certificado_validade',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cnpj,
    razaoSocial,
    nomeFantasia,
    inscricaoEstadual,
    inscricaoMunicipal,
    crt,
    logradouro,
    numero,
    complemento,
    bairro,
    codigoMunicipio,
    municipio,
    uf,
    cep,
    telefone,
    csc,
    cscId,
    ambiente,
    serie,
    proximoNumero,
    certificadoPath,
    certificadoBytes,
    certificadoSenha,
    certificadoValidade,
    ativo,
    criadoEm,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'empresas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Empresa> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cnpj')) {
      context.handle(
        _cnpjMeta,
        cnpj.isAcceptableOrUnknown(data['cnpj']!, _cnpjMeta),
      );
    } else if (isInserting) {
      context.missing(_cnpjMeta);
    }
    if (data.containsKey('razao_social')) {
      context.handle(
        _razaoSocialMeta,
        razaoSocial.isAcceptableOrUnknown(
          data['razao_social']!,
          _razaoSocialMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_razaoSocialMeta);
    }
    if (data.containsKey('nome_fantasia')) {
      context.handle(
        _nomeFantasiaMeta,
        nomeFantasia.isAcceptableOrUnknown(
          data['nome_fantasia']!,
          _nomeFantasiaMeta,
        ),
      );
    }
    if (data.containsKey('inscricao_estadual')) {
      context.handle(
        _inscricaoEstadualMeta,
        inscricaoEstadual.isAcceptableOrUnknown(
          data['inscricao_estadual']!,
          _inscricaoEstadualMeta,
        ),
      );
    }
    if (data.containsKey('inscricao_municipal')) {
      context.handle(
        _inscricaoMunicipalMeta,
        inscricaoMunicipal.isAcceptableOrUnknown(
          data['inscricao_municipal']!,
          _inscricaoMunicipalMeta,
        ),
      );
    }
    if (data.containsKey('crt')) {
      context.handle(
        _crtMeta,
        crt.isAcceptableOrUnknown(data['crt']!, _crtMeta),
      );
    }
    if (data.containsKey('logradouro')) {
      context.handle(
        _logradouroMeta,
        logradouro.isAcceptableOrUnknown(data['logradouro']!, _logradouroMeta),
      );
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    }
    if (data.containsKey('complemento')) {
      context.handle(
        _complementoMeta,
        complemento.isAcceptableOrUnknown(
          data['complemento']!,
          _complementoMeta,
        ),
      );
    }
    if (data.containsKey('bairro')) {
      context.handle(
        _bairroMeta,
        bairro.isAcceptableOrUnknown(data['bairro']!, _bairroMeta),
      );
    }
    if (data.containsKey('codigo_municipio')) {
      context.handle(
        _codigoMunicipioMeta,
        codigoMunicipio.isAcceptableOrUnknown(
          data['codigo_municipio']!,
          _codigoMunicipioMeta,
        ),
      );
    }
    if (data.containsKey('municipio')) {
      context.handle(
        _municipioMeta,
        municipio.isAcceptableOrUnknown(data['municipio']!, _municipioMeta),
      );
    }
    if (data.containsKey('uf')) {
      context.handle(_ufMeta, uf.isAcceptableOrUnknown(data['uf']!, _ufMeta));
    }
    if (data.containsKey('cep')) {
      context.handle(
        _cepMeta,
        cep.isAcceptableOrUnknown(data['cep']!, _cepMeta),
      );
    }
    if (data.containsKey('telefone')) {
      context.handle(
        _telefoneMeta,
        telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta),
      );
    }
    if (data.containsKey('csc')) {
      context.handle(
        _cscMeta,
        csc.isAcceptableOrUnknown(data['csc']!, _cscMeta),
      );
    }
    if (data.containsKey('csc_id')) {
      context.handle(
        _cscIdMeta,
        cscId.isAcceptableOrUnknown(data['csc_id']!, _cscIdMeta),
      );
    }
    if (data.containsKey('ambiente')) {
      context.handle(
        _ambienteMeta,
        ambiente.isAcceptableOrUnknown(data['ambiente']!, _ambienteMeta),
      );
    }
    if (data.containsKey('serie')) {
      context.handle(
        _serieMeta,
        serie.isAcceptableOrUnknown(data['serie']!, _serieMeta),
      );
    }
    if (data.containsKey('proximo_numero')) {
      context.handle(
        _proximoNumeroMeta,
        proximoNumero.isAcceptableOrUnknown(
          data['proximo_numero']!,
          _proximoNumeroMeta,
        ),
      );
    }
    if (data.containsKey('certificado_path')) {
      context.handle(
        _certificadoPathMeta,
        certificadoPath.isAcceptableOrUnknown(
          data['certificado_path']!,
          _certificadoPathMeta,
        ),
      );
    }
    if (data.containsKey('certificado_bytes')) {
      context.handle(
        _certificadoBytesMeta,
        certificadoBytes.isAcceptableOrUnknown(
          data['certificado_bytes']!,
          _certificadoBytesMeta,
        ),
      );
    }
    if (data.containsKey('certificado_senha')) {
      context.handle(
        _certificadoSenhaMeta,
        certificadoSenha.isAcceptableOrUnknown(
          data['certificado_senha']!,
          _certificadoSenhaMeta,
        ),
      );
    }
    if (data.containsKey('certificado_validade')) {
      context.handle(
        _certificadoValidadeMeta,
        certificadoValidade.isAcceptableOrUnknown(
          data['certificado_validade']!,
          _certificadoValidadeMeta,
        ),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Empresa map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Empresa(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      cnpj:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}cnpj'],
          )!,
      razaoSocial:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}razao_social'],
          )!,
      nomeFantasia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome_fantasia'],
      ),
      inscricaoEstadual: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inscricao_estadual'],
      ),
      inscricaoMunicipal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inscricao_municipal'],
      ),
      crt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}crt'],
          )!,
      logradouro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logradouro'],
      ),
      numero: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero'],
      ),
      complemento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complemento'],
      ),
      bairro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bairro'],
      ),
      codigoMunicipio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_municipio'],
      ),
      municipio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}municipio'],
      ),
      uf:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}uf'],
          )!,
      cep: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cep'],
      ),
      telefone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefone'],
      ),
      csc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}csc'],
      ),
      cscId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}csc_id'],
      ),
      ambiente:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}ambiente'],
          )!,
      serie:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}serie'],
          )!,
      proximoNumero:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}proximo_numero'],
          )!,
      certificadoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}certificado_path'],
      ),
      certificadoBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}certificado_bytes'],
      ),
      certificadoSenha: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}certificado_senha'],
      ),
      certificadoValidade: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}certificado_validade'],
      ),
      ativo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}ativo'],
          )!,
      criadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}criado_em'],
          )!,
      atualizadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}atualizado_em'],
          )!,
    );
  }

  @override
  $EmpresasTable createAlias(String alias) {
    return $EmpresasTable(attachedDatabase, alias);
  }
}

class Empresa extends DataClass implements Insertable<Empresa> {
  final int id;
  final String cnpj;
  final String razaoSocial;
  final String? nomeFantasia;
  final String? inscricaoEstadual;
  final String? inscricaoMunicipal;
  final int crt;
  final String? logradouro;
  final String? numero;
  final String? complemento;
  final String? bairro;
  final String? codigoMunicipio;
  final String? municipio;
  final String uf;
  final String? cep;
  final String? telefone;
  final String? csc;
  final String? cscId;
  final int ambiente;
  final int serie;
  final int proximoNumero;
  final String? certificadoPath;
  final Uint8List? certificadoBytes;
  final String? certificadoSenha;
  final DateTime? certificadoValidade;
  final bool ativo;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  const Empresa({
    required this.id,
    required this.cnpj,
    required this.razaoSocial,
    this.nomeFantasia,
    this.inscricaoEstadual,
    this.inscricaoMunicipal,
    required this.crt,
    this.logradouro,
    this.numero,
    this.complemento,
    this.bairro,
    this.codigoMunicipio,
    this.municipio,
    required this.uf,
    this.cep,
    this.telefone,
    this.csc,
    this.cscId,
    required this.ambiente,
    required this.serie,
    required this.proximoNumero,
    this.certificadoPath,
    this.certificadoBytes,
    this.certificadoSenha,
    this.certificadoValidade,
    required this.ativo,
    required this.criadoEm,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cnpj'] = Variable<String>(cnpj);
    map['razao_social'] = Variable<String>(razaoSocial);
    if (!nullToAbsent || nomeFantasia != null) {
      map['nome_fantasia'] = Variable<String>(nomeFantasia);
    }
    if (!nullToAbsent || inscricaoEstadual != null) {
      map['inscricao_estadual'] = Variable<String>(inscricaoEstadual);
    }
    if (!nullToAbsent || inscricaoMunicipal != null) {
      map['inscricao_municipal'] = Variable<String>(inscricaoMunicipal);
    }
    map['crt'] = Variable<int>(crt);
    if (!nullToAbsent || logradouro != null) {
      map['logradouro'] = Variable<String>(logradouro);
    }
    if (!nullToAbsent || numero != null) {
      map['numero'] = Variable<String>(numero);
    }
    if (!nullToAbsent || complemento != null) {
      map['complemento'] = Variable<String>(complemento);
    }
    if (!nullToAbsent || bairro != null) {
      map['bairro'] = Variable<String>(bairro);
    }
    if (!nullToAbsent || codigoMunicipio != null) {
      map['codigo_municipio'] = Variable<String>(codigoMunicipio);
    }
    if (!nullToAbsent || municipio != null) {
      map['municipio'] = Variable<String>(municipio);
    }
    map['uf'] = Variable<String>(uf);
    if (!nullToAbsent || cep != null) {
      map['cep'] = Variable<String>(cep);
    }
    if (!nullToAbsent || telefone != null) {
      map['telefone'] = Variable<String>(telefone);
    }
    if (!nullToAbsent || csc != null) {
      map['csc'] = Variable<String>(csc);
    }
    if (!nullToAbsent || cscId != null) {
      map['csc_id'] = Variable<String>(cscId);
    }
    map['ambiente'] = Variable<int>(ambiente);
    map['serie'] = Variable<int>(serie);
    map['proximo_numero'] = Variable<int>(proximoNumero);
    if (!nullToAbsent || certificadoPath != null) {
      map['certificado_path'] = Variable<String>(certificadoPath);
    }
    if (!nullToAbsent || certificadoBytes != null) {
      map['certificado_bytes'] = Variable<Uint8List>(certificadoBytes);
    }
    if (!nullToAbsent || certificadoSenha != null) {
      map['certificado_senha'] = Variable<String>(certificadoSenha);
    }
    if (!nullToAbsent || certificadoValidade != null) {
      map['certificado_validade'] = Variable<DateTime>(certificadoValidade);
    }
    map['ativo'] = Variable<bool>(ativo);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  EmpresasCompanion toCompanion(bool nullToAbsent) {
    return EmpresasCompanion(
      id: Value(id),
      cnpj: Value(cnpj),
      razaoSocial: Value(razaoSocial),
      nomeFantasia:
          nomeFantasia == null && nullToAbsent
              ? const Value.absent()
              : Value(nomeFantasia),
      inscricaoEstadual:
          inscricaoEstadual == null && nullToAbsent
              ? const Value.absent()
              : Value(inscricaoEstadual),
      inscricaoMunicipal:
          inscricaoMunicipal == null && nullToAbsent
              ? const Value.absent()
              : Value(inscricaoMunicipal),
      crt: Value(crt),
      logradouro:
          logradouro == null && nullToAbsent
              ? const Value.absent()
              : Value(logradouro),
      numero:
          numero == null && nullToAbsent ? const Value.absent() : Value(numero),
      complemento:
          complemento == null && nullToAbsent
              ? const Value.absent()
              : Value(complemento),
      bairro:
          bairro == null && nullToAbsent ? const Value.absent() : Value(bairro),
      codigoMunicipio:
          codigoMunicipio == null && nullToAbsent
              ? const Value.absent()
              : Value(codigoMunicipio),
      municipio:
          municipio == null && nullToAbsent
              ? const Value.absent()
              : Value(municipio),
      uf: Value(uf),
      cep: cep == null && nullToAbsent ? const Value.absent() : Value(cep),
      telefone:
          telefone == null && nullToAbsent
              ? const Value.absent()
              : Value(telefone),
      csc: csc == null && nullToAbsent ? const Value.absent() : Value(csc),
      cscId:
          cscId == null && nullToAbsent ? const Value.absent() : Value(cscId),
      ambiente: Value(ambiente),
      serie: Value(serie),
      proximoNumero: Value(proximoNumero),
      certificadoPath:
          certificadoPath == null && nullToAbsent
              ? const Value.absent()
              : Value(certificadoPath),
      certificadoBytes:
          certificadoBytes == null && nullToAbsent
              ? const Value.absent()
              : Value(certificadoBytes),
      certificadoSenha:
          certificadoSenha == null && nullToAbsent
              ? const Value.absent()
              : Value(certificadoSenha),
      certificadoValidade:
          certificadoValidade == null && nullToAbsent
              ? const Value.absent()
              : Value(certificadoValidade),
      ativo: Value(ativo),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory Empresa.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Empresa(
      id: serializer.fromJson<int>(json['id']),
      cnpj: serializer.fromJson<String>(json['cnpj']),
      razaoSocial: serializer.fromJson<String>(json['razaoSocial']),
      nomeFantasia: serializer.fromJson<String?>(json['nomeFantasia']),
      inscricaoEstadual: serializer.fromJson<String?>(
        json['inscricaoEstadual'],
      ),
      inscricaoMunicipal: serializer.fromJson<String?>(
        json['inscricaoMunicipal'],
      ),
      crt: serializer.fromJson<int>(json['crt']),
      logradouro: serializer.fromJson<String?>(json['logradouro']),
      numero: serializer.fromJson<String?>(json['numero']),
      complemento: serializer.fromJson<String?>(json['complemento']),
      bairro: serializer.fromJson<String?>(json['bairro']),
      codigoMunicipio: serializer.fromJson<String?>(json['codigoMunicipio']),
      municipio: serializer.fromJson<String?>(json['municipio']),
      uf: serializer.fromJson<String>(json['uf']),
      cep: serializer.fromJson<String?>(json['cep']),
      telefone: serializer.fromJson<String?>(json['telefone']),
      csc: serializer.fromJson<String?>(json['csc']),
      cscId: serializer.fromJson<String?>(json['cscId']),
      ambiente: serializer.fromJson<int>(json['ambiente']),
      serie: serializer.fromJson<int>(json['serie']),
      proximoNumero: serializer.fromJson<int>(json['proximoNumero']),
      certificadoPath: serializer.fromJson<String?>(json['certificadoPath']),
      certificadoBytes: serializer.fromJson<Uint8List?>(
        json['certificadoBytes'],
      ),
      certificadoSenha: serializer.fromJson<String?>(json['certificadoSenha']),
      certificadoValidade: serializer.fromJson<DateTime?>(
        json['certificadoValidade'],
      ),
      ativo: serializer.fromJson<bool>(json['ativo']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cnpj': serializer.toJson<String>(cnpj),
      'razaoSocial': serializer.toJson<String>(razaoSocial),
      'nomeFantasia': serializer.toJson<String?>(nomeFantasia),
      'inscricaoEstadual': serializer.toJson<String?>(inscricaoEstadual),
      'inscricaoMunicipal': serializer.toJson<String?>(inscricaoMunicipal),
      'crt': serializer.toJson<int>(crt),
      'logradouro': serializer.toJson<String?>(logradouro),
      'numero': serializer.toJson<String?>(numero),
      'complemento': serializer.toJson<String?>(complemento),
      'bairro': serializer.toJson<String?>(bairro),
      'codigoMunicipio': serializer.toJson<String?>(codigoMunicipio),
      'municipio': serializer.toJson<String?>(municipio),
      'uf': serializer.toJson<String>(uf),
      'cep': serializer.toJson<String?>(cep),
      'telefone': serializer.toJson<String?>(telefone),
      'csc': serializer.toJson<String?>(csc),
      'cscId': serializer.toJson<String?>(cscId),
      'ambiente': serializer.toJson<int>(ambiente),
      'serie': serializer.toJson<int>(serie),
      'proximoNumero': serializer.toJson<int>(proximoNumero),
      'certificadoPath': serializer.toJson<String?>(certificadoPath),
      'certificadoBytes': serializer.toJson<Uint8List?>(certificadoBytes),
      'certificadoSenha': serializer.toJson<String?>(certificadoSenha),
      'certificadoValidade': serializer.toJson<DateTime?>(certificadoValidade),
      'ativo': serializer.toJson<bool>(ativo),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  Empresa copyWith({
    int? id,
    String? cnpj,
    String? razaoSocial,
    Value<String?> nomeFantasia = const Value.absent(),
    Value<String?> inscricaoEstadual = const Value.absent(),
    Value<String?> inscricaoMunicipal = const Value.absent(),
    int? crt,
    Value<String?> logradouro = const Value.absent(),
    Value<String?> numero = const Value.absent(),
    Value<String?> complemento = const Value.absent(),
    Value<String?> bairro = const Value.absent(),
    Value<String?> codigoMunicipio = const Value.absent(),
    Value<String?> municipio = const Value.absent(),
    String? uf,
    Value<String?> cep = const Value.absent(),
    Value<String?> telefone = const Value.absent(),
    Value<String?> csc = const Value.absent(),
    Value<String?> cscId = const Value.absent(),
    int? ambiente,
    int? serie,
    int? proximoNumero,
    Value<String?> certificadoPath = const Value.absent(),
    Value<Uint8List?> certificadoBytes = const Value.absent(),
    Value<String?> certificadoSenha = const Value.absent(),
    Value<DateTime?> certificadoValidade = const Value.absent(),
    bool? ativo,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
  }) => Empresa(
    id: id ?? this.id,
    cnpj: cnpj ?? this.cnpj,
    razaoSocial: razaoSocial ?? this.razaoSocial,
    nomeFantasia: nomeFantasia.present ? nomeFantasia.value : this.nomeFantasia,
    inscricaoEstadual:
        inscricaoEstadual.present
            ? inscricaoEstadual.value
            : this.inscricaoEstadual,
    inscricaoMunicipal:
        inscricaoMunicipal.present
            ? inscricaoMunicipal.value
            : this.inscricaoMunicipal,
    crt: crt ?? this.crt,
    logradouro: logradouro.present ? logradouro.value : this.logradouro,
    numero: numero.present ? numero.value : this.numero,
    complemento: complemento.present ? complemento.value : this.complemento,
    bairro: bairro.present ? bairro.value : this.bairro,
    codigoMunicipio:
        codigoMunicipio.present ? codigoMunicipio.value : this.codigoMunicipio,
    municipio: municipio.present ? municipio.value : this.municipio,
    uf: uf ?? this.uf,
    cep: cep.present ? cep.value : this.cep,
    telefone: telefone.present ? telefone.value : this.telefone,
    csc: csc.present ? csc.value : this.csc,
    cscId: cscId.present ? cscId.value : this.cscId,
    ambiente: ambiente ?? this.ambiente,
    serie: serie ?? this.serie,
    proximoNumero: proximoNumero ?? this.proximoNumero,
    certificadoPath:
        certificadoPath.present ? certificadoPath.value : this.certificadoPath,
    certificadoBytes:
        certificadoBytes.present
            ? certificadoBytes.value
            : this.certificadoBytes,
    certificadoSenha:
        certificadoSenha.present
            ? certificadoSenha.value
            : this.certificadoSenha,
    certificadoValidade:
        certificadoValidade.present
            ? certificadoValidade.value
            : this.certificadoValidade,
    ativo: ativo ?? this.ativo,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  Empresa copyWithCompanion(EmpresasCompanion data) {
    return Empresa(
      id: data.id.present ? data.id.value : this.id,
      cnpj: data.cnpj.present ? data.cnpj.value : this.cnpj,
      razaoSocial:
          data.razaoSocial.present ? data.razaoSocial.value : this.razaoSocial,
      nomeFantasia:
          data.nomeFantasia.present
              ? data.nomeFantasia.value
              : this.nomeFantasia,
      inscricaoEstadual:
          data.inscricaoEstadual.present
              ? data.inscricaoEstadual.value
              : this.inscricaoEstadual,
      inscricaoMunicipal:
          data.inscricaoMunicipal.present
              ? data.inscricaoMunicipal.value
              : this.inscricaoMunicipal,
      crt: data.crt.present ? data.crt.value : this.crt,
      logradouro:
          data.logradouro.present ? data.logradouro.value : this.logradouro,
      numero: data.numero.present ? data.numero.value : this.numero,
      complemento:
          data.complemento.present ? data.complemento.value : this.complemento,
      bairro: data.bairro.present ? data.bairro.value : this.bairro,
      codigoMunicipio:
          data.codigoMunicipio.present
              ? data.codigoMunicipio.value
              : this.codigoMunicipio,
      municipio: data.municipio.present ? data.municipio.value : this.municipio,
      uf: data.uf.present ? data.uf.value : this.uf,
      cep: data.cep.present ? data.cep.value : this.cep,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      csc: data.csc.present ? data.csc.value : this.csc,
      cscId: data.cscId.present ? data.cscId.value : this.cscId,
      ambiente: data.ambiente.present ? data.ambiente.value : this.ambiente,
      serie: data.serie.present ? data.serie.value : this.serie,
      proximoNumero:
          data.proximoNumero.present
              ? data.proximoNumero.value
              : this.proximoNumero,
      certificadoPath:
          data.certificadoPath.present
              ? data.certificadoPath.value
              : this.certificadoPath,
      certificadoBytes:
          data.certificadoBytes.present
              ? data.certificadoBytes.value
              : this.certificadoBytes,
      certificadoSenha:
          data.certificadoSenha.present
              ? data.certificadoSenha.value
              : this.certificadoSenha,
      certificadoValidade:
          data.certificadoValidade.present
              ? data.certificadoValidade.value
              : this.certificadoValidade,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm:
          data.atualizadoEm.present
              ? data.atualizadoEm.value
              : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Empresa(')
          ..write('id: $id, ')
          ..write('cnpj: $cnpj, ')
          ..write('razaoSocial: $razaoSocial, ')
          ..write('nomeFantasia: $nomeFantasia, ')
          ..write('inscricaoEstadual: $inscricaoEstadual, ')
          ..write('inscricaoMunicipal: $inscricaoMunicipal, ')
          ..write('crt: $crt, ')
          ..write('logradouro: $logradouro, ')
          ..write('numero: $numero, ')
          ..write('complemento: $complemento, ')
          ..write('bairro: $bairro, ')
          ..write('codigoMunicipio: $codigoMunicipio, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('cep: $cep, ')
          ..write('telefone: $telefone, ')
          ..write('csc: $csc, ')
          ..write('cscId: $cscId, ')
          ..write('ambiente: $ambiente, ')
          ..write('serie: $serie, ')
          ..write('proximoNumero: $proximoNumero, ')
          ..write('certificadoPath: $certificadoPath, ')
          ..write('certificadoBytes: $certificadoBytes, ')
          ..write('certificadoSenha: $certificadoSenha, ')
          ..write('certificadoValidade: $certificadoValidade, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    cnpj,
    razaoSocial,
    nomeFantasia,
    inscricaoEstadual,
    inscricaoMunicipal,
    crt,
    logradouro,
    numero,
    complemento,
    bairro,
    codigoMunicipio,
    municipio,
    uf,
    cep,
    telefone,
    csc,
    cscId,
    ambiente,
    serie,
    proximoNumero,
    certificadoPath,
    $driftBlobEquality.hash(certificadoBytes),
    certificadoSenha,
    certificadoValidade,
    ativo,
    criadoEm,
    atualizadoEm,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Empresa &&
          other.id == this.id &&
          other.cnpj == this.cnpj &&
          other.razaoSocial == this.razaoSocial &&
          other.nomeFantasia == this.nomeFantasia &&
          other.inscricaoEstadual == this.inscricaoEstadual &&
          other.inscricaoMunicipal == this.inscricaoMunicipal &&
          other.crt == this.crt &&
          other.logradouro == this.logradouro &&
          other.numero == this.numero &&
          other.complemento == this.complemento &&
          other.bairro == this.bairro &&
          other.codigoMunicipio == this.codigoMunicipio &&
          other.municipio == this.municipio &&
          other.uf == this.uf &&
          other.cep == this.cep &&
          other.telefone == this.telefone &&
          other.csc == this.csc &&
          other.cscId == this.cscId &&
          other.ambiente == this.ambiente &&
          other.serie == this.serie &&
          other.proximoNumero == this.proximoNumero &&
          other.certificadoPath == this.certificadoPath &&
          $driftBlobEquality.equals(
            other.certificadoBytes,
            this.certificadoBytes,
          ) &&
          other.certificadoSenha == this.certificadoSenha &&
          other.certificadoValidade == this.certificadoValidade &&
          other.ativo == this.ativo &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm);
}

class EmpresasCompanion extends UpdateCompanion<Empresa> {
  final Value<int> id;
  final Value<String> cnpj;
  final Value<String> razaoSocial;
  final Value<String?> nomeFantasia;
  final Value<String?> inscricaoEstadual;
  final Value<String?> inscricaoMunicipal;
  final Value<int> crt;
  final Value<String?> logradouro;
  final Value<String?> numero;
  final Value<String?> complemento;
  final Value<String?> bairro;
  final Value<String?> codigoMunicipio;
  final Value<String?> municipio;
  final Value<String> uf;
  final Value<String?> cep;
  final Value<String?> telefone;
  final Value<String?> csc;
  final Value<String?> cscId;
  final Value<int> ambiente;
  final Value<int> serie;
  final Value<int> proximoNumero;
  final Value<String?> certificadoPath;
  final Value<Uint8List?> certificadoBytes;
  final Value<String?> certificadoSenha;
  final Value<DateTime?> certificadoValidade;
  final Value<bool> ativo;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  const EmpresasCompanion({
    this.id = const Value.absent(),
    this.cnpj = const Value.absent(),
    this.razaoSocial = const Value.absent(),
    this.nomeFantasia = const Value.absent(),
    this.inscricaoEstadual = const Value.absent(),
    this.inscricaoMunicipal = const Value.absent(),
    this.crt = const Value.absent(),
    this.logradouro = const Value.absent(),
    this.numero = const Value.absent(),
    this.complemento = const Value.absent(),
    this.bairro = const Value.absent(),
    this.codigoMunicipio = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.cep = const Value.absent(),
    this.telefone = const Value.absent(),
    this.csc = const Value.absent(),
    this.cscId = const Value.absent(),
    this.ambiente = const Value.absent(),
    this.serie = const Value.absent(),
    this.proximoNumero = const Value.absent(),
    this.certificadoPath = const Value.absent(),
    this.certificadoBytes = const Value.absent(),
    this.certificadoSenha = const Value.absent(),
    this.certificadoValidade = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  EmpresasCompanion.insert({
    this.id = const Value.absent(),
    required String cnpj,
    required String razaoSocial,
    this.nomeFantasia = const Value.absent(),
    this.inscricaoEstadual = const Value.absent(),
    this.inscricaoMunicipal = const Value.absent(),
    this.crt = const Value.absent(),
    this.logradouro = const Value.absent(),
    this.numero = const Value.absent(),
    this.complemento = const Value.absent(),
    this.bairro = const Value.absent(),
    this.codigoMunicipio = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.cep = const Value.absent(),
    this.telefone = const Value.absent(),
    this.csc = const Value.absent(),
    this.cscId = const Value.absent(),
    this.ambiente = const Value.absent(),
    this.serie = const Value.absent(),
    this.proximoNumero = const Value.absent(),
    this.certificadoPath = const Value.absent(),
    this.certificadoBytes = const Value.absent(),
    this.certificadoSenha = const Value.absent(),
    this.certificadoValidade = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : cnpj = Value(cnpj),
       razaoSocial = Value(razaoSocial);
  static Insertable<Empresa> custom({
    Expression<int>? id,
    Expression<String>? cnpj,
    Expression<String>? razaoSocial,
    Expression<String>? nomeFantasia,
    Expression<String>? inscricaoEstadual,
    Expression<String>? inscricaoMunicipal,
    Expression<int>? crt,
    Expression<String>? logradouro,
    Expression<String>? numero,
    Expression<String>? complemento,
    Expression<String>? bairro,
    Expression<String>? codigoMunicipio,
    Expression<String>? municipio,
    Expression<String>? uf,
    Expression<String>? cep,
    Expression<String>? telefone,
    Expression<String>? csc,
    Expression<String>? cscId,
    Expression<int>? ambiente,
    Expression<int>? serie,
    Expression<int>? proximoNumero,
    Expression<String>? certificadoPath,
    Expression<Uint8List>? certificadoBytes,
    Expression<String>? certificadoSenha,
    Expression<DateTime>? certificadoValidade,
    Expression<bool>? ativo,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cnpj != null) 'cnpj': cnpj,
      if (razaoSocial != null) 'razao_social': razaoSocial,
      if (nomeFantasia != null) 'nome_fantasia': nomeFantasia,
      if (inscricaoEstadual != null) 'inscricao_estadual': inscricaoEstadual,
      if (inscricaoMunicipal != null) 'inscricao_municipal': inscricaoMunicipal,
      if (crt != null) 'crt': crt,
      if (logradouro != null) 'logradouro': logradouro,
      if (numero != null) 'numero': numero,
      if (complemento != null) 'complemento': complemento,
      if (bairro != null) 'bairro': bairro,
      if (codigoMunicipio != null) 'codigo_municipio': codigoMunicipio,
      if (municipio != null) 'municipio': municipio,
      if (uf != null) 'uf': uf,
      if (cep != null) 'cep': cep,
      if (telefone != null) 'telefone': telefone,
      if (csc != null) 'csc': csc,
      if (cscId != null) 'csc_id': cscId,
      if (ambiente != null) 'ambiente': ambiente,
      if (serie != null) 'serie': serie,
      if (proximoNumero != null) 'proximo_numero': proximoNumero,
      if (certificadoPath != null) 'certificado_path': certificadoPath,
      if (certificadoBytes != null) 'certificado_bytes': certificadoBytes,
      if (certificadoSenha != null) 'certificado_senha': certificadoSenha,
      if (certificadoValidade != null)
        'certificado_validade': certificadoValidade,
      if (ativo != null) 'ativo': ativo,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  EmpresasCompanion copyWith({
    Value<int>? id,
    Value<String>? cnpj,
    Value<String>? razaoSocial,
    Value<String?>? nomeFantasia,
    Value<String?>? inscricaoEstadual,
    Value<String?>? inscricaoMunicipal,
    Value<int>? crt,
    Value<String?>? logradouro,
    Value<String?>? numero,
    Value<String?>? complemento,
    Value<String?>? bairro,
    Value<String?>? codigoMunicipio,
    Value<String?>? municipio,
    Value<String>? uf,
    Value<String?>? cep,
    Value<String?>? telefone,
    Value<String?>? csc,
    Value<String?>? cscId,
    Value<int>? ambiente,
    Value<int>? serie,
    Value<int>? proximoNumero,
    Value<String?>? certificadoPath,
    Value<Uint8List?>? certificadoBytes,
    Value<String?>? certificadoSenha,
    Value<DateTime?>? certificadoValidade,
    Value<bool>? ativo,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
  }) {
    return EmpresasCompanion(
      id: id ?? this.id,
      cnpj: cnpj ?? this.cnpj,
      razaoSocial: razaoSocial ?? this.razaoSocial,
      nomeFantasia: nomeFantasia ?? this.nomeFantasia,
      inscricaoEstadual: inscricaoEstadual ?? this.inscricaoEstadual,
      inscricaoMunicipal: inscricaoMunicipal ?? this.inscricaoMunicipal,
      crt: crt ?? this.crt,
      logradouro: logradouro ?? this.logradouro,
      numero: numero ?? this.numero,
      complemento: complemento ?? this.complemento,
      bairro: bairro ?? this.bairro,
      codigoMunicipio: codigoMunicipio ?? this.codigoMunicipio,
      municipio: municipio ?? this.municipio,
      uf: uf ?? this.uf,
      cep: cep ?? this.cep,
      telefone: telefone ?? this.telefone,
      csc: csc ?? this.csc,
      cscId: cscId ?? this.cscId,
      ambiente: ambiente ?? this.ambiente,
      serie: serie ?? this.serie,
      proximoNumero: proximoNumero ?? this.proximoNumero,
      certificadoPath: certificadoPath ?? this.certificadoPath,
      certificadoBytes: certificadoBytes ?? this.certificadoBytes,
      certificadoSenha: certificadoSenha ?? this.certificadoSenha,
      certificadoValidade: certificadoValidade ?? this.certificadoValidade,
      ativo: ativo ?? this.ativo,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cnpj.present) {
      map['cnpj'] = Variable<String>(cnpj.value);
    }
    if (razaoSocial.present) {
      map['razao_social'] = Variable<String>(razaoSocial.value);
    }
    if (nomeFantasia.present) {
      map['nome_fantasia'] = Variable<String>(nomeFantasia.value);
    }
    if (inscricaoEstadual.present) {
      map['inscricao_estadual'] = Variable<String>(inscricaoEstadual.value);
    }
    if (inscricaoMunicipal.present) {
      map['inscricao_municipal'] = Variable<String>(inscricaoMunicipal.value);
    }
    if (crt.present) {
      map['crt'] = Variable<int>(crt.value);
    }
    if (logradouro.present) {
      map['logradouro'] = Variable<String>(logradouro.value);
    }
    if (numero.present) {
      map['numero'] = Variable<String>(numero.value);
    }
    if (complemento.present) {
      map['complemento'] = Variable<String>(complemento.value);
    }
    if (bairro.present) {
      map['bairro'] = Variable<String>(bairro.value);
    }
    if (codigoMunicipio.present) {
      map['codigo_municipio'] = Variable<String>(codigoMunicipio.value);
    }
    if (municipio.present) {
      map['municipio'] = Variable<String>(municipio.value);
    }
    if (uf.present) {
      map['uf'] = Variable<String>(uf.value);
    }
    if (cep.present) {
      map['cep'] = Variable<String>(cep.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (csc.present) {
      map['csc'] = Variable<String>(csc.value);
    }
    if (cscId.present) {
      map['csc_id'] = Variable<String>(cscId.value);
    }
    if (ambiente.present) {
      map['ambiente'] = Variable<int>(ambiente.value);
    }
    if (serie.present) {
      map['serie'] = Variable<int>(serie.value);
    }
    if (proximoNumero.present) {
      map['proximo_numero'] = Variable<int>(proximoNumero.value);
    }
    if (certificadoPath.present) {
      map['certificado_path'] = Variable<String>(certificadoPath.value);
    }
    if (certificadoBytes.present) {
      map['certificado_bytes'] = Variable<Uint8List>(certificadoBytes.value);
    }
    if (certificadoSenha.present) {
      map['certificado_senha'] = Variable<String>(certificadoSenha.value);
    }
    if (certificadoValidade.present) {
      map['certificado_validade'] = Variable<DateTime>(
        certificadoValidade.value,
      );
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmpresasCompanion(')
          ..write('id: $id, ')
          ..write('cnpj: $cnpj, ')
          ..write('razaoSocial: $razaoSocial, ')
          ..write('nomeFantasia: $nomeFantasia, ')
          ..write('inscricaoEstadual: $inscricaoEstadual, ')
          ..write('inscricaoMunicipal: $inscricaoMunicipal, ')
          ..write('crt: $crt, ')
          ..write('logradouro: $logradouro, ')
          ..write('numero: $numero, ')
          ..write('complemento: $complemento, ')
          ..write('bairro: $bairro, ')
          ..write('codigoMunicipio: $codigoMunicipio, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('cep: $cep, ')
          ..write('telefone: $telefone, ')
          ..write('csc: $csc, ')
          ..write('cscId: $cscId, ')
          ..write('ambiente: $ambiente, ')
          ..write('serie: $serie, ')
          ..write('proximoNumero: $proximoNumero, ')
          ..write('certificadoPath: $certificadoPath, ')
          ..write('certificadoBytes: $certificadoBytes, ')
          ..write('certificadoSenha: $certificadoSenha, ')
          ..write('certificadoValidade: $certificadoValidade, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $GruposTributacaoTable extends GruposTributacao
    with TableInfo<$GruposTributacaoTable, GruposTributacaoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GruposTributacaoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _icmsOrigemMeta = const VerificationMeta(
    'icmsOrigem',
  );
  @override
  late final GeneratedColumn<int> icmsOrigem = GeneratedColumn<int>(
    'icms_origem',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _icmsCstMeta = const VerificationMeta(
    'icmsCst',
  );
  @override
  late final GeneratedColumn<String> icmsCst = GeneratedColumn<String>(
    'icms_cst',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('00'),
  );
  static const VerificationMeta _icmsAliquotaMeta = const VerificationMeta(
    'icmsAliquota',
  );
  @override
  late final GeneratedColumn<double> icmsAliquota = GeneratedColumn<double>(
    'icms_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _icmsReducaoMeta = const VerificationMeta(
    'icmsReducao',
  );
  @override
  late final GeneratedColumn<double> icmsReducao = GeneratedColumn<double>(
    'icms_reducao',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _icmsStAliquotaMeta = const VerificationMeta(
    'icmsStAliquota',
  );
  @override
  late final GeneratedColumn<double> icmsStAliquota = GeneratedColumn<double>(
    'icms_st_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _icmsStMvaMeta = const VerificationMeta(
    'icmsStMva',
  );
  @override
  late final GeneratedColumn<double> icmsStMva = GeneratedColumn<double>(
    'icms_st_mva',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _pisCstMeta = const VerificationMeta('pisCst');
  @override
  late final GeneratedColumn<String> pisCst = GeneratedColumn<String>(
    'pis_cst',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('07'),
  );
  static const VerificationMeta _pisAliquotaMeta = const VerificationMeta(
    'pisAliquota',
  );
  @override
  late final GeneratedColumn<double> pisAliquota = GeneratedColumn<double>(
    'pis_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _cofinsCstMeta = const VerificationMeta(
    'cofinsCst',
  );
  @override
  late final GeneratedColumn<String> cofinsCst = GeneratedColumn<String>(
    'cofins_cst',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('07'),
  );
  static const VerificationMeta _cofinsAliquotaMeta = const VerificationMeta(
    'cofinsAliquota',
  );
  @override
  late final GeneratedColumn<double> cofinsAliquota = GeneratedColumn<double>(
    'cofins_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _ipiCstMeta = const VerificationMeta('ipiCst');
  @override
  late final GeneratedColumn<String> ipiCst = GeneratedColumn<String>(
    'ipi_cst',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('99'),
  );
  static const VerificationMeta _ipiAliquotaMeta = const VerificationMeta(
    'ipiAliquota',
  );
  @override
  late final GeneratedColumn<double> ipiAliquota = GeneratedColumn<double>(
    'ipi_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _cfopDentroEstadoMeta = const VerificationMeta(
    'cfopDentroEstado',
  );
  @override
  late final GeneratedColumn<String> cfopDentroEstado = GeneratedColumn<String>(
    'cfop_dentro_estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('5102'),
  );
  static const VerificationMeta _cfopForaEstadoMeta = const VerificationMeta(
    'cfopForaEstado',
  );
  @override
  late final GeneratedColumn<String> cfopForaEstado = GeneratedColumn<String>(
    'cfop_fora_estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('6102'),
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    icmsOrigem,
    icmsCst,
    icmsAliquota,
    icmsReducao,
    icmsStAliquota,
    icmsStMva,
    pisCst,
    pisAliquota,
    cofinsCst,
    cofinsAliquota,
    ipiCst,
    ipiAliquota,
    cfopDentroEstado,
    cfopForaEstado,
    ativo,
    criadoEm,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grupos_tributacao';
  @override
  VerificationContext validateIntegrity(
    Insertable<GruposTributacaoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('icms_origem')) {
      context.handle(
        _icmsOrigemMeta,
        icmsOrigem.isAcceptableOrUnknown(data['icms_origem']!, _icmsOrigemMeta),
      );
    }
    if (data.containsKey('icms_cst')) {
      context.handle(
        _icmsCstMeta,
        icmsCst.isAcceptableOrUnknown(data['icms_cst']!, _icmsCstMeta),
      );
    }
    if (data.containsKey('icms_aliquota')) {
      context.handle(
        _icmsAliquotaMeta,
        icmsAliquota.isAcceptableOrUnknown(
          data['icms_aliquota']!,
          _icmsAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('icms_reducao')) {
      context.handle(
        _icmsReducaoMeta,
        icmsReducao.isAcceptableOrUnknown(
          data['icms_reducao']!,
          _icmsReducaoMeta,
        ),
      );
    }
    if (data.containsKey('icms_st_aliquota')) {
      context.handle(
        _icmsStAliquotaMeta,
        icmsStAliquota.isAcceptableOrUnknown(
          data['icms_st_aliquota']!,
          _icmsStAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('icms_st_mva')) {
      context.handle(
        _icmsStMvaMeta,
        icmsStMva.isAcceptableOrUnknown(data['icms_st_mva']!, _icmsStMvaMeta),
      );
    }
    if (data.containsKey('pis_cst')) {
      context.handle(
        _pisCstMeta,
        pisCst.isAcceptableOrUnknown(data['pis_cst']!, _pisCstMeta),
      );
    }
    if (data.containsKey('pis_aliquota')) {
      context.handle(
        _pisAliquotaMeta,
        pisAliquota.isAcceptableOrUnknown(
          data['pis_aliquota']!,
          _pisAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('cofins_cst')) {
      context.handle(
        _cofinsCstMeta,
        cofinsCst.isAcceptableOrUnknown(data['cofins_cst']!, _cofinsCstMeta),
      );
    }
    if (data.containsKey('cofins_aliquota')) {
      context.handle(
        _cofinsAliquotaMeta,
        cofinsAliquota.isAcceptableOrUnknown(
          data['cofins_aliquota']!,
          _cofinsAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('ipi_cst')) {
      context.handle(
        _ipiCstMeta,
        ipiCst.isAcceptableOrUnknown(data['ipi_cst']!, _ipiCstMeta),
      );
    }
    if (data.containsKey('ipi_aliquota')) {
      context.handle(
        _ipiAliquotaMeta,
        ipiAliquota.isAcceptableOrUnknown(
          data['ipi_aliquota']!,
          _ipiAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('cfop_dentro_estado')) {
      context.handle(
        _cfopDentroEstadoMeta,
        cfopDentroEstado.isAcceptableOrUnknown(
          data['cfop_dentro_estado']!,
          _cfopDentroEstadoMeta,
        ),
      );
    }
    if (data.containsKey('cfop_fora_estado')) {
      context.handle(
        _cfopForaEstadoMeta,
        cfopForaEstado.isAcceptableOrUnknown(
          data['cfop_fora_estado']!,
          _cfopForaEstadoMeta,
        ),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GruposTributacaoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GruposTributacaoData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      nome:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}nome'],
          )!,
      icmsOrigem:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}icms_origem'],
          )!,
      icmsCst:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}icms_cst'],
          )!,
      icmsAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}icms_aliquota'],
          )!,
      icmsReducao:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}icms_reducao'],
          )!,
      icmsStAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}icms_st_aliquota'],
          )!,
      icmsStMva:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}icms_st_mva'],
          )!,
      pisCst:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}pis_cst'],
          )!,
      pisAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}pis_aliquota'],
          )!,
      cofinsCst:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}cofins_cst'],
          )!,
      cofinsAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}cofins_aliquota'],
          )!,
      ipiCst:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}ipi_cst'],
          )!,
      ipiAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}ipi_aliquota'],
          )!,
      cfopDentroEstado:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}cfop_dentro_estado'],
          )!,
      cfopForaEstado:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}cfop_fora_estado'],
          )!,
      ativo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}ativo'],
          )!,
      criadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}criado_em'],
          )!,
      atualizadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}atualizado_em'],
          )!,
    );
  }

  @override
  $GruposTributacaoTable createAlias(String alias) {
    return $GruposTributacaoTable(attachedDatabase, alias);
  }
}

class GruposTributacaoData extends DataClass
    implements Insertable<GruposTributacaoData> {
  final int id;
  final String nome;
  final int icmsOrigem;
  final String icmsCst;
  final double icmsAliquota;
  final double icmsReducao;
  final double icmsStAliquota;
  final double icmsStMva;
  final String pisCst;
  final double pisAliquota;
  final String cofinsCst;
  final double cofinsAliquota;
  final String ipiCst;
  final double ipiAliquota;
  final String cfopDentroEstado;
  final String cfopForaEstado;
  final bool ativo;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  const GruposTributacaoData({
    required this.id,
    required this.nome,
    required this.icmsOrigem,
    required this.icmsCst,
    required this.icmsAliquota,
    required this.icmsReducao,
    required this.icmsStAliquota,
    required this.icmsStMva,
    required this.pisCst,
    required this.pisAliquota,
    required this.cofinsCst,
    required this.cofinsAliquota,
    required this.ipiCst,
    required this.ipiAliquota,
    required this.cfopDentroEstado,
    required this.cfopForaEstado,
    required this.ativo,
    required this.criadoEm,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['icms_origem'] = Variable<int>(icmsOrigem);
    map['icms_cst'] = Variable<String>(icmsCst);
    map['icms_aliquota'] = Variable<double>(icmsAliquota);
    map['icms_reducao'] = Variable<double>(icmsReducao);
    map['icms_st_aliquota'] = Variable<double>(icmsStAliquota);
    map['icms_st_mva'] = Variable<double>(icmsStMva);
    map['pis_cst'] = Variable<String>(pisCst);
    map['pis_aliquota'] = Variable<double>(pisAliquota);
    map['cofins_cst'] = Variable<String>(cofinsCst);
    map['cofins_aliquota'] = Variable<double>(cofinsAliquota);
    map['ipi_cst'] = Variable<String>(ipiCst);
    map['ipi_aliquota'] = Variable<double>(ipiAliquota);
    map['cfop_dentro_estado'] = Variable<String>(cfopDentroEstado);
    map['cfop_fora_estado'] = Variable<String>(cfopForaEstado);
    map['ativo'] = Variable<bool>(ativo);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  GruposTributacaoCompanion toCompanion(bool nullToAbsent) {
    return GruposTributacaoCompanion(
      id: Value(id),
      nome: Value(nome),
      icmsOrigem: Value(icmsOrigem),
      icmsCst: Value(icmsCst),
      icmsAliquota: Value(icmsAliquota),
      icmsReducao: Value(icmsReducao),
      icmsStAliquota: Value(icmsStAliquota),
      icmsStMva: Value(icmsStMva),
      pisCst: Value(pisCst),
      pisAliquota: Value(pisAliquota),
      cofinsCst: Value(cofinsCst),
      cofinsAliquota: Value(cofinsAliquota),
      ipiCst: Value(ipiCst),
      ipiAliquota: Value(ipiAliquota),
      cfopDentroEstado: Value(cfopDentroEstado),
      cfopForaEstado: Value(cfopForaEstado),
      ativo: Value(ativo),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory GruposTributacaoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GruposTributacaoData(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      icmsOrigem: serializer.fromJson<int>(json['icmsOrigem']),
      icmsCst: serializer.fromJson<String>(json['icmsCst']),
      icmsAliquota: serializer.fromJson<double>(json['icmsAliquota']),
      icmsReducao: serializer.fromJson<double>(json['icmsReducao']),
      icmsStAliquota: serializer.fromJson<double>(json['icmsStAliquota']),
      icmsStMva: serializer.fromJson<double>(json['icmsStMva']),
      pisCst: serializer.fromJson<String>(json['pisCst']),
      pisAliquota: serializer.fromJson<double>(json['pisAliquota']),
      cofinsCst: serializer.fromJson<String>(json['cofinsCst']),
      cofinsAliquota: serializer.fromJson<double>(json['cofinsAliquota']),
      ipiCst: serializer.fromJson<String>(json['ipiCst']),
      ipiAliquota: serializer.fromJson<double>(json['ipiAliquota']),
      cfopDentroEstado: serializer.fromJson<String>(json['cfopDentroEstado']),
      cfopForaEstado: serializer.fromJson<String>(json['cfopForaEstado']),
      ativo: serializer.fromJson<bool>(json['ativo']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'icmsOrigem': serializer.toJson<int>(icmsOrigem),
      'icmsCst': serializer.toJson<String>(icmsCst),
      'icmsAliquota': serializer.toJson<double>(icmsAliquota),
      'icmsReducao': serializer.toJson<double>(icmsReducao),
      'icmsStAliquota': serializer.toJson<double>(icmsStAliquota),
      'icmsStMva': serializer.toJson<double>(icmsStMva),
      'pisCst': serializer.toJson<String>(pisCst),
      'pisAliquota': serializer.toJson<double>(pisAliquota),
      'cofinsCst': serializer.toJson<String>(cofinsCst),
      'cofinsAliquota': serializer.toJson<double>(cofinsAliquota),
      'ipiCst': serializer.toJson<String>(ipiCst),
      'ipiAliquota': serializer.toJson<double>(ipiAliquota),
      'cfopDentroEstado': serializer.toJson<String>(cfopDentroEstado),
      'cfopForaEstado': serializer.toJson<String>(cfopForaEstado),
      'ativo': serializer.toJson<bool>(ativo),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  GruposTributacaoData copyWith({
    int? id,
    String? nome,
    int? icmsOrigem,
    String? icmsCst,
    double? icmsAliquota,
    double? icmsReducao,
    double? icmsStAliquota,
    double? icmsStMva,
    String? pisCst,
    double? pisAliquota,
    String? cofinsCst,
    double? cofinsAliquota,
    String? ipiCst,
    double? ipiAliquota,
    String? cfopDentroEstado,
    String? cfopForaEstado,
    bool? ativo,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
  }) => GruposTributacaoData(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    icmsOrigem: icmsOrigem ?? this.icmsOrigem,
    icmsCst: icmsCst ?? this.icmsCst,
    icmsAliquota: icmsAliquota ?? this.icmsAliquota,
    icmsReducao: icmsReducao ?? this.icmsReducao,
    icmsStAliquota: icmsStAliquota ?? this.icmsStAliquota,
    icmsStMva: icmsStMva ?? this.icmsStMva,
    pisCst: pisCst ?? this.pisCst,
    pisAliquota: pisAliquota ?? this.pisAliquota,
    cofinsCst: cofinsCst ?? this.cofinsCst,
    cofinsAliquota: cofinsAliquota ?? this.cofinsAliquota,
    ipiCst: ipiCst ?? this.ipiCst,
    ipiAliquota: ipiAliquota ?? this.ipiAliquota,
    cfopDentroEstado: cfopDentroEstado ?? this.cfopDentroEstado,
    cfopForaEstado: cfopForaEstado ?? this.cfopForaEstado,
    ativo: ativo ?? this.ativo,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  GruposTributacaoData copyWithCompanion(GruposTributacaoCompanion data) {
    return GruposTributacaoData(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      icmsOrigem:
          data.icmsOrigem.present ? data.icmsOrigem.value : this.icmsOrigem,
      icmsCst: data.icmsCst.present ? data.icmsCst.value : this.icmsCst,
      icmsAliquota:
          data.icmsAliquota.present
              ? data.icmsAliquota.value
              : this.icmsAliquota,
      icmsReducao:
          data.icmsReducao.present ? data.icmsReducao.value : this.icmsReducao,
      icmsStAliquota:
          data.icmsStAliquota.present
              ? data.icmsStAliquota.value
              : this.icmsStAliquota,
      icmsStMva: data.icmsStMva.present ? data.icmsStMva.value : this.icmsStMva,
      pisCst: data.pisCst.present ? data.pisCst.value : this.pisCst,
      pisAliquota:
          data.pisAliquota.present ? data.pisAliquota.value : this.pisAliquota,
      cofinsCst: data.cofinsCst.present ? data.cofinsCst.value : this.cofinsCst,
      cofinsAliquota:
          data.cofinsAliquota.present
              ? data.cofinsAliquota.value
              : this.cofinsAliquota,
      ipiCst: data.ipiCst.present ? data.ipiCst.value : this.ipiCst,
      ipiAliquota:
          data.ipiAliquota.present ? data.ipiAliquota.value : this.ipiAliquota,
      cfopDentroEstado:
          data.cfopDentroEstado.present
              ? data.cfopDentroEstado.value
              : this.cfopDentroEstado,
      cfopForaEstado:
          data.cfopForaEstado.present
              ? data.cfopForaEstado.value
              : this.cfopForaEstado,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm:
          data.atualizadoEm.present
              ? data.atualizadoEm.value
              : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GruposTributacaoData(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('icmsOrigem: $icmsOrigem, ')
          ..write('icmsCst: $icmsCst, ')
          ..write('icmsAliquota: $icmsAliquota, ')
          ..write('icmsReducao: $icmsReducao, ')
          ..write('icmsStAliquota: $icmsStAliquota, ')
          ..write('icmsStMva: $icmsStMva, ')
          ..write('pisCst: $pisCst, ')
          ..write('pisAliquota: $pisAliquota, ')
          ..write('cofinsCst: $cofinsCst, ')
          ..write('cofinsAliquota: $cofinsAliquota, ')
          ..write('ipiCst: $ipiCst, ')
          ..write('ipiAliquota: $ipiAliquota, ')
          ..write('cfopDentroEstado: $cfopDentroEstado, ')
          ..write('cfopForaEstado: $cfopForaEstado, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    icmsOrigem,
    icmsCst,
    icmsAliquota,
    icmsReducao,
    icmsStAliquota,
    icmsStMva,
    pisCst,
    pisAliquota,
    cofinsCst,
    cofinsAliquota,
    ipiCst,
    ipiAliquota,
    cfopDentroEstado,
    cfopForaEstado,
    ativo,
    criadoEm,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GruposTributacaoData &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.icmsOrigem == this.icmsOrigem &&
          other.icmsCst == this.icmsCst &&
          other.icmsAliquota == this.icmsAliquota &&
          other.icmsReducao == this.icmsReducao &&
          other.icmsStAliquota == this.icmsStAliquota &&
          other.icmsStMva == this.icmsStMva &&
          other.pisCst == this.pisCst &&
          other.pisAliquota == this.pisAliquota &&
          other.cofinsCst == this.cofinsCst &&
          other.cofinsAliquota == this.cofinsAliquota &&
          other.ipiCst == this.ipiCst &&
          other.ipiAliquota == this.ipiAliquota &&
          other.cfopDentroEstado == this.cfopDentroEstado &&
          other.cfopForaEstado == this.cfopForaEstado &&
          other.ativo == this.ativo &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm);
}

class GruposTributacaoCompanion extends UpdateCompanion<GruposTributacaoData> {
  final Value<int> id;
  final Value<String> nome;
  final Value<int> icmsOrigem;
  final Value<String> icmsCst;
  final Value<double> icmsAliquota;
  final Value<double> icmsReducao;
  final Value<double> icmsStAliquota;
  final Value<double> icmsStMva;
  final Value<String> pisCst;
  final Value<double> pisAliquota;
  final Value<String> cofinsCst;
  final Value<double> cofinsAliquota;
  final Value<String> ipiCst;
  final Value<double> ipiAliquota;
  final Value<String> cfopDentroEstado;
  final Value<String> cfopForaEstado;
  final Value<bool> ativo;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  const GruposTributacaoCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.icmsOrigem = const Value.absent(),
    this.icmsCst = const Value.absent(),
    this.icmsAliquota = const Value.absent(),
    this.icmsReducao = const Value.absent(),
    this.icmsStAliquota = const Value.absent(),
    this.icmsStMva = const Value.absent(),
    this.pisCst = const Value.absent(),
    this.pisAliquota = const Value.absent(),
    this.cofinsCst = const Value.absent(),
    this.cofinsAliquota = const Value.absent(),
    this.ipiCst = const Value.absent(),
    this.ipiAliquota = const Value.absent(),
    this.cfopDentroEstado = const Value.absent(),
    this.cfopForaEstado = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  GruposTributacaoCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.icmsOrigem = const Value.absent(),
    this.icmsCst = const Value.absent(),
    this.icmsAliquota = const Value.absent(),
    this.icmsReducao = const Value.absent(),
    this.icmsStAliquota = const Value.absent(),
    this.icmsStMva = const Value.absent(),
    this.pisCst = const Value.absent(),
    this.pisAliquota = const Value.absent(),
    this.cofinsCst = const Value.absent(),
    this.cofinsAliquota = const Value.absent(),
    this.ipiCst = const Value.absent(),
    this.ipiAliquota = const Value.absent(),
    this.cfopDentroEstado = const Value.absent(),
    this.cfopForaEstado = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : nome = Value(nome);
  static Insertable<GruposTributacaoData> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<int>? icmsOrigem,
    Expression<String>? icmsCst,
    Expression<double>? icmsAliquota,
    Expression<double>? icmsReducao,
    Expression<double>? icmsStAliquota,
    Expression<double>? icmsStMva,
    Expression<String>? pisCst,
    Expression<double>? pisAliquota,
    Expression<String>? cofinsCst,
    Expression<double>? cofinsAliquota,
    Expression<String>? ipiCst,
    Expression<double>? ipiAliquota,
    Expression<String>? cfopDentroEstado,
    Expression<String>? cfopForaEstado,
    Expression<bool>? ativo,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (icmsOrigem != null) 'icms_origem': icmsOrigem,
      if (icmsCst != null) 'icms_cst': icmsCst,
      if (icmsAliquota != null) 'icms_aliquota': icmsAliquota,
      if (icmsReducao != null) 'icms_reducao': icmsReducao,
      if (icmsStAliquota != null) 'icms_st_aliquota': icmsStAliquota,
      if (icmsStMva != null) 'icms_st_mva': icmsStMva,
      if (pisCst != null) 'pis_cst': pisCst,
      if (pisAliquota != null) 'pis_aliquota': pisAliquota,
      if (cofinsCst != null) 'cofins_cst': cofinsCst,
      if (cofinsAliquota != null) 'cofins_aliquota': cofinsAliquota,
      if (ipiCst != null) 'ipi_cst': ipiCst,
      if (ipiAliquota != null) 'ipi_aliquota': ipiAliquota,
      if (cfopDentroEstado != null) 'cfop_dentro_estado': cfopDentroEstado,
      if (cfopForaEstado != null) 'cfop_fora_estado': cfopForaEstado,
      if (ativo != null) 'ativo': ativo,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  GruposTributacaoCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<int>? icmsOrigem,
    Value<String>? icmsCst,
    Value<double>? icmsAliquota,
    Value<double>? icmsReducao,
    Value<double>? icmsStAliquota,
    Value<double>? icmsStMva,
    Value<String>? pisCst,
    Value<double>? pisAliquota,
    Value<String>? cofinsCst,
    Value<double>? cofinsAliquota,
    Value<String>? ipiCst,
    Value<double>? ipiAliquota,
    Value<String>? cfopDentroEstado,
    Value<String>? cfopForaEstado,
    Value<bool>? ativo,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
  }) {
    return GruposTributacaoCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      icmsOrigem: icmsOrigem ?? this.icmsOrigem,
      icmsCst: icmsCst ?? this.icmsCst,
      icmsAliquota: icmsAliquota ?? this.icmsAliquota,
      icmsReducao: icmsReducao ?? this.icmsReducao,
      icmsStAliquota: icmsStAliquota ?? this.icmsStAliquota,
      icmsStMva: icmsStMva ?? this.icmsStMva,
      pisCst: pisCst ?? this.pisCst,
      pisAliquota: pisAliquota ?? this.pisAliquota,
      cofinsCst: cofinsCst ?? this.cofinsCst,
      cofinsAliquota: cofinsAliquota ?? this.cofinsAliquota,
      ipiCst: ipiCst ?? this.ipiCst,
      ipiAliquota: ipiAliquota ?? this.ipiAliquota,
      cfopDentroEstado: cfopDentroEstado ?? this.cfopDentroEstado,
      cfopForaEstado: cfopForaEstado ?? this.cfopForaEstado,
      ativo: ativo ?? this.ativo,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (icmsOrigem.present) {
      map['icms_origem'] = Variable<int>(icmsOrigem.value);
    }
    if (icmsCst.present) {
      map['icms_cst'] = Variable<String>(icmsCst.value);
    }
    if (icmsAliquota.present) {
      map['icms_aliquota'] = Variable<double>(icmsAliquota.value);
    }
    if (icmsReducao.present) {
      map['icms_reducao'] = Variable<double>(icmsReducao.value);
    }
    if (icmsStAliquota.present) {
      map['icms_st_aliquota'] = Variable<double>(icmsStAliquota.value);
    }
    if (icmsStMva.present) {
      map['icms_st_mva'] = Variable<double>(icmsStMva.value);
    }
    if (pisCst.present) {
      map['pis_cst'] = Variable<String>(pisCst.value);
    }
    if (pisAliquota.present) {
      map['pis_aliquota'] = Variable<double>(pisAliquota.value);
    }
    if (cofinsCst.present) {
      map['cofins_cst'] = Variable<String>(cofinsCst.value);
    }
    if (cofinsAliquota.present) {
      map['cofins_aliquota'] = Variable<double>(cofinsAliquota.value);
    }
    if (ipiCst.present) {
      map['ipi_cst'] = Variable<String>(ipiCst.value);
    }
    if (ipiAliquota.present) {
      map['ipi_aliquota'] = Variable<double>(ipiAliquota.value);
    }
    if (cfopDentroEstado.present) {
      map['cfop_dentro_estado'] = Variable<String>(cfopDentroEstado.value);
    }
    if (cfopForaEstado.present) {
      map['cfop_fora_estado'] = Variable<String>(cfopForaEstado.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GruposTributacaoCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('icmsOrigem: $icmsOrigem, ')
          ..write('icmsCst: $icmsCst, ')
          ..write('icmsAliquota: $icmsAliquota, ')
          ..write('icmsReducao: $icmsReducao, ')
          ..write('icmsStAliquota: $icmsStAliquota, ')
          ..write('icmsStMva: $icmsStMva, ')
          ..write('pisCst: $pisCst, ')
          ..write('pisAliquota: $pisAliquota, ')
          ..write('cofinsCst: $cofinsCst, ')
          ..write('cofinsAliquota: $cofinsAliquota, ')
          ..write('ipiCst: $ipiCst, ')
          ..write('ipiAliquota: $ipiAliquota, ')
          ..write('cfopDentroEstado: $cfopDentroEstado, ')
          ..write('cfopForaEstado: $cfopForaEstado, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $ProdutosTable extends Produtos with TableInfo<$ProdutosTable, Produto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProdutosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codigoMeta = const VerificationMeta('codigo');
  @override
  late final GeneratedColumn<String> codigo = GeneratedColumn<String>(
    'codigo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ncmMeta = const VerificationMeta('ncm');
  @override
  late final GeneratedColumn<String> ncm = GeneratedColumn<String>(
    'ncm',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('00000000'),
  );
  static const VerificationMeta _cestMeta = const VerificationMeta('cest');
  @override
  late final GeneratedColumn<String> cest = GeneratedColumn<String>(
    'cest',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cfopMeta = const VerificationMeta('cfop');
  @override
  late final GeneratedColumn<String> cfop = GeneratedColumn<String>(
    'cfop',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('5102'),
  );
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UN'),
  );
  static const VerificationMeta _precoMeta = const VerificationMeta('preco');
  @override
  late final GeneratedColumn<double> preco = GeneratedColumn<double>(
    'preco',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _gtinMeta = const VerificationMeta('gtin');
  @override
  late final GeneratedColumn<String> gtin = GeneratedColumn<String>(
    'gtin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gtinTributarioMeta = const VerificationMeta(
    'gtinTributario',
  );
  @override
  late final GeneratedColumn<String> gtinTributario = GeneratedColumn<String>(
    'gtin_tributario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grupoTributacaoIdMeta = const VerificationMeta(
    'grupoTributacaoId',
  );
  @override
  late final GeneratedColumn<int> grupoTributacaoId = GeneratedColumn<int>(
    'grupo_tributacao_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES grupos_tributacao (id)',
    ),
  );
  static const VerificationMeta _informacoesAdicionaisMeta =
      const VerificationMeta('informacoesAdicionais');
  @override
  late final GeneratedColumn<String> informacoesAdicionais =
      GeneratedColumn<String>(
        'informacoes_adicionais',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _pesoLiquidoMeta = const VerificationMeta(
    'pesoLiquido',
  );
  @override
  late final GeneratedColumn<double> pesoLiquido = GeneratedColumn<double>(
    'peso_liquido',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pesoBrutoMeta = const VerificationMeta(
    'pesoBruto',
  );
  @override
  late final GeneratedColumn<double> pesoBruto = GeneratedColumn<double>(
    'peso_bruto',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    codigo,
    descricao,
    ncm,
    cest,
    cfop,
    unidade,
    preco,
    gtin,
    gtinTributario,
    grupoTributacaoId,
    informacoesAdicionais,
    pesoLiquido,
    pesoBruto,
    ativo,
    criadoEm,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'produtos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Produto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('codigo')) {
      context.handle(
        _codigoMeta,
        codigo.isAcceptableOrUnknown(data['codigo']!, _codigoMeta),
      );
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('ncm')) {
      context.handle(
        _ncmMeta,
        ncm.isAcceptableOrUnknown(data['ncm']!, _ncmMeta),
      );
    }
    if (data.containsKey('cest')) {
      context.handle(
        _cestMeta,
        cest.isAcceptableOrUnknown(data['cest']!, _cestMeta),
      );
    }
    if (data.containsKey('cfop')) {
      context.handle(
        _cfopMeta,
        cfop.isAcceptableOrUnknown(data['cfop']!, _cfopMeta),
      );
    }
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    }
    if (data.containsKey('preco')) {
      context.handle(
        _precoMeta,
        preco.isAcceptableOrUnknown(data['preco']!, _precoMeta),
      );
    }
    if (data.containsKey('gtin')) {
      context.handle(
        _gtinMeta,
        gtin.isAcceptableOrUnknown(data['gtin']!, _gtinMeta),
      );
    }
    if (data.containsKey('gtin_tributario')) {
      context.handle(
        _gtinTributarioMeta,
        gtinTributario.isAcceptableOrUnknown(
          data['gtin_tributario']!,
          _gtinTributarioMeta,
        ),
      );
    }
    if (data.containsKey('grupo_tributacao_id')) {
      context.handle(
        _grupoTributacaoIdMeta,
        grupoTributacaoId.isAcceptableOrUnknown(
          data['grupo_tributacao_id']!,
          _grupoTributacaoIdMeta,
        ),
      );
    }
    if (data.containsKey('informacoes_adicionais')) {
      context.handle(
        _informacoesAdicionaisMeta,
        informacoesAdicionais.isAcceptableOrUnknown(
          data['informacoes_adicionais']!,
          _informacoesAdicionaisMeta,
        ),
      );
    }
    if (data.containsKey('peso_liquido')) {
      context.handle(
        _pesoLiquidoMeta,
        pesoLiquido.isAcceptableOrUnknown(
          data['peso_liquido']!,
          _pesoLiquidoMeta,
        ),
      );
    }
    if (data.containsKey('peso_bruto')) {
      context.handle(
        _pesoBrutoMeta,
        pesoBruto.isAcceptableOrUnknown(data['peso_bruto']!, _pesoBrutoMeta),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Produto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Produto(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      codigo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo'],
      ),
      descricao:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}descricao'],
          )!,
      ncm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}ncm'],
          )!,
      cest: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cest'],
      ),
      cfop:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}cfop'],
          )!,
      unidade:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unidade'],
          )!,
      preco:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}preco'],
          )!,
      gtin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gtin'],
      ),
      gtinTributario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gtin_tributario'],
      ),
      grupoTributacaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grupo_tributacao_id'],
      ),
      informacoesAdicionais: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}informacoes_adicionais'],
      ),
      pesoLiquido: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_liquido'],
      ),
      pesoBruto: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_bruto'],
      ),
      ativo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}ativo'],
          )!,
      criadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}criado_em'],
          )!,
      atualizadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}atualizado_em'],
          )!,
    );
  }

  @override
  $ProdutosTable createAlias(String alias) {
    return $ProdutosTable(attachedDatabase, alias);
  }
}

class Produto extends DataClass implements Insertable<Produto> {
  final int id;
  final String? codigo;
  final String descricao;
  final String ncm;
  final String? cest;
  final String cfop;
  final String unidade;
  final double preco;
  final String? gtin;
  final String? gtinTributario;
  final int? grupoTributacaoId;
  final String? informacoesAdicionais;
  final double? pesoLiquido;
  final double? pesoBruto;
  final bool ativo;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  const Produto({
    required this.id,
    this.codigo,
    required this.descricao,
    required this.ncm,
    this.cest,
    required this.cfop,
    required this.unidade,
    required this.preco,
    this.gtin,
    this.gtinTributario,
    this.grupoTributacaoId,
    this.informacoesAdicionais,
    this.pesoLiquido,
    this.pesoBruto,
    required this.ativo,
    required this.criadoEm,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || codigo != null) {
      map['codigo'] = Variable<String>(codigo);
    }
    map['descricao'] = Variable<String>(descricao);
    map['ncm'] = Variable<String>(ncm);
    if (!nullToAbsent || cest != null) {
      map['cest'] = Variable<String>(cest);
    }
    map['cfop'] = Variable<String>(cfop);
    map['unidade'] = Variable<String>(unidade);
    map['preco'] = Variable<double>(preco);
    if (!nullToAbsent || gtin != null) {
      map['gtin'] = Variable<String>(gtin);
    }
    if (!nullToAbsent || gtinTributario != null) {
      map['gtin_tributario'] = Variable<String>(gtinTributario);
    }
    if (!nullToAbsent || grupoTributacaoId != null) {
      map['grupo_tributacao_id'] = Variable<int>(grupoTributacaoId);
    }
    if (!nullToAbsent || informacoesAdicionais != null) {
      map['informacoes_adicionais'] = Variable<String>(informacoesAdicionais);
    }
    if (!nullToAbsent || pesoLiquido != null) {
      map['peso_liquido'] = Variable<double>(pesoLiquido);
    }
    if (!nullToAbsent || pesoBruto != null) {
      map['peso_bruto'] = Variable<double>(pesoBruto);
    }
    map['ativo'] = Variable<bool>(ativo);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  ProdutosCompanion toCompanion(bool nullToAbsent) {
    return ProdutosCompanion(
      id: Value(id),
      codigo:
          codigo == null && nullToAbsent ? const Value.absent() : Value(codigo),
      descricao: Value(descricao),
      ncm: Value(ncm),
      cest: cest == null && nullToAbsent ? const Value.absent() : Value(cest),
      cfop: Value(cfop),
      unidade: Value(unidade),
      preco: Value(preco),
      gtin: gtin == null && nullToAbsent ? const Value.absent() : Value(gtin),
      gtinTributario:
          gtinTributario == null && nullToAbsent
              ? const Value.absent()
              : Value(gtinTributario),
      grupoTributacaoId:
          grupoTributacaoId == null && nullToAbsent
              ? const Value.absent()
              : Value(grupoTributacaoId),
      informacoesAdicionais:
          informacoesAdicionais == null && nullToAbsent
              ? const Value.absent()
              : Value(informacoesAdicionais),
      pesoLiquido:
          pesoLiquido == null && nullToAbsent
              ? const Value.absent()
              : Value(pesoLiquido),
      pesoBruto:
          pesoBruto == null && nullToAbsent
              ? const Value.absent()
              : Value(pesoBruto),
      ativo: Value(ativo),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory Produto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Produto(
      id: serializer.fromJson<int>(json['id']),
      codigo: serializer.fromJson<String?>(json['codigo']),
      descricao: serializer.fromJson<String>(json['descricao']),
      ncm: serializer.fromJson<String>(json['ncm']),
      cest: serializer.fromJson<String?>(json['cest']),
      cfop: serializer.fromJson<String>(json['cfop']),
      unidade: serializer.fromJson<String>(json['unidade']),
      preco: serializer.fromJson<double>(json['preco']),
      gtin: serializer.fromJson<String?>(json['gtin']),
      gtinTributario: serializer.fromJson<String?>(json['gtinTributario']),
      grupoTributacaoId: serializer.fromJson<int?>(json['grupoTributacaoId']),
      informacoesAdicionais: serializer.fromJson<String?>(
        json['informacoesAdicionais'],
      ),
      pesoLiquido: serializer.fromJson<double?>(json['pesoLiquido']),
      pesoBruto: serializer.fromJson<double?>(json['pesoBruto']),
      ativo: serializer.fromJson<bool>(json['ativo']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'codigo': serializer.toJson<String?>(codigo),
      'descricao': serializer.toJson<String>(descricao),
      'ncm': serializer.toJson<String>(ncm),
      'cest': serializer.toJson<String?>(cest),
      'cfop': serializer.toJson<String>(cfop),
      'unidade': serializer.toJson<String>(unidade),
      'preco': serializer.toJson<double>(preco),
      'gtin': serializer.toJson<String?>(gtin),
      'gtinTributario': serializer.toJson<String?>(gtinTributario),
      'grupoTributacaoId': serializer.toJson<int?>(grupoTributacaoId),
      'informacoesAdicionais': serializer.toJson<String?>(
        informacoesAdicionais,
      ),
      'pesoLiquido': serializer.toJson<double?>(pesoLiquido),
      'pesoBruto': serializer.toJson<double?>(pesoBruto),
      'ativo': serializer.toJson<bool>(ativo),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  Produto copyWith({
    int? id,
    Value<String?> codigo = const Value.absent(),
    String? descricao,
    String? ncm,
    Value<String?> cest = const Value.absent(),
    String? cfop,
    String? unidade,
    double? preco,
    Value<String?> gtin = const Value.absent(),
    Value<String?> gtinTributario = const Value.absent(),
    Value<int?> grupoTributacaoId = const Value.absent(),
    Value<String?> informacoesAdicionais = const Value.absent(),
    Value<double?> pesoLiquido = const Value.absent(),
    Value<double?> pesoBruto = const Value.absent(),
    bool? ativo,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
  }) => Produto(
    id: id ?? this.id,
    codigo: codigo.present ? codigo.value : this.codigo,
    descricao: descricao ?? this.descricao,
    ncm: ncm ?? this.ncm,
    cest: cest.present ? cest.value : this.cest,
    cfop: cfop ?? this.cfop,
    unidade: unidade ?? this.unidade,
    preco: preco ?? this.preco,
    gtin: gtin.present ? gtin.value : this.gtin,
    gtinTributario:
        gtinTributario.present ? gtinTributario.value : this.gtinTributario,
    grupoTributacaoId:
        grupoTributacaoId.present
            ? grupoTributacaoId.value
            : this.grupoTributacaoId,
    informacoesAdicionais:
        informacoesAdicionais.present
            ? informacoesAdicionais.value
            : this.informacoesAdicionais,
    pesoLiquido: pesoLiquido.present ? pesoLiquido.value : this.pesoLiquido,
    pesoBruto: pesoBruto.present ? pesoBruto.value : this.pesoBruto,
    ativo: ativo ?? this.ativo,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  Produto copyWithCompanion(ProdutosCompanion data) {
    return Produto(
      id: data.id.present ? data.id.value : this.id,
      codigo: data.codigo.present ? data.codigo.value : this.codigo,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      ncm: data.ncm.present ? data.ncm.value : this.ncm,
      cest: data.cest.present ? data.cest.value : this.cest,
      cfop: data.cfop.present ? data.cfop.value : this.cfop,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      preco: data.preco.present ? data.preco.value : this.preco,
      gtin: data.gtin.present ? data.gtin.value : this.gtin,
      gtinTributario:
          data.gtinTributario.present
              ? data.gtinTributario.value
              : this.gtinTributario,
      grupoTributacaoId:
          data.grupoTributacaoId.present
              ? data.grupoTributacaoId.value
              : this.grupoTributacaoId,
      informacoesAdicionais:
          data.informacoesAdicionais.present
              ? data.informacoesAdicionais.value
              : this.informacoesAdicionais,
      pesoLiquido:
          data.pesoLiquido.present ? data.pesoLiquido.value : this.pesoLiquido,
      pesoBruto: data.pesoBruto.present ? data.pesoBruto.value : this.pesoBruto,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm:
          data.atualizadoEm.present
              ? data.atualizadoEm.value
              : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Produto(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('descricao: $descricao, ')
          ..write('ncm: $ncm, ')
          ..write('cest: $cest, ')
          ..write('cfop: $cfop, ')
          ..write('unidade: $unidade, ')
          ..write('preco: $preco, ')
          ..write('gtin: $gtin, ')
          ..write('gtinTributario: $gtinTributario, ')
          ..write('grupoTributacaoId: $grupoTributacaoId, ')
          ..write('informacoesAdicionais: $informacoesAdicionais, ')
          ..write('pesoLiquido: $pesoLiquido, ')
          ..write('pesoBruto: $pesoBruto, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    codigo,
    descricao,
    ncm,
    cest,
    cfop,
    unidade,
    preco,
    gtin,
    gtinTributario,
    grupoTributacaoId,
    informacoesAdicionais,
    pesoLiquido,
    pesoBruto,
    ativo,
    criadoEm,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Produto &&
          other.id == this.id &&
          other.codigo == this.codigo &&
          other.descricao == this.descricao &&
          other.ncm == this.ncm &&
          other.cest == this.cest &&
          other.cfop == this.cfop &&
          other.unidade == this.unidade &&
          other.preco == this.preco &&
          other.gtin == this.gtin &&
          other.gtinTributario == this.gtinTributario &&
          other.grupoTributacaoId == this.grupoTributacaoId &&
          other.informacoesAdicionais == this.informacoesAdicionais &&
          other.pesoLiquido == this.pesoLiquido &&
          other.pesoBruto == this.pesoBruto &&
          other.ativo == this.ativo &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm);
}

class ProdutosCompanion extends UpdateCompanion<Produto> {
  final Value<int> id;
  final Value<String?> codigo;
  final Value<String> descricao;
  final Value<String> ncm;
  final Value<String?> cest;
  final Value<String> cfop;
  final Value<String> unidade;
  final Value<double> preco;
  final Value<String?> gtin;
  final Value<String?> gtinTributario;
  final Value<int?> grupoTributacaoId;
  final Value<String?> informacoesAdicionais;
  final Value<double?> pesoLiquido;
  final Value<double?> pesoBruto;
  final Value<bool> ativo;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  const ProdutosCompanion({
    this.id = const Value.absent(),
    this.codigo = const Value.absent(),
    this.descricao = const Value.absent(),
    this.ncm = const Value.absent(),
    this.cest = const Value.absent(),
    this.cfop = const Value.absent(),
    this.unidade = const Value.absent(),
    this.preco = const Value.absent(),
    this.gtin = const Value.absent(),
    this.gtinTributario = const Value.absent(),
    this.grupoTributacaoId = const Value.absent(),
    this.informacoesAdicionais = const Value.absent(),
    this.pesoLiquido = const Value.absent(),
    this.pesoBruto = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  ProdutosCompanion.insert({
    this.id = const Value.absent(),
    this.codigo = const Value.absent(),
    required String descricao,
    this.ncm = const Value.absent(),
    this.cest = const Value.absent(),
    this.cfop = const Value.absent(),
    this.unidade = const Value.absent(),
    this.preco = const Value.absent(),
    this.gtin = const Value.absent(),
    this.gtinTributario = const Value.absent(),
    this.grupoTributacaoId = const Value.absent(),
    this.informacoesAdicionais = const Value.absent(),
    this.pesoLiquido = const Value.absent(),
    this.pesoBruto = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : descricao = Value(descricao);
  static Insertable<Produto> custom({
    Expression<int>? id,
    Expression<String>? codigo,
    Expression<String>? descricao,
    Expression<String>? ncm,
    Expression<String>? cest,
    Expression<String>? cfop,
    Expression<String>? unidade,
    Expression<double>? preco,
    Expression<String>? gtin,
    Expression<String>? gtinTributario,
    Expression<int>? grupoTributacaoId,
    Expression<String>? informacoesAdicionais,
    Expression<double>? pesoLiquido,
    Expression<double>? pesoBruto,
    Expression<bool>? ativo,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (codigo != null) 'codigo': codigo,
      if (descricao != null) 'descricao': descricao,
      if (ncm != null) 'ncm': ncm,
      if (cest != null) 'cest': cest,
      if (cfop != null) 'cfop': cfop,
      if (unidade != null) 'unidade': unidade,
      if (preco != null) 'preco': preco,
      if (gtin != null) 'gtin': gtin,
      if (gtinTributario != null) 'gtin_tributario': gtinTributario,
      if (grupoTributacaoId != null) 'grupo_tributacao_id': grupoTributacaoId,
      if (informacoesAdicionais != null)
        'informacoes_adicionais': informacoesAdicionais,
      if (pesoLiquido != null) 'peso_liquido': pesoLiquido,
      if (pesoBruto != null) 'peso_bruto': pesoBruto,
      if (ativo != null) 'ativo': ativo,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  ProdutosCompanion copyWith({
    Value<int>? id,
    Value<String?>? codigo,
    Value<String>? descricao,
    Value<String>? ncm,
    Value<String?>? cest,
    Value<String>? cfop,
    Value<String>? unidade,
    Value<double>? preco,
    Value<String?>? gtin,
    Value<String?>? gtinTributario,
    Value<int?>? grupoTributacaoId,
    Value<String?>? informacoesAdicionais,
    Value<double?>? pesoLiquido,
    Value<double?>? pesoBruto,
    Value<bool>? ativo,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
  }) {
    return ProdutosCompanion(
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      descricao: descricao ?? this.descricao,
      ncm: ncm ?? this.ncm,
      cest: cest ?? this.cest,
      cfop: cfop ?? this.cfop,
      unidade: unidade ?? this.unidade,
      preco: preco ?? this.preco,
      gtin: gtin ?? this.gtin,
      gtinTributario: gtinTributario ?? this.gtinTributario,
      grupoTributacaoId: grupoTributacaoId ?? this.grupoTributacaoId,
      informacoesAdicionais:
          informacoesAdicionais ?? this.informacoesAdicionais,
      pesoLiquido: pesoLiquido ?? this.pesoLiquido,
      pesoBruto: pesoBruto ?? this.pesoBruto,
      ativo: ativo ?? this.ativo,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (codigo.present) {
      map['codigo'] = Variable<String>(codigo.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (ncm.present) {
      map['ncm'] = Variable<String>(ncm.value);
    }
    if (cest.present) {
      map['cest'] = Variable<String>(cest.value);
    }
    if (cfop.present) {
      map['cfop'] = Variable<String>(cfop.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (preco.present) {
      map['preco'] = Variable<double>(preco.value);
    }
    if (gtin.present) {
      map['gtin'] = Variable<String>(gtin.value);
    }
    if (gtinTributario.present) {
      map['gtin_tributario'] = Variable<String>(gtinTributario.value);
    }
    if (grupoTributacaoId.present) {
      map['grupo_tributacao_id'] = Variable<int>(grupoTributacaoId.value);
    }
    if (informacoesAdicionais.present) {
      map['informacoes_adicionais'] = Variable<String>(
        informacoesAdicionais.value,
      );
    }
    if (pesoLiquido.present) {
      map['peso_liquido'] = Variable<double>(pesoLiquido.value);
    }
    if (pesoBruto.present) {
      map['peso_bruto'] = Variable<double>(pesoBruto.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProdutosCompanion(')
          ..write('id: $id, ')
          ..write('codigo: $codigo, ')
          ..write('descricao: $descricao, ')
          ..write('ncm: $ncm, ')
          ..write('cest: $cest, ')
          ..write('cfop: $cfop, ')
          ..write('unidade: $unidade, ')
          ..write('preco: $preco, ')
          ..write('gtin: $gtin, ')
          ..write('gtinTributario: $gtinTributario, ')
          ..write('grupoTributacaoId: $grupoTributacaoId, ')
          ..write('informacoesAdicionais: $informacoesAdicionais, ')
          ..write('pesoLiquido: $pesoLiquido, ')
          ..write('pesoBruto: $pesoBruto, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $ClientesTable extends Clientes with TableInfo<$ClientesTable, Cliente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cpfCnpjMeta = const VerificationMeta(
    'cpfCnpj',
  );
  @override
  late final GeneratedColumn<String> cpfCnpj = GeneratedColumn<String>(
    'cpf_cnpj',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telefoneMeta = const VerificationMeta(
    'telefone',
  );
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logradouroMeta = const VerificationMeta(
    'logradouro',
  );
  @override
  late final GeneratedColumn<String> logradouro = GeneratedColumn<String>(
    'logradouro',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<String> numero = GeneratedColumn<String>(
    'numero',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _complementoMeta = const VerificationMeta(
    'complemento',
  );
  @override
  late final GeneratedColumn<String> complemento = GeneratedColumn<String>(
    'complemento',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bairroMeta = const VerificationMeta('bairro');
  @override
  late final GeneratedColumn<String> bairro = GeneratedColumn<String>(
    'bairro',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _municipioMeta = const VerificationMeta(
    'municipio',
  );
  @override
  late final GeneratedColumn<String> municipio = GeneratedColumn<String>(
    'municipio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ufMeta = const VerificationMeta('uf');
  @override
  late final GeneratedColumn<String> uf = GeneratedColumn<String>(
    'uf',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cepMeta = const VerificationMeta('cep');
  @override
  late final GeneratedColumn<String> cep = GeneratedColumn<String>(
    'cep',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    cpfCnpj,
    email,
    telefone,
    logradouro,
    numero,
    complemento,
    bairro,
    municipio,
    uf,
    cep,
    ativo,
    criadoEm,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cliente> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('cpf_cnpj')) {
      context.handle(
        _cpfCnpjMeta,
        cpfCnpj.isAcceptableOrUnknown(data['cpf_cnpj']!, _cpfCnpjMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('telefone')) {
      context.handle(
        _telefoneMeta,
        telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta),
      );
    }
    if (data.containsKey('logradouro')) {
      context.handle(
        _logradouroMeta,
        logradouro.isAcceptableOrUnknown(data['logradouro']!, _logradouroMeta),
      );
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    }
    if (data.containsKey('complemento')) {
      context.handle(
        _complementoMeta,
        complemento.isAcceptableOrUnknown(
          data['complemento']!,
          _complementoMeta,
        ),
      );
    }
    if (data.containsKey('bairro')) {
      context.handle(
        _bairroMeta,
        bairro.isAcceptableOrUnknown(data['bairro']!, _bairroMeta),
      );
    }
    if (data.containsKey('municipio')) {
      context.handle(
        _municipioMeta,
        municipio.isAcceptableOrUnknown(data['municipio']!, _municipioMeta),
      );
    }
    if (data.containsKey('uf')) {
      context.handle(_ufMeta, uf.isAcceptableOrUnknown(data['uf']!, _ufMeta));
    }
    if (data.containsKey('cep')) {
      context.handle(
        _cepMeta,
        cep.isAcceptableOrUnknown(data['cep']!, _cepMeta),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cliente map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cliente(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      nome:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}nome'],
          )!,
      cpfCnpj: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cpf_cnpj'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      telefone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefone'],
      ),
      logradouro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logradouro'],
      ),
      numero: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero'],
      ),
      complemento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complemento'],
      ),
      bairro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bairro'],
      ),
      municipio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}municipio'],
      ),
      uf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uf'],
      ),
      cep: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cep'],
      ),
      ativo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}ativo'],
          )!,
      criadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}criado_em'],
          )!,
      atualizadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}atualizado_em'],
          )!,
    );
  }

  @override
  $ClientesTable createAlias(String alias) {
    return $ClientesTable(attachedDatabase, alias);
  }
}

class Cliente extends DataClass implements Insertable<Cliente> {
  final int id;
  final String nome;
  final String? cpfCnpj;
  final String? email;
  final String? telefone;
  final String? logradouro;
  final String? numero;
  final String? complemento;
  final String? bairro;
  final String? municipio;
  final String? uf;
  final String? cep;
  final bool ativo;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  const Cliente({
    required this.id,
    required this.nome,
    this.cpfCnpj,
    this.email,
    this.telefone,
    this.logradouro,
    this.numero,
    this.complemento,
    this.bairro,
    this.municipio,
    this.uf,
    this.cep,
    required this.ativo,
    required this.criadoEm,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || cpfCnpj != null) {
      map['cpf_cnpj'] = Variable<String>(cpfCnpj);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || telefone != null) {
      map['telefone'] = Variable<String>(telefone);
    }
    if (!nullToAbsent || logradouro != null) {
      map['logradouro'] = Variable<String>(logradouro);
    }
    if (!nullToAbsent || numero != null) {
      map['numero'] = Variable<String>(numero);
    }
    if (!nullToAbsent || complemento != null) {
      map['complemento'] = Variable<String>(complemento);
    }
    if (!nullToAbsent || bairro != null) {
      map['bairro'] = Variable<String>(bairro);
    }
    if (!nullToAbsent || municipio != null) {
      map['municipio'] = Variable<String>(municipio);
    }
    if (!nullToAbsent || uf != null) {
      map['uf'] = Variable<String>(uf);
    }
    if (!nullToAbsent || cep != null) {
      map['cep'] = Variable<String>(cep);
    }
    map['ativo'] = Variable<bool>(ativo);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  ClientesCompanion toCompanion(bool nullToAbsent) {
    return ClientesCompanion(
      id: Value(id),
      nome: Value(nome),
      cpfCnpj:
          cpfCnpj == null && nullToAbsent
              ? const Value.absent()
              : Value(cpfCnpj),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      telefone:
          telefone == null && nullToAbsent
              ? const Value.absent()
              : Value(telefone),
      logradouro:
          logradouro == null && nullToAbsent
              ? const Value.absent()
              : Value(logradouro),
      numero:
          numero == null && nullToAbsent ? const Value.absent() : Value(numero),
      complemento:
          complemento == null && nullToAbsent
              ? const Value.absent()
              : Value(complemento),
      bairro:
          bairro == null && nullToAbsent ? const Value.absent() : Value(bairro),
      municipio:
          municipio == null && nullToAbsent
              ? const Value.absent()
              : Value(municipio),
      uf: uf == null && nullToAbsent ? const Value.absent() : Value(uf),
      cep: cep == null && nullToAbsent ? const Value.absent() : Value(cep),
      ativo: Value(ativo),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory Cliente.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cliente(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      cpfCnpj: serializer.fromJson<String?>(json['cpfCnpj']),
      email: serializer.fromJson<String?>(json['email']),
      telefone: serializer.fromJson<String?>(json['telefone']),
      logradouro: serializer.fromJson<String?>(json['logradouro']),
      numero: serializer.fromJson<String?>(json['numero']),
      complemento: serializer.fromJson<String?>(json['complemento']),
      bairro: serializer.fromJson<String?>(json['bairro']),
      municipio: serializer.fromJson<String?>(json['municipio']),
      uf: serializer.fromJson<String?>(json['uf']),
      cep: serializer.fromJson<String?>(json['cep']),
      ativo: serializer.fromJson<bool>(json['ativo']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'cpfCnpj': serializer.toJson<String?>(cpfCnpj),
      'email': serializer.toJson<String?>(email),
      'telefone': serializer.toJson<String?>(telefone),
      'logradouro': serializer.toJson<String?>(logradouro),
      'numero': serializer.toJson<String?>(numero),
      'complemento': serializer.toJson<String?>(complemento),
      'bairro': serializer.toJson<String?>(bairro),
      'municipio': serializer.toJson<String?>(municipio),
      'uf': serializer.toJson<String?>(uf),
      'cep': serializer.toJson<String?>(cep),
      'ativo': serializer.toJson<bool>(ativo),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  Cliente copyWith({
    int? id,
    String? nome,
    Value<String?> cpfCnpj = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> telefone = const Value.absent(),
    Value<String?> logradouro = const Value.absent(),
    Value<String?> numero = const Value.absent(),
    Value<String?> complemento = const Value.absent(),
    Value<String?> bairro = const Value.absent(),
    Value<String?> municipio = const Value.absent(),
    Value<String?> uf = const Value.absent(),
    Value<String?> cep = const Value.absent(),
    bool? ativo,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
  }) => Cliente(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    cpfCnpj: cpfCnpj.present ? cpfCnpj.value : this.cpfCnpj,
    email: email.present ? email.value : this.email,
    telefone: telefone.present ? telefone.value : this.telefone,
    logradouro: logradouro.present ? logradouro.value : this.logradouro,
    numero: numero.present ? numero.value : this.numero,
    complemento: complemento.present ? complemento.value : this.complemento,
    bairro: bairro.present ? bairro.value : this.bairro,
    municipio: municipio.present ? municipio.value : this.municipio,
    uf: uf.present ? uf.value : this.uf,
    cep: cep.present ? cep.value : this.cep,
    ativo: ativo ?? this.ativo,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  Cliente copyWithCompanion(ClientesCompanion data) {
    return Cliente(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      cpfCnpj: data.cpfCnpj.present ? data.cpfCnpj.value : this.cpfCnpj,
      email: data.email.present ? data.email.value : this.email,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      logradouro:
          data.logradouro.present ? data.logradouro.value : this.logradouro,
      numero: data.numero.present ? data.numero.value : this.numero,
      complemento:
          data.complemento.present ? data.complemento.value : this.complemento,
      bairro: data.bairro.present ? data.bairro.value : this.bairro,
      municipio: data.municipio.present ? data.municipio.value : this.municipio,
      uf: data.uf.present ? data.uf.value : this.uf,
      cep: data.cep.present ? data.cep.value : this.cep,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm:
          data.atualizadoEm.present
              ? data.atualizadoEm.value
              : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cliente(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('cpfCnpj: $cpfCnpj, ')
          ..write('email: $email, ')
          ..write('telefone: $telefone, ')
          ..write('logradouro: $logradouro, ')
          ..write('numero: $numero, ')
          ..write('complemento: $complemento, ')
          ..write('bairro: $bairro, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('cep: $cep, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    cpfCnpj,
    email,
    telefone,
    logradouro,
    numero,
    complemento,
    bairro,
    municipio,
    uf,
    cep,
    ativo,
    criadoEm,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cliente &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.cpfCnpj == this.cpfCnpj &&
          other.email == this.email &&
          other.telefone == this.telefone &&
          other.logradouro == this.logradouro &&
          other.numero == this.numero &&
          other.complemento == this.complemento &&
          other.bairro == this.bairro &&
          other.municipio == this.municipio &&
          other.uf == this.uf &&
          other.cep == this.cep &&
          other.ativo == this.ativo &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm);
}

class ClientesCompanion extends UpdateCompanion<Cliente> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String?> cpfCnpj;
  final Value<String?> email;
  final Value<String?> telefone;
  final Value<String?> logradouro;
  final Value<String?> numero;
  final Value<String?> complemento;
  final Value<String?> bairro;
  final Value<String?> municipio;
  final Value<String?> uf;
  final Value<String?> cep;
  final Value<bool> ativo;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  const ClientesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.cpfCnpj = const Value.absent(),
    this.email = const Value.absent(),
    this.telefone = const Value.absent(),
    this.logradouro = const Value.absent(),
    this.numero = const Value.absent(),
    this.complemento = const Value.absent(),
    this.bairro = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.cep = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  ClientesCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.cpfCnpj = const Value.absent(),
    this.email = const Value.absent(),
    this.telefone = const Value.absent(),
    this.logradouro = const Value.absent(),
    this.numero = const Value.absent(),
    this.complemento = const Value.absent(),
    this.bairro = const Value.absent(),
    this.municipio = const Value.absent(),
    this.uf = const Value.absent(),
    this.cep = const Value.absent(),
    this.ativo = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : nome = Value(nome);
  static Insertable<Cliente> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? cpfCnpj,
    Expression<String>? email,
    Expression<String>? telefone,
    Expression<String>? logradouro,
    Expression<String>? numero,
    Expression<String>? complemento,
    Expression<String>? bairro,
    Expression<String>? municipio,
    Expression<String>? uf,
    Expression<String>? cep,
    Expression<bool>? ativo,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (cpfCnpj != null) 'cpf_cnpj': cpfCnpj,
      if (email != null) 'email': email,
      if (telefone != null) 'telefone': telefone,
      if (logradouro != null) 'logradouro': logradouro,
      if (numero != null) 'numero': numero,
      if (complemento != null) 'complemento': complemento,
      if (bairro != null) 'bairro': bairro,
      if (municipio != null) 'municipio': municipio,
      if (uf != null) 'uf': uf,
      if (cep != null) 'cep': cep,
      if (ativo != null) 'ativo': ativo,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  ClientesCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String?>? cpfCnpj,
    Value<String?>? email,
    Value<String?>? telefone,
    Value<String?>? logradouro,
    Value<String?>? numero,
    Value<String?>? complemento,
    Value<String?>? bairro,
    Value<String?>? municipio,
    Value<String?>? uf,
    Value<String?>? cep,
    Value<bool>? ativo,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
  }) {
    return ClientesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      cpfCnpj: cpfCnpj ?? this.cpfCnpj,
      email: email ?? this.email,
      telefone: telefone ?? this.telefone,
      logradouro: logradouro ?? this.logradouro,
      numero: numero ?? this.numero,
      complemento: complemento ?? this.complemento,
      bairro: bairro ?? this.bairro,
      municipio: municipio ?? this.municipio,
      uf: uf ?? this.uf,
      cep: cep ?? this.cep,
      ativo: ativo ?? this.ativo,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (cpfCnpj.present) {
      map['cpf_cnpj'] = Variable<String>(cpfCnpj.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (logradouro.present) {
      map['logradouro'] = Variable<String>(logradouro.value);
    }
    if (numero.present) {
      map['numero'] = Variable<String>(numero.value);
    }
    if (complemento.present) {
      map['complemento'] = Variable<String>(complemento.value);
    }
    if (bairro.present) {
      map['bairro'] = Variable<String>(bairro.value);
    }
    if (municipio.present) {
      map['municipio'] = Variable<String>(municipio.value);
    }
    if (uf.present) {
      map['uf'] = Variable<String>(uf.value);
    }
    if (cep.present) {
      map['cep'] = Variable<String>(cep.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('cpfCnpj: $cpfCnpj, ')
          ..write('email: $email, ')
          ..write('telefone: $telefone, ')
          ..write('logradouro: $logradouro, ')
          ..write('numero: $numero, ')
          ..write('complemento: $complemento, ')
          ..write('bairro: $bairro, ')
          ..write('municipio: $municipio, ')
          ..write('uf: $uf, ')
          ..write('cep: $cep, ')
          ..write('ativo: $ativo, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $NfcesTable extends Nfces with TableInfo<$NfcesTable, Nfce> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NfcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _empresaIdMeta = const VerificationMeta(
    'empresaId',
  );
  @override
  late final GeneratedColumn<int> empresaId = GeneratedColumn<int>(
    'empresa_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES empresas (id)',
    ),
  );
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<int> numero = GeneratedColumn<int>(
    'numero',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serieMeta = const VerificationMeta('serie');
  @override
  late final GeneratedColumn<int> serie = GeneratedColumn<int>(
    'serie',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _chaveAcessoMeta = const VerificationMeta(
    'chaveAcesso',
  );
  @override
  late final GeneratedColumn<String> chaveAcesso = GeneratedColumn<String>(
    'chave_acesso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _protocoloMeta = const VerificationMeta(
    'protocolo',
  );
  @override
  late final GeneratedColumn<String> protocolo = GeneratedColumn<String>(
    'protocolo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<NfceStatus, int> status =
      GeneratedColumn<int>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<NfceStatus>($NfcesTable.$converterstatus);
  static const VerificationMeta _xmlEnvioMeta = const VerificationMeta(
    'xmlEnvio',
  );
  @override
  late final GeneratedColumn<String> xmlEnvio = GeneratedColumn<String>(
    'xml_envio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _xmlRetornoMeta = const VerificationMeta(
    'xmlRetorno',
  );
  @override
  late final GeneratedColumn<String> xmlRetorno = GeneratedColumn<String>(
    'xml_retorno',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _xmlCancelamentoMeta = const VerificationMeta(
    'xmlCancelamento',
  );
  @override
  late final GeneratedColumn<String> xmlCancelamento = GeneratedColumn<String>(
    'xml_cancelamento',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataEmissaoMeta = const VerificationMeta(
    'dataEmissao',
  );
  @override
  late final GeneratedColumn<DateTime> dataEmissao = GeneratedColumn<DateTime>(
    'data_emissao',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorProdutosMeta = const VerificationMeta(
    'valorProdutos',
  );
  @override
  late final GeneratedColumn<double> valorProdutos = GeneratedColumn<double>(
    'valor_produtos',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorDescontoMeta = const VerificationMeta(
    'valorDesconto',
  );
  @override
  late final GeneratedColumn<double> valorDesconto = GeneratedColumn<double>(
    'valor_desconto',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorFreteMeta = const VerificationMeta(
    'valorFrete',
  );
  @override
  late final GeneratedColumn<double> valorFrete = GeneratedColumn<double>(
    'valor_frete',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorOutrosMeta = const VerificationMeta(
    'valorOutros',
  );
  @override
  late final GeneratedColumn<double> valorOutros = GeneratedColumn<double>(
    'valor_outros',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorTotalMeta = const VerificationMeta(
    'valorTotal',
  );
  @override
  late final GeneratedColumn<double> valorTotal = GeneratedColumn<double>(
    'valor_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorTrocoMeta = const VerificationMeta(
    'valorTroco',
  );
  @override
  late final GeneratedColumn<double> valorTroco = GeneratedColumn<double>(
    'valor_troco',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorIcmsMeta = const VerificationMeta(
    'valorIcms',
  );
  @override
  late final GeneratedColumn<double> valorIcms = GeneratedColumn<double>(
    'valor_icms',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorPisMeta = const VerificationMeta(
    'valorPis',
  );
  @override
  late final GeneratedColumn<double> valorPis = GeneratedColumn<double>(
    'valor_pis',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorCofinsMeta = const VerificationMeta(
    'valorCofins',
  );
  @override
  late final GeneratedColumn<double> valorCofins = GeneratedColumn<double>(
    'valor_cofins',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _valorTotalTributosMeta =
      const VerificationMeta('valorTotalTributos');
  @override
  late final GeneratedColumn<double> valorTotalTributos =
      GeneratedColumn<double>(
        'valor_total_tributos',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id)',
    ),
  );
  static const VerificationMeta _destCpfCnpjMeta = const VerificationMeta(
    'destCpfCnpj',
  );
  @override
  late final GeneratedColumn<String> destCpfCnpj = GeneratedColumn<String>(
    'dest_cpf_cnpj',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destNomeMeta = const VerificationMeta(
    'destNome',
  );
  @override
  late final GeneratedColumn<String> destNome = GeneratedColumn<String>(
    'dest_nome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoEmissaoMeta = const VerificationMeta(
    'tipoEmissao',
  );
  @override
  late final GeneratedColumn<int> tipoEmissao = GeneratedColumn<int>(
    'tipo_emissao',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _ambienteMeta = const VerificationMeta(
    'ambiente',
  );
  @override
  late final GeneratedColumn<int> ambiente = GeneratedColumn<int>(
    'ambiente',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _informacoesComplementaresMeta =
      const VerificationMeta('informacoesComplementares');
  @override
  late final GeneratedColumn<String> informacoesComplementares =
      GeneratedColumn<String>(
        'informacoes_complementares',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    empresaId,
    numero,
    serie,
    chaveAcesso,
    protocolo,
    status,
    xmlEnvio,
    xmlRetorno,
    xmlCancelamento,
    dataEmissao,
    valorProdutos,
    valorDesconto,
    valorFrete,
    valorOutros,
    valorTotal,
    valorTroco,
    valorIcms,
    valorPis,
    valorCofins,
    valorTotalTributos,
    clienteId,
    destCpfCnpj,
    destNome,
    tipoEmissao,
    ambiente,
    informacoesComplementares,
    criadoEm,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nfces';
  @override
  VerificationContext validateIntegrity(
    Insertable<Nfce> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('empresa_id')) {
      context.handle(
        _empresaIdMeta,
        empresaId.isAcceptableOrUnknown(data['empresa_id']!, _empresaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_empresaIdMeta);
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    } else if (isInserting) {
      context.missing(_numeroMeta);
    }
    if (data.containsKey('serie')) {
      context.handle(
        _serieMeta,
        serie.isAcceptableOrUnknown(data['serie']!, _serieMeta),
      );
    }
    if (data.containsKey('chave_acesso')) {
      context.handle(
        _chaveAcessoMeta,
        chaveAcesso.isAcceptableOrUnknown(
          data['chave_acesso']!,
          _chaveAcessoMeta,
        ),
      );
    }
    if (data.containsKey('protocolo')) {
      context.handle(
        _protocoloMeta,
        protocolo.isAcceptableOrUnknown(data['protocolo']!, _protocoloMeta),
      );
    }
    if (data.containsKey('xml_envio')) {
      context.handle(
        _xmlEnvioMeta,
        xmlEnvio.isAcceptableOrUnknown(data['xml_envio']!, _xmlEnvioMeta),
      );
    }
    if (data.containsKey('xml_retorno')) {
      context.handle(
        _xmlRetornoMeta,
        xmlRetorno.isAcceptableOrUnknown(data['xml_retorno']!, _xmlRetornoMeta),
      );
    }
    if (data.containsKey('xml_cancelamento')) {
      context.handle(
        _xmlCancelamentoMeta,
        xmlCancelamento.isAcceptableOrUnknown(
          data['xml_cancelamento']!,
          _xmlCancelamentoMeta,
        ),
      );
    }
    if (data.containsKey('data_emissao')) {
      context.handle(
        _dataEmissaoMeta,
        dataEmissao.isAcceptableOrUnknown(
          data['data_emissao']!,
          _dataEmissaoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataEmissaoMeta);
    }
    if (data.containsKey('valor_produtos')) {
      context.handle(
        _valorProdutosMeta,
        valorProdutos.isAcceptableOrUnknown(
          data['valor_produtos']!,
          _valorProdutosMeta,
        ),
      );
    }
    if (data.containsKey('valor_desconto')) {
      context.handle(
        _valorDescontoMeta,
        valorDesconto.isAcceptableOrUnknown(
          data['valor_desconto']!,
          _valorDescontoMeta,
        ),
      );
    }
    if (data.containsKey('valor_frete')) {
      context.handle(
        _valorFreteMeta,
        valorFrete.isAcceptableOrUnknown(data['valor_frete']!, _valorFreteMeta),
      );
    }
    if (data.containsKey('valor_outros')) {
      context.handle(
        _valorOutrosMeta,
        valorOutros.isAcceptableOrUnknown(
          data['valor_outros']!,
          _valorOutrosMeta,
        ),
      );
    }
    if (data.containsKey('valor_total')) {
      context.handle(
        _valorTotalMeta,
        valorTotal.isAcceptableOrUnknown(data['valor_total']!, _valorTotalMeta),
      );
    }
    if (data.containsKey('valor_troco')) {
      context.handle(
        _valorTrocoMeta,
        valorTroco.isAcceptableOrUnknown(data['valor_troco']!, _valorTrocoMeta),
      );
    }
    if (data.containsKey('valor_icms')) {
      context.handle(
        _valorIcmsMeta,
        valorIcms.isAcceptableOrUnknown(data['valor_icms']!, _valorIcmsMeta),
      );
    }
    if (data.containsKey('valor_pis')) {
      context.handle(
        _valorPisMeta,
        valorPis.isAcceptableOrUnknown(data['valor_pis']!, _valorPisMeta),
      );
    }
    if (data.containsKey('valor_cofins')) {
      context.handle(
        _valorCofinsMeta,
        valorCofins.isAcceptableOrUnknown(
          data['valor_cofins']!,
          _valorCofinsMeta,
        ),
      );
    }
    if (data.containsKey('valor_total_tributos')) {
      context.handle(
        _valorTotalTributosMeta,
        valorTotalTributos.isAcceptableOrUnknown(
          data['valor_total_tributos']!,
          _valorTotalTributosMeta,
        ),
      );
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    }
    if (data.containsKey('dest_cpf_cnpj')) {
      context.handle(
        _destCpfCnpjMeta,
        destCpfCnpj.isAcceptableOrUnknown(
          data['dest_cpf_cnpj']!,
          _destCpfCnpjMeta,
        ),
      );
    }
    if (data.containsKey('dest_nome')) {
      context.handle(
        _destNomeMeta,
        destNome.isAcceptableOrUnknown(data['dest_nome']!, _destNomeMeta),
      );
    }
    if (data.containsKey('tipo_emissao')) {
      context.handle(
        _tipoEmissaoMeta,
        tipoEmissao.isAcceptableOrUnknown(
          data['tipo_emissao']!,
          _tipoEmissaoMeta,
        ),
      );
    }
    if (data.containsKey('ambiente')) {
      context.handle(
        _ambienteMeta,
        ambiente.isAcceptableOrUnknown(data['ambiente']!, _ambienteMeta),
      );
    }
    if (data.containsKey('informacoes_complementares')) {
      context.handle(
        _informacoesComplementaresMeta,
        informacoesComplementares.isAcceptableOrUnknown(
          data['informacoes_complementares']!,
          _informacoesComplementaresMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Nfce map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Nfce(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      empresaId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}empresa_id'],
          )!,
      numero:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}numero'],
          )!,
      serie:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}serie'],
          )!,
      chaveAcesso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chave_acesso'],
      ),
      protocolo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protocolo'],
      ),
      status: $NfcesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}status'],
        )!,
      ),
      xmlEnvio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}xml_envio'],
      ),
      xmlRetorno: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}xml_retorno'],
      ),
      xmlCancelamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}xml_cancelamento'],
      ),
      dataEmissao:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}data_emissao'],
          )!,
      valorProdutos:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_produtos'],
          )!,
      valorDesconto:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_desconto'],
          )!,
      valorFrete:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_frete'],
          )!,
      valorOutros:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_outros'],
          )!,
      valorTotal:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_total'],
          )!,
      valorTroco:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_troco'],
          )!,
      valorIcms:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_icms'],
          )!,
      valorPis:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_pis'],
          )!,
      valorCofins:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_cofins'],
          )!,
      valorTotalTributos:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_total_tributos'],
          )!,
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cliente_id'],
      ),
      destCpfCnpj: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dest_cpf_cnpj'],
      ),
      destNome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dest_nome'],
      ),
      tipoEmissao:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}tipo_emissao'],
          )!,
      ambiente:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}ambiente'],
          )!,
      informacoesComplementares: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}informacoes_complementares'],
      ),
      criadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}criado_em'],
          )!,
      atualizadoEm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}atualizado_em'],
          )!,
    );
  }

  @override
  $NfcesTable createAlias(String alias) {
    return $NfcesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<NfceStatus, int, int> $converterstatus =
      const EnumIndexConverter<NfceStatus>(NfceStatus.values);
}

class Nfce extends DataClass implements Insertable<Nfce> {
  final int id;
  final int empresaId;
  final int numero;
  final int serie;
  final String? chaveAcesso;
  final String? protocolo;
  final NfceStatus status;
  final String? xmlEnvio;
  final String? xmlRetorno;
  final String? xmlCancelamento;
  final DateTime dataEmissao;
  final double valorProdutos;
  final double valorDesconto;
  final double valorFrete;
  final double valorOutros;
  final double valorTotal;
  final double valorTroco;
  final double valorIcms;
  final double valorPis;
  final double valorCofins;
  final double valorTotalTributos;
  final int? clienteId;
  final String? destCpfCnpj;
  final String? destNome;
  final int tipoEmissao;
  final int ambiente;
  final String? informacoesComplementares;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  const Nfce({
    required this.id,
    required this.empresaId,
    required this.numero,
    required this.serie,
    this.chaveAcesso,
    this.protocolo,
    required this.status,
    this.xmlEnvio,
    this.xmlRetorno,
    this.xmlCancelamento,
    required this.dataEmissao,
    required this.valorProdutos,
    required this.valorDesconto,
    required this.valorFrete,
    required this.valorOutros,
    required this.valorTotal,
    required this.valorTroco,
    required this.valorIcms,
    required this.valorPis,
    required this.valorCofins,
    required this.valorTotalTributos,
    this.clienteId,
    this.destCpfCnpj,
    this.destNome,
    required this.tipoEmissao,
    required this.ambiente,
    this.informacoesComplementares,
    required this.criadoEm,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['empresa_id'] = Variable<int>(empresaId);
    map['numero'] = Variable<int>(numero);
    map['serie'] = Variable<int>(serie);
    if (!nullToAbsent || chaveAcesso != null) {
      map['chave_acesso'] = Variable<String>(chaveAcesso);
    }
    if (!nullToAbsent || protocolo != null) {
      map['protocolo'] = Variable<String>(protocolo);
    }
    {
      map['status'] = Variable<int>($NfcesTable.$converterstatus.toSql(status));
    }
    if (!nullToAbsent || xmlEnvio != null) {
      map['xml_envio'] = Variable<String>(xmlEnvio);
    }
    if (!nullToAbsent || xmlRetorno != null) {
      map['xml_retorno'] = Variable<String>(xmlRetorno);
    }
    if (!nullToAbsent || xmlCancelamento != null) {
      map['xml_cancelamento'] = Variable<String>(xmlCancelamento);
    }
    map['data_emissao'] = Variable<DateTime>(dataEmissao);
    map['valor_produtos'] = Variable<double>(valorProdutos);
    map['valor_desconto'] = Variable<double>(valorDesconto);
    map['valor_frete'] = Variable<double>(valorFrete);
    map['valor_outros'] = Variable<double>(valorOutros);
    map['valor_total'] = Variable<double>(valorTotal);
    map['valor_troco'] = Variable<double>(valorTroco);
    map['valor_icms'] = Variable<double>(valorIcms);
    map['valor_pis'] = Variable<double>(valorPis);
    map['valor_cofins'] = Variable<double>(valorCofins);
    map['valor_total_tributos'] = Variable<double>(valorTotalTributos);
    if (!nullToAbsent || clienteId != null) {
      map['cliente_id'] = Variable<int>(clienteId);
    }
    if (!nullToAbsent || destCpfCnpj != null) {
      map['dest_cpf_cnpj'] = Variable<String>(destCpfCnpj);
    }
    if (!nullToAbsent || destNome != null) {
      map['dest_nome'] = Variable<String>(destNome);
    }
    map['tipo_emissao'] = Variable<int>(tipoEmissao);
    map['ambiente'] = Variable<int>(ambiente);
    if (!nullToAbsent || informacoesComplementares != null) {
      map['informacoes_complementares'] = Variable<String>(
        informacoesComplementares,
      );
    }
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  NfcesCompanion toCompanion(bool nullToAbsent) {
    return NfcesCompanion(
      id: Value(id),
      empresaId: Value(empresaId),
      numero: Value(numero),
      serie: Value(serie),
      chaveAcesso:
          chaveAcesso == null && nullToAbsent
              ? const Value.absent()
              : Value(chaveAcesso),
      protocolo:
          protocolo == null && nullToAbsent
              ? const Value.absent()
              : Value(protocolo),
      status: Value(status),
      xmlEnvio:
          xmlEnvio == null && nullToAbsent
              ? const Value.absent()
              : Value(xmlEnvio),
      xmlRetorno:
          xmlRetorno == null && nullToAbsent
              ? const Value.absent()
              : Value(xmlRetorno),
      xmlCancelamento:
          xmlCancelamento == null && nullToAbsent
              ? const Value.absent()
              : Value(xmlCancelamento),
      dataEmissao: Value(dataEmissao),
      valorProdutos: Value(valorProdutos),
      valorDesconto: Value(valorDesconto),
      valorFrete: Value(valorFrete),
      valorOutros: Value(valorOutros),
      valorTotal: Value(valorTotal),
      valorTroco: Value(valorTroco),
      valorIcms: Value(valorIcms),
      valorPis: Value(valorPis),
      valorCofins: Value(valorCofins),
      valorTotalTributos: Value(valorTotalTributos),
      clienteId:
          clienteId == null && nullToAbsent
              ? const Value.absent()
              : Value(clienteId),
      destCpfCnpj:
          destCpfCnpj == null && nullToAbsent
              ? const Value.absent()
              : Value(destCpfCnpj),
      destNome:
          destNome == null && nullToAbsent
              ? const Value.absent()
              : Value(destNome),
      tipoEmissao: Value(tipoEmissao),
      ambiente: Value(ambiente),
      informacoesComplementares:
          informacoesComplementares == null && nullToAbsent
              ? const Value.absent()
              : Value(informacoesComplementares),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory Nfce.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Nfce(
      id: serializer.fromJson<int>(json['id']),
      empresaId: serializer.fromJson<int>(json['empresaId']),
      numero: serializer.fromJson<int>(json['numero']),
      serie: serializer.fromJson<int>(json['serie']),
      chaveAcesso: serializer.fromJson<String?>(json['chaveAcesso']),
      protocolo: serializer.fromJson<String?>(json['protocolo']),
      status: $NfcesTable.$converterstatus.fromJson(
        serializer.fromJson<int>(json['status']),
      ),
      xmlEnvio: serializer.fromJson<String?>(json['xmlEnvio']),
      xmlRetorno: serializer.fromJson<String?>(json['xmlRetorno']),
      xmlCancelamento: serializer.fromJson<String?>(json['xmlCancelamento']),
      dataEmissao: serializer.fromJson<DateTime>(json['dataEmissao']),
      valorProdutos: serializer.fromJson<double>(json['valorProdutos']),
      valorDesconto: serializer.fromJson<double>(json['valorDesconto']),
      valorFrete: serializer.fromJson<double>(json['valorFrete']),
      valorOutros: serializer.fromJson<double>(json['valorOutros']),
      valorTotal: serializer.fromJson<double>(json['valorTotal']),
      valorTroco: serializer.fromJson<double>(json['valorTroco']),
      valorIcms: serializer.fromJson<double>(json['valorIcms']),
      valorPis: serializer.fromJson<double>(json['valorPis']),
      valorCofins: serializer.fromJson<double>(json['valorCofins']),
      valorTotalTributos: serializer.fromJson<double>(
        json['valorTotalTributos'],
      ),
      clienteId: serializer.fromJson<int?>(json['clienteId']),
      destCpfCnpj: serializer.fromJson<String?>(json['destCpfCnpj']),
      destNome: serializer.fromJson<String?>(json['destNome']),
      tipoEmissao: serializer.fromJson<int>(json['tipoEmissao']),
      ambiente: serializer.fromJson<int>(json['ambiente']),
      informacoesComplementares: serializer.fromJson<String?>(
        json['informacoesComplementares'],
      ),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'empresaId': serializer.toJson<int>(empresaId),
      'numero': serializer.toJson<int>(numero),
      'serie': serializer.toJson<int>(serie),
      'chaveAcesso': serializer.toJson<String?>(chaveAcesso),
      'protocolo': serializer.toJson<String?>(protocolo),
      'status': serializer.toJson<int>(
        $NfcesTable.$converterstatus.toJson(status),
      ),
      'xmlEnvio': serializer.toJson<String?>(xmlEnvio),
      'xmlRetorno': serializer.toJson<String?>(xmlRetorno),
      'xmlCancelamento': serializer.toJson<String?>(xmlCancelamento),
      'dataEmissao': serializer.toJson<DateTime>(dataEmissao),
      'valorProdutos': serializer.toJson<double>(valorProdutos),
      'valorDesconto': serializer.toJson<double>(valorDesconto),
      'valorFrete': serializer.toJson<double>(valorFrete),
      'valorOutros': serializer.toJson<double>(valorOutros),
      'valorTotal': serializer.toJson<double>(valorTotal),
      'valorTroco': serializer.toJson<double>(valorTroco),
      'valorIcms': serializer.toJson<double>(valorIcms),
      'valorPis': serializer.toJson<double>(valorPis),
      'valorCofins': serializer.toJson<double>(valorCofins),
      'valorTotalTributos': serializer.toJson<double>(valorTotalTributos),
      'clienteId': serializer.toJson<int?>(clienteId),
      'destCpfCnpj': serializer.toJson<String?>(destCpfCnpj),
      'destNome': serializer.toJson<String?>(destNome),
      'tipoEmissao': serializer.toJson<int>(tipoEmissao),
      'ambiente': serializer.toJson<int>(ambiente),
      'informacoesComplementares': serializer.toJson<String?>(
        informacoesComplementares,
      ),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  Nfce copyWith({
    int? id,
    int? empresaId,
    int? numero,
    int? serie,
    Value<String?> chaveAcesso = const Value.absent(),
    Value<String?> protocolo = const Value.absent(),
    NfceStatus? status,
    Value<String?> xmlEnvio = const Value.absent(),
    Value<String?> xmlRetorno = const Value.absent(),
    Value<String?> xmlCancelamento = const Value.absent(),
    DateTime? dataEmissao,
    double? valorProdutos,
    double? valorDesconto,
    double? valorFrete,
    double? valorOutros,
    double? valorTotal,
    double? valorTroco,
    double? valorIcms,
    double? valorPis,
    double? valorCofins,
    double? valorTotalTributos,
    Value<int?> clienteId = const Value.absent(),
    Value<String?> destCpfCnpj = const Value.absent(),
    Value<String?> destNome = const Value.absent(),
    int? tipoEmissao,
    int? ambiente,
    Value<String?> informacoesComplementares = const Value.absent(),
    DateTime? criadoEm,
    DateTime? atualizadoEm,
  }) => Nfce(
    id: id ?? this.id,
    empresaId: empresaId ?? this.empresaId,
    numero: numero ?? this.numero,
    serie: serie ?? this.serie,
    chaveAcesso: chaveAcesso.present ? chaveAcesso.value : this.chaveAcesso,
    protocolo: protocolo.present ? protocolo.value : this.protocolo,
    status: status ?? this.status,
    xmlEnvio: xmlEnvio.present ? xmlEnvio.value : this.xmlEnvio,
    xmlRetorno: xmlRetorno.present ? xmlRetorno.value : this.xmlRetorno,
    xmlCancelamento:
        xmlCancelamento.present ? xmlCancelamento.value : this.xmlCancelamento,
    dataEmissao: dataEmissao ?? this.dataEmissao,
    valorProdutos: valorProdutos ?? this.valorProdutos,
    valorDesconto: valorDesconto ?? this.valorDesconto,
    valorFrete: valorFrete ?? this.valorFrete,
    valorOutros: valorOutros ?? this.valorOutros,
    valorTotal: valorTotal ?? this.valorTotal,
    valorTroco: valorTroco ?? this.valorTroco,
    valorIcms: valorIcms ?? this.valorIcms,
    valorPis: valorPis ?? this.valorPis,
    valorCofins: valorCofins ?? this.valorCofins,
    valorTotalTributos: valorTotalTributos ?? this.valorTotalTributos,
    clienteId: clienteId.present ? clienteId.value : this.clienteId,
    destCpfCnpj: destCpfCnpj.present ? destCpfCnpj.value : this.destCpfCnpj,
    destNome: destNome.present ? destNome.value : this.destNome,
    tipoEmissao: tipoEmissao ?? this.tipoEmissao,
    ambiente: ambiente ?? this.ambiente,
    informacoesComplementares:
        informacoesComplementares.present
            ? informacoesComplementares.value
            : this.informacoesComplementares,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  Nfce copyWithCompanion(NfcesCompanion data) {
    return Nfce(
      id: data.id.present ? data.id.value : this.id,
      empresaId: data.empresaId.present ? data.empresaId.value : this.empresaId,
      numero: data.numero.present ? data.numero.value : this.numero,
      serie: data.serie.present ? data.serie.value : this.serie,
      chaveAcesso:
          data.chaveAcesso.present ? data.chaveAcesso.value : this.chaveAcesso,
      protocolo: data.protocolo.present ? data.protocolo.value : this.protocolo,
      status: data.status.present ? data.status.value : this.status,
      xmlEnvio: data.xmlEnvio.present ? data.xmlEnvio.value : this.xmlEnvio,
      xmlRetorno:
          data.xmlRetorno.present ? data.xmlRetorno.value : this.xmlRetorno,
      xmlCancelamento:
          data.xmlCancelamento.present
              ? data.xmlCancelamento.value
              : this.xmlCancelamento,
      dataEmissao:
          data.dataEmissao.present ? data.dataEmissao.value : this.dataEmissao,
      valorProdutos:
          data.valorProdutos.present
              ? data.valorProdutos.value
              : this.valorProdutos,
      valorDesconto:
          data.valorDesconto.present
              ? data.valorDesconto.value
              : this.valorDesconto,
      valorFrete:
          data.valorFrete.present ? data.valorFrete.value : this.valorFrete,
      valorOutros:
          data.valorOutros.present ? data.valorOutros.value : this.valorOutros,
      valorTotal:
          data.valorTotal.present ? data.valorTotal.value : this.valorTotal,
      valorTroco:
          data.valorTroco.present ? data.valorTroco.value : this.valorTroco,
      valorIcms: data.valorIcms.present ? data.valorIcms.value : this.valorIcms,
      valorPis: data.valorPis.present ? data.valorPis.value : this.valorPis,
      valorCofins:
          data.valorCofins.present ? data.valorCofins.value : this.valorCofins,
      valorTotalTributos:
          data.valorTotalTributos.present
              ? data.valorTotalTributos.value
              : this.valorTotalTributos,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      destCpfCnpj:
          data.destCpfCnpj.present ? data.destCpfCnpj.value : this.destCpfCnpj,
      destNome: data.destNome.present ? data.destNome.value : this.destNome,
      tipoEmissao:
          data.tipoEmissao.present ? data.tipoEmissao.value : this.tipoEmissao,
      ambiente: data.ambiente.present ? data.ambiente.value : this.ambiente,
      informacoesComplementares:
          data.informacoesComplementares.present
              ? data.informacoesComplementares.value
              : this.informacoesComplementares,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm:
          data.atualizadoEm.present
              ? data.atualizadoEm.value
              : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Nfce(')
          ..write('id: $id, ')
          ..write('empresaId: $empresaId, ')
          ..write('numero: $numero, ')
          ..write('serie: $serie, ')
          ..write('chaveAcesso: $chaveAcesso, ')
          ..write('protocolo: $protocolo, ')
          ..write('status: $status, ')
          ..write('xmlEnvio: $xmlEnvio, ')
          ..write('xmlRetorno: $xmlRetorno, ')
          ..write('xmlCancelamento: $xmlCancelamento, ')
          ..write('dataEmissao: $dataEmissao, ')
          ..write('valorProdutos: $valorProdutos, ')
          ..write('valorDesconto: $valorDesconto, ')
          ..write('valorFrete: $valorFrete, ')
          ..write('valorOutros: $valorOutros, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('valorTroco: $valorTroco, ')
          ..write('valorIcms: $valorIcms, ')
          ..write('valorPis: $valorPis, ')
          ..write('valorCofins: $valorCofins, ')
          ..write('valorTotalTributos: $valorTotalTributos, ')
          ..write('clienteId: $clienteId, ')
          ..write('destCpfCnpj: $destCpfCnpj, ')
          ..write('destNome: $destNome, ')
          ..write('tipoEmissao: $tipoEmissao, ')
          ..write('ambiente: $ambiente, ')
          ..write('informacoesComplementares: $informacoesComplementares, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    empresaId,
    numero,
    serie,
    chaveAcesso,
    protocolo,
    status,
    xmlEnvio,
    xmlRetorno,
    xmlCancelamento,
    dataEmissao,
    valorProdutos,
    valorDesconto,
    valorFrete,
    valorOutros,
    valorTotal,
    valorTroco,
    valorIcms,
    valorPis,
    valorCofins,
    valorTotalTributos,
    clienteId,
    destCpfCnpj,
    destNome,
    tipoEmissao,
    ambiente,
    informacoesComplementares,
    criadoEm,
    atualizadoEm,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Nfce &&
          other.id == this.id &&
          other.empresaId == this.empresaId &&
          other.numero == this.numero &&
          other.serie == this.serie &&
          other.chaveAcesso == this.chaveAcesso &&
          other.protocolo == this.protocolo &&
          other.status == this.status &&
          other.xmlEnvio == this.xmlEnvio &&
          other.xmlRetorno == this.xmlRetorno &&
          other.xmlCancelamento == this.xmlCancelamento &&
          other.dataEmissao == this.dataEmissao &&
          other.valorProdutos == this.valorProdutos &&
          other.valorDesconto == this.valorDesconto &&
          other.valorFrete == this.valorFrete &&
          other.valorOutros == this.valorOutros &&
          other.valorTotal == this.valorTotal &&
          other.valorTroco == this.valorTroco &&
          other.valorIcms == this.valorIcms &&
          other.valorPis == this.valorPis &&
          other.valorCofins == this.valorCofins &&
          other.valorTotalTributos == this.valorTotalTributos &&
          other.clienteId == this.clienteId &&
          other.destCpfCnpj == this.destCpfCnpj &&
          other.destNome == this.destNome &&
          other.tipoEmissao == this.tipoEmissao &&
          other.ambiente == this.ambiente &&
          other.informacoesComplementares == this.informacoesComplementares &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm);
}

class NfcesCompanion extends UpdateCompanion<Nfce> {
  final Value<int> id;
  final Value<int> empresaId;
  final Value<int> numero;
  final Value<int> serie;
  final Value<String?> chaveAcesso;
  final Value<String?> protocolo;
  final Value<NfceStatus> status;
  final Value<String?> xmlEnvio;
  final Value<String?> xmlRetorno;
  final Value<String?> xmlCancelamento;
  final Value<DateTime> dataEmissao;
  final Value<double> valorProdutos;
  final Value<double> valorDesconto;
  final Value<double> valorFrete;
  final Value<double> valorOutros;
  final Value<double> valorTotal;
  final Value<double> valorTroco;
  final Value<double> valorIcms;
  final Value<double> valorPis;
  final Value<double> valorCofins;
  final Value<double> valorTotalTributos;
  final Value<int?> clienteId;
  final Value<String?> destCpfCnpj;
  final Value<String?> destNome;
  final Value<int> tipoEmissao;
  final Value<int> ambiente;
  final Value<String?> informacoesComplementares;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  const NfcesCompanion({
    this.id = const Value.absent(),
    this.empresaId = const Value.absent(),
    this.numero = const Value.absent(),
    this.serie = const Value.absent(),
    this.chaveAcesso = const Value.absent(),
    this.protocolo = const Value.absent(),
    this.status = const Value.absent(),
    this.xmlEnvio = const Value.absent(),
    this.xmlRetorno = const Value.absent(),
    this.xmlCancelamento = const Value.absent(),
    this.dataEmissao = const Value.absent(),
    this.valorProdutos = const Value.absent(),
    this.valorDesconto = const Value.absent(),
    this.valorFrete = const Value.absent(),
    this.valorOutros = const Value.absent(),
    this.valorTotal = const Value.absent(),
    this.valorTroco = const Value.absent(),
    this.valorIcms = const Value.absent(),
    this.valorPis = const Value.absent(),
    this.valorCofins = const Value.absent(),
    this.valorTotalTributos = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.destCpfCnpj = const Value.absent(),
    this.destNome = const Value.absent(),
    this.tipoEmissao = const Value.absent(),
    this.ambiente = const Value.absent(),
    this.informacoesComplementares = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  NfcesCompanion.insert({
    this.id = const Value.absent(),
    required int empresaId,
    required int numero,
    this.serie = const Value.absent(),
    this.chaveAcesso = const Value.absent(),
    this.protocolo = const Value.absent(),
    required NfceStatus status,
    this.xmlEnvio = const Value.absent(),
    this.xmlRetorno = const Value.absent(),
    this.xmlCancelamento = const Value.absent(),
    required DateTime dataEmissao,
    this.valorProdutos = const Value.absent(),
    this.valorDesconto = const Value.absent(),
    this.valorFrete = const Value.absent(),
    this.valorOutros = const Value.absent(),
    this.valorTotal = const Value.absent(),
    this.valorTroco = const Value.absent(),
    this.valorIcms = const Value.absent(),
    this.valorPis = const Value.absent(),
    this.valorCofins = const Value.absent(),
    this.valorTotalTributos = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.destCpfCnpj = const Value.absent(),
    this.destNome = const Value.absent(),
    this.tipoEmissao = const Value.absent(),
    this.ambiente = const Value.absent(),
    this.informacoesComplementares = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : empresaId = Value(empresaId),
       numero = Value(numero),
       status = Value(status),
       dataEmissao = Value(dataEmissao);
  static Insertable<Nfce> custom({
    Expression<int>? id,
    Expression<int>? empresaId,
    Expression<int>? numero,
    Expression<int>? serie,
    Expression<String>? chaveAcesso,
    Expression<String>? protocolo,
    Expression<int>? status,
    Expression<String>? xmlEnvio,
    Expression<String>? xmlRetorno,
    Expression<String>? xmlCancelamento,
    Expression<DateTime>? dataEmissao,
    Expression<double>? valorProdutos,
    Expression<double>? valorDesconto,
    Expression<double>? valorFrete,
    Expression<double>? valorOutros,
    Expression<double>? valorTotal,
    Expression<double>? valorTroco,
    Expression<double>? valorIcms,
    Expression<double>? valorPis,
    Expression<double>? valorCofins,
    Expression<double>? valorTotalTributos,
    Expression<int>? clienteId,
    Expression<String>? destCpfCnpj,
    Expression<String>? destNome,
    Expression<int>? tipoEmissao,
    Expression<int>? ambiente,
    Expression<String>? informacoesComplementares,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (empresaId != null) 'empresa_id': empresaId,
      if (numero != null) 'numero': numero,
      if (serie != null) 'serie': serie,
      if (chaveAcesso != null) 'chave_acesso': chaveAcesso,
      if (protocolo != null) 'protocolo': protocolo,
      if (status != null) 'status': status,
      if (xmlEnvio != null) 'xml_envio': xmlEnvio,
      if (xmlRetorno != null) 'xml_retorno': xmlRetorno,
      if (xmlCancelamento != null) 'xml_cancelamento': xmlCancelamento,
      if (dataEmissao != null) 'data_emissao': dataEmissao,
      if (valorProdutos != null) 'valor_produtos': valorProdutos,
      if (valorDesconto != null) 'valor_desconto': valorDesconto,
      if (valorFrete != null) 'valor_frete': valorFrete,
      if (valorOutros != null) 'valor_outros': valorOutros,
      if (valorTotal != null) 'valor_total': valorTotal,
      if (valorTroco != null) 'valor_troco': valorTroco,
      if (valorIcms != null) 'valor_icms': valorIcms,
      if (valorPis != null) 'valor_pis': valorPis,
      if (valorCofins != null) 'valor_cofins': valorCofins,
      if (valorTotalTributos != null)
        'valor_total_tributos': valorTotalTributos,
      if (clienteId != null) 'cliente_id': clienteId,
      if (destCpfCnpj != null) 'dest_cpf_cnpj': destCpfCnpj,
      if (destNome != null) 'dest_nome': destNome,
      if (tipoEmissao != null) 'tipo_emissao': tipoEmissao,
      if (ambiente != null) 'ambiente': ambiente,
      if (informacoesComplementares != null)
        'informacoes_complementares': informacoesComplementares,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  NfcesCompanion copyWith({
    Value<int>? id,
    Value<int>? empresaId,
    Value<int>? numero,
    Value<int>? serie,
    Value<String?>? chaveAcesso,
    Value<String?>? protocolo,
    Value<NfceStatus>? status,
    Value<String?>? xmlEnvio,
    Value<String?>? xmlRetorno,
    Value<String?>? xmlCancelamento,
    Value<DateTime>? dataEmissao,
    Value<double>? valorProdutos,
    Value<double>? valorDesconto,
    Value<double>? valorFrete,
    Value<double>? valorOutros,
    Value<double>? valorTotal,
    Value<double>? valorTroco,
    Value<double>? valorIcms,
    Value<double>? valorPis,
    Value<double>? valorCofins,
    Value<double>? valorTotalTributos,
    Value<int?>? clienteId,
    Value<String?>? destCpfCnpj,
    Value<String?>? destNome,
    Value<int>? tipoEmissao,
    Value<int>? ambiente,
    Value<String?>? informacoesComplementares,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
  }) {
    return NfcesCompanion(
      id: id ?? this.id,
      empresaId: empresaId ?? this.empresaId,
      numero: numero ?? this.numero,
      serie: serie ?? this.serie,
      chaveAcesso: chaveAcesso ?? this.chaveAcesso,
      protocolo: protocolo ?? this.protocolo,
      status: status ?? this.status,
      xmlEnvio: xmlEnvio ?? this.xmlEnvio,
      xmlRetorno: xmlRetorno ?? this.xmlRetorno,
      xmlCancelamento: xmlCancelamento ?? this.xmlCancelamento,
      dataEmissao: dataEmissao ?? this.dataEmissao,
      valorProdutos: valorProdutos ?? this.valorProdutos,
      valorDesconto: valorDesconto ?? this.valorDesconto,
      valorFrete: valorFrete ?? this.valorFrete,
      valorOutros: valorOutros ?? this.valorOutros,
      valorTotal: valorTotal ?? this.valorTotal,
      valorTroco: valorTroco ?? this.valorTroco,
      valorIcms: valorIcms ?? this.valorIcms,
      valorPis: valorPis ?? this.valorPis,
      valorCofins: valorCofins ?? this.valorCofins,
      valorTotalTributos: valorTotalTributos ?? this.valorTotalTributos,
      clienteId: clienteId ?? this.clienteId,
      destCpfCnpj: destCpfCnpj ?? this.destCpfCnpj,
      destNome: destNome ?? this.destNome,
      tipoEmissao: tipoEmissao ?? this.tipoEmissao,
      ambiente: ambiente ?? this.ambiente,
      informacoesComplementares:
          informacoesComplementares ?? this.informacoesComplementares,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (empresaId.present) {
      map['empresa_id'] = Variable<int>(empresaId.value);
    }
    if (numero.present) {
      map['numero'] = Variable<int>(numero.value);
    }
    if (serie.present) {
      map['serie'] = Variable<int>(serie.value);
    }
    if (chaveAcesso.present) {
      map['chave_acesso'] = Variable<String>(chaveAcesso.value);
    }
    if (protocolo.present) {
      map['protocolo'] = Variable<String>(protocolo.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(
        $NfcesTable.$converterstatus.toSql(status.value),
      );
    }
    if (xmlEnvio.present) {
      map['xml_envio'] = Variable<String>(xmlEnvio.value);
    }
    if (xmlRetorno.present) {
      map['xml_retorno'] = Variable<String>(xmlRetorno.value);
    }
    if (xmlCancelamento.present) {
      map['xml_cancelamento'] = Variable<String>(xmlCancelamento.value);
    }
    if (dataEmissao.present) {
      map['data_emissao'] = Variable<DateTime>(dataEmissao.value);
    }
    if (valorProdutos.present) {
      map['valor_produtos'] = Variable<double>(valorProdutos.value);
    }
    if (valorDesconto.present) {
      map['valor_desconto'] = Variable<double>(valorDesconto.value);
    }
    if (valorFrete.present) {
      map['valor_frete'] = Variable<double>(valorFrete.value);
    }
    if (valorOutros.present) {
      map['valor_outros'] = Variable<double>(valorOutros.value);
    }
    if (valorTotal.present) {
      map['valor_total'] = Variable<double>(valorTotal.value);
    }
    if (valorTroco.present) {
      map['valor_troco'] = Variable<double>(valorTroco.value);
    }
    if (valorIcms.present) {
      map['valor_icms'] = Variable<double>(valorIcms.value);
    }
    if (valorPis.present) {
      map['valor_pis'] = Variable<double>(valorPis.value);
    }
    if (valorCofins.present) {
      map['valor_cofins'] = Variable<double>(valorCofins.value);
    }
    if (valorTotalTributos.present) {
      map['valor_total_tributos'] = Variable<double>(valorTotalTributos.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (destCpfCnpj.present) {
      map['dest_cpf_cnpj'] = Variable<String>(destCpfCnpj.value);
    }
    if (destNome.present) {
      map['dest_nome'] = Variable<String>(destNome.value);
    }
    if (tipoEmissao.present) {
      map['tipo_emissao'] = Variable<int>(tipoEmissao.value);
    }
    if (ambiente.present) {
      map['ambiente'] = Variable<int>(ambiente.value);
    }
    if (informacoesComplementares.present) {
      map['informacoes_complementares'] = Variable<String>(
        informacoesComplementares.value,
      );
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NfcesCompanion(')
          ..write('id: $id, ')
          ..write('empresaId: $empresaId, ')
          ..write('numero: $numero, ')
          ..write('serie: $serie, ')
          ..write('chaveAcesso: $chaveAcesso, ')
          ..write('protocolo: $protocolo, ')
          ..write('status: $status, ')
          ..write('xmlEnvio: $xmlEnvio, ')
          ..write('xmlRetorno: $xmlRetorno, ')
          ..write('xmlCancelamento: $xmlCancelamento, ')
          ..write('dataEmissao: $dataEmissao, ')
          ..write('valorProdutos: $valorProdutos, ')
          ..write('valorDesconto: $valorDesconto, ')
          ..write('valorFrete: $valorFrete, ')
          ..write('valorOutros: $valorOutros, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('valorTroco: $valorTroco, ')
          ..write('valorIcms: $valorIcms, ')
          ..write('valorPis: $valorPis, ')
          ..write('valorCofins: $valorCofins, ')
          ..write('valorTotalTributos: $valorTotalTributos, ')
          ..write('clienteId: $clienteId, ')
          ..write('destCpfCnpj: $destCpfCnpj, ')
          ..write('destNome: $destNome, ')
          ..write('tipoEmissao: $tipoEmissao, ')
          ..write('ambiente: $ambiente, ')
          ..write('informacoesComplementares: $informacoesComplementares, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $ItensNfceTable extends ItensNfce
    with TableInfo<$ItensNfceTable, ItensNfceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItensNfceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nfceIdMeta = const VerificationMeta('nfceId');
  @override
  late final GeneratedColumn<int> nfceId = GeneratedColumn<int>(
    'nfce_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES nfces (id)',
    ),
  );
  static const VerificationMeta _produtoIdMeta = const VerificationMeta(
    'produtoId',
  );
  @override
  late final GeneratedColumn<int> produtoId = GeneratedColumn<int>(
    'produto_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produtos (id)',
    ),
  );
  static const VerificationMeta _numeroItemMeta = const VerificationMeta(
    'numeroItem',
  );
  @override
  late final GeneratedColumn<int> numeroItem = GeneratedColumn<int>(
    'numero_item',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ncmMeta = const VerificationMeta('ncm');
  @override
  late final GeneratedColumn<String> ncm = GeneratedColumn<String>(
    'ncm',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cfopMeta = const VerificationMeta('cfop');
  @override
  late final GeneratedColumn<String> cfop = GeneratedColumn<String>(
    'cfop',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gtinMeta = const VerificationMeta('gtin');
  @override
  late final GeneratedColumn<String> gtin = GeneratedColumn<String>(
    'gtin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantidadeMeta = const VerificationMeta(
    'quantidade',
  );
  @override
  late final GeneratedColumn<double> quantidade = GeneratedColumn<double>(
    'quantidade',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorUnitarioMeta = const VerificationMeta(
    'valorUnitario',
  );
  @override
  late final GeneratedColumn<double> valorUnitario = GeneratedColumn<double>(
    'valor_unitario',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorTotalMeta = const VerificationMeta(
    'valorTotal',
  );
  @override
  late final GeneratedColumn<double> valorTotal = GeneratedColumn<double>(
    'valor_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorDescontoMeta = const VerificationMeta(
    'valorDesconto',
  );
  @override
  late final GeneratedColumn<double> valorDesconto = GeneratedColumn<double>(
    'valor_desconto',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _icmsOrigemMeta = const VerificationMeta(
    'icmsOrigem',
  );
  @override
  late final GeneratedColumn<int> icmsOrigem = GeneratedColumn<int>(
    'icms_origem',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _icmsCstMeta = const VerificationMeta(
    'icmsCst',
  );
  @override
  late final GeneratedColumn<String> icmsCst = GeneratedColumn<String>(
    'icms_cst',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _icmsBaseCalculoMeta = const VerificationMeta(
    'icmsBaseCalculo',
  );
  @override
  late final GeneratedColumn<double> icmsBaseCalculo = GeneratedColumn<double>(
    'icms_base_calculo',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _icmsAliquotaMeta = const VerificationMeta(
    'icmsAliquota',
  );
  @override
  late final GeneratedColumn<double> icmsAliquota = GeneratedColumn<double>(
    'icms_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _icmsValorMeta = const VerificationMeta(
    'icmsValor',
  );
  @override
  late final GeneratedColumn<double> icmsValor = GeneratedColumn<double>(
    'icms_valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _pisCstMeta = const VerificationMeta('pisCst');
  @override
  late final GeneratedColumn<String> pisCst = GeneratedColumn<String>(
    'pis_cst',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pisBaseCalculoMeta = const VerificationMeta(
    'pisBaseCalculo',
  );
  @override
  late final GeneratedColumn<double> pisBaseCalculo = GeneratedColumn<double>(
    'pis_base_calculo',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _pisAliquotaMeta = const VerificationMeta(
    'pisAliquota',
  );
  @override
  late final GeneratedColumn<double> pisAliquota = GeneratedColumn<double>(
    'pis_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _pisValorMeta = const VerificationMeta(
    'pisValor',
  );
  @override
  late final GeneratedColumn<double> pisValor = GeneratedColumn<double>(
    'pis_valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _cofinsCstMeta = const VerificationMeta(
    'cofinsCst',
  );
  @override
  late final GeneratedColumn<String> cofinsCst = GeneratedColumn<String>(
    'cofins_cst',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cofinsBaseCalculoMeta = const VerificationMeta(
    'cofinsBaseCalculo',
  );
  @override
  late final GeneratedColumn<double> cofinsBaseCalculo =
      GeneratedColumn<double>(
        'cofins_base_calculo',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _cofinsAliquotaMeta = const VerificationMeta(
    'cofinsAliquota',
  );
  @override
  late final GeneratedColumn<double> cofinsAliquota = GeneratedColumn<double>(
    'cofins_aliquota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _cofinsValorMeta = const VerificationMeta(
    'cofinsValor',
  );
  @override
  late final GeneratedColumn<double> cofinsValor = GeneratedColumn<double>(
    'cofins_valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _informacoesAdicionaisMeta =
      const VerificationMeta('informacoesAdicionais');
  @override
  late final GeneratedColumn<String> informacoesAdicionais =
      GeneratedColumn<String>(
        'informacoes_adicionais',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nfceId,
    produtoId,
    numeroItem,
    descricao,
    ncm,
    cfop,
    unidade,
    gtin,
    quantidade,
    valorUnitario,
    valorTotal,
    valorDesconto,
    icmsOrigem,
    icmsCst,
    icmsBaseCalculo,
    icmsAliquota,
    icmsValor,
    pisCst,
    pisBaseCalculo,
    pisAliquota,
    pisValor,
    cofinsCst,
    cofinsBaseCalculo,
    cofinsAliquota,
    cofinsValor,
    informacoesAdicionais,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'itens_nfce';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItensNfceData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nfce_id')) {
      context.handle(
        _nfceIdMeta,
        nfceId.isAcceptableOrUnknown(data['nfce_id']!, _nfceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_nfceIdMeta);
    }
    if (data.containsKey('produto_id')) {
      context.handle(
        _produtoIdMeta,
        produtoId.isAcceptableOrUnknown(data['produto_id']!, _produtoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produtoIdMeta);
    }
    if (data.containsKey('numero_item')) {
      context.handle(
        _numeroItemMeta,
        numeroItem.isAcceptableOrUnknown(data['numero_item']!, _numeroItemMeta),
      );
    } else if (isInserting) {
      context.missing(_numeroItemMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('ncm')) {
      context.handle(
        _ncmMeta,
        ncm.isAcceptableOrUnknown(data['ncm']!, _ncmMeta),
      );
    } else if (isInserting) {
      context.missing(_ncmMeta);
    }
    if (data.containsKey('cfop')) {
      context.handle(
        _cfopMeta,
        cfop.isAcceptableOrUnknown(data['cfop']!, _cfopMeta),
      );
    } else if (isInserting) {
      context.missing(_cfopMeta);
    }
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadeMeta);
    }
    if (data.containsKey('gtin')) {
      context.handle(
        _gtinMeta,
        gtin.isAcceptableOrUnknown(data['gtin']!, _gtinMeta),
      );
    }
    if (data.containsKey('quantidade')) {
      context.handle(
        _quantidadeMeta,
        quantidade.isAcceptableOrUnknown(data['quantidade']!, _quantidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_quantidadeMeta);
    }
    if (data.containsKey('valor_unitario')) {
      context.handle(
        _valorUnitarioMeta,
        valorUnitario.isAcceptableOrUnknown(
          data['valor_unitario']!,
          _valorUnitarioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_valorUnitarioMeta);
    }
    if (data.containsKey('valor_total')) {
      context.handle(
        _valorTotalMeta,
        valorTotal.isAcceptableOrUnknown(data['valor_total']!, _valorTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_valorTotalMeta);
    }
    if (data.containsKey('valor_desconto')) {
      context.handle(
        _valorDescontoMeta,
        valorDesconto.isAcceptableOrUnknown(
          data['valor_desconto']!,
          _valorDescontoMeta,
        ),
      );
    }
    if (data.containsKey('icms_origem')) {
      context.handle(
        _icmsOrigemMeta,
        icmsOrigem.isAcceptableOrUnknown(data['icms_origem']!, _icmsOrigemMeta),
      );
    }
    if (data.containsKey('icms_cst')) {
      context.handle(
        _icmsCstMeta,
        icmsCst.isAcceptableOrUnknown(data['icms_cst']!, _icmsCstMeta),
      );
    } else if (isInserting) {
      context.missing(_icmsCstMeta);
    }
    if (data.containsKey('icms_base_calculo')) {
      context.handle(
        _icmsBaseCalculoMeta,
        icmsBaseCalculo.isAcceptableOrUnknown(
          data['icms_base_calculo']!,
          _icmsBaseCalculoMeta,
        ),
      );
    }
    if (data.containsKey('icms_aliquota')) {
      context.handle(
        _icmsAliquotaMeta,
        icmsAliquota.isAcceptableOrUnknown(
          data['icms_aliquota']!,
          _icmsAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('icms_valor')) {
      context.handle(
        _icmsValorMeta,
        icmsValor.isAcceptableOrUnknown(data['icms_valor']!, _icmsValorMeta),
      );
    }
    if (data.containsKey('pis_cst')) {
      context.handle(
        _pisCstMeta,
        pisCst.isAcceptableOrUnknown(data['pis_cst']!, _pisCstMeta),
      );
    } else if (isInserting) {
      context.missing(_pisCstMeta);
    }
    if (data.containsKey('pis_base_calculo')) {
      context.handle(
        _pisBaseCalculoMeta,
        pisBaseCalculo.isAcceptableOrUnknown(
          data['pis_base_calculo']!,
          _pisBaseCalculoMeta,
        ),
      );
    }
    if (data.containsKey('pis_aliquota')) {
      context.handle(
        _pisAliquotaMeta,
        pisAliquota.isAcceptableOrUnknown(
          data['pis_aliquota']!,
          _pisAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('pis_valor')) {
      context.handle(
        _pisValorMeta,
        pisValor.isAcceptableOrUnknown(data['pis_valor']!, _pisValorMeta),
      );
    }
    if (data.containsKey('cofins_cst')) {
      context.handle(
        _cofinsCstMeta,
        cofinsCst.isAcceptableOrUnknown(data['cofins_cst']!, _cofinsCstMeta),
      );
    } else if (isInserting) {
      context.missing(_cofinsCstMeta);
    }
    if (data.containsKey('cofins_base_calculo')) {
      context.handle(
        _cofinsBaseCalculoMeta,
        cofinsBaseCalculo.isAcceptableOrUnknown(
          data['cofins_base_calculo']!,
          _cofinsBaseCalculoMeta,
        ),
      );
    }
    if (data.containsKey('cofins_aliquota')) {
      context.handle(
        _cofinsAliquotaMeta,
        cofinsAliquota.isAcceptableOrUnknown(
          data['cofins_aliquota']!,
          _cofinsAliquotaMeta,
        ),
      );
    }
    if (data.containsKey('cofins_valor')) {
      context.handle(
        _cofinsValorMeta,
        cofinsValor.isAcceptableOrUnknown(
          data['cofins_valor']!,
          _cofinsValorMeta,
        ),
      );
    }
    if (data.containsKey('informacoes_adicionais')) {
      context.handle(
        _informacoesAdicionaisMeta,
        informacoesAdicionais.isAcceptableOrUnknown(
          data['informacoes_adicionais']!,
          _informacoesAdicionaisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItensNfceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItensNfceData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      nfceId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}nfce_id'],
          )!,
      produtoId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}produto_id'],
          )!,
      numeroItem:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}numero_item'],
          )!,
      descricao:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}descricao'],
          )!,
      ncm:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}ncm'],
          )!,
      cfop:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}cfop'],
          )!,
      unidade:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unidade'],
          )!,
      gtin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gtin'],
      ),
      quantidade:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}quantidade'],
          )!,
      valorUnitario:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_unitario'],
          )!,
      valorTotal:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_total'],
          )!,
      valorDesconto:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor_desconto'],
          )!,
      icmsOrigem:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}icms_origem'],
          )!,
      icmsCst:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}icms_cst'],
          )!,
      icmsBaseCalculo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}icms_base_calculo'],
          )!,
      icmsAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}icms_aliquota'],
          )!,
      icmsValor:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}icms_valor'],
          )!,
      pisCst:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}pis_cst'],
          )!,
      pisBaseCalculo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}pis_base_calculo'],
          )!,
      pisAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}pis_aliquota'],
          )!,
      pisValor:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}pis_valor'],
          )!,
      cofinsCst:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}cofins_cst'],
          )!,
      cofinsBaseCalculo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}cofins_base_calculo'],
          )!,
      cofinsAliquota:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}cofins_aliquota'],
          )!,
      cofinsValor:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}cofins_valor'],
          )!,
      informacoesAdicionais: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}informacoes_adicionais'],
      ),
    );
  }

  @override
  $ItensNfceTable createAlias(String alias) {
    return $ItensNfceTable(attachedDatabase, alias);
  }
}

class ItensNfceData extends DataClass implements Insertable<ItensNfceData> {
  final int id;
  final int nfceId;
  final int produtoId;
  final int numeroItem;
  final String descricao;
  final String ncm;
  final String cfop;
  final String unidade;
  final String? gtin;
  final double quantidade;
  final double valorUnitario;
  final double valorTotal;
  final double valorDesconto;
  final int icmsOrigem;
  final String icmsCst;
  final double icmsBaseCalculo;
  final double icmsAliquota;
  final double icmsValor;
  final String pisCst;
  final double pisBaseCalculo;
  final double pisAliquota;
  final double pisValor;
  final String cofinsCst;
  final double cofinsBaseCalculo;
  final double cofinsAliquota;
  final double cofinsValor;
  final String? informacoesAdicionais;
  const ItensNfceData({
    required this.id,
    required this.nfceId,
    required this.produtoId,
    required this.numeroItem,
    required this.descricao,
    required this.ncm,
    required this.cfop,
    required this.unidade,
    this.gtin,
    required this.quantidade,
    required this.valorUnitario,
    required this.valorTotal,
    required this.valorDesconto,
    required this.icmsOrigem,
    required this.icmsCst,
    required this.icmsBaseCalculo,
    required this.icmsAliquota,
    required this.icmsValor,
    required this.pisCst,
    required this.pisBaseCalculo,
    required this.pisAliquota,
    required this.pisValor,
    required this.cofinsCst,
    required this.cofinsBaseCalculo,
    required this.cofinsAliquota,
    required this.cofinsValor,
    this.informacoesAdicionais,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nfce_id'] = Variable<int>(nfceId);
    map['produto_id'] = Variable<int>(produtoId);
    map['numero_item'] = Variable<int>(numeroItem);
    map['descricao'] = Variable<String>(descricao);
    map['ncm'] = Variable<String>(ncm);
    map['cfop'] = Variable<String>(cfop);
    map['unidade'] = Variable<String>(unidade);
    if (!nullToAbsent || gtin != null) {
      map['gtin'] = Variable<String>(gtin);
    }
    map['quantidade'] = Variable<double>(quantidade);
    map['valor_unitario'] = Variable<double>(valorUnitario);
    map['valor_total'] = Variable<double>(valorTotal);
    map['valor_desconto'] = Variable<double>(valorDesconto);
    map['icms_origem'] = Variable<int>(icmsOrigem);
    map['icms_cst'] = Variable<String>(icmsCst);
    map['icms_base_calculo'] = Variable<double>(icmsBaseCalculo);
    map['icms_aliquota'] = Variable<double>(icmsAliquota);
    map['icms_valor'] = Variable<double>(icmsValor);
    map['pis_cst'] = Variable<String>(pisCst);
    map['pis_base_calculo'] = Variable<double>(pisBaseCalculo);
    map['pis_aliquota'] = Variable<double>(pisAliquota);
    map['pis_valor'] = Variable<double>(pisValor);
    map['cofins_cst'] = Variable<String>(cofinsCst);
    map['cofins_base_calculo'] = Variable<double>(cofinsBaseCalculo);
    map['cofins_aliquota'] = Variable<double>(cofinsAliquota);
    map['cofins_valor'] = Variable<double>(cofinsValor);
    if (!nullToAbsent || informacoesAdicionais != null) {
      map['informacoes_adicionais'] = Variable<String>(informacoesAdicionais);
    }
    return map;
  }

  ItensNfceCompanion toCompanion(bool nullToAbsent) {
    return ItensNfceCompanion(
      id: Value(id),
      nfceId: Value(nfceId),
      produtoId: Value(produtoId),
      numeroItem: Value(numeroItem),
      descricao: Value(descricao),
      ncm: Value(ncm),
      cfop: Value(cfop),
      unidade: Value(unidade),
      gtin: gtin == null && nullToAbsent ? const Value.absent() : Value(gtin),
      quantidade: Value(quantidade),
      valorUnitario: Value(valorUnitario),
      valorTotal: Value(valorTotal),
      valorDesconto: Value(valorDesconto),
      icmsOrigem: Value(icmsOrigem),
      icmsCst: Value(icmsCst),
      icmsBaseCalculo: Value(icmsBaseCalculo),
      icmsAliquota: Value(icmsAliquota),
      icmsValor: Value(icmsValor),
      pisCst: Value(pisCst),
      pisBaseCalculo: Value(pisBaseCalculo),
      pisAliquota: Value(pisAliquota),
      pisValor: Value(pisValor),
      cofinsCst: Value(cofinsCst),
      cofinsBaseCalculo: Value(cofinsBaseCalculo),
      cofinsAliquota: Value(cofinsAliquota),
      cofinsValor: Value(cofinsValor),
      informacoesAdicionais:
          informacoesAdicionais == null && nullToAbsent
              ? const Value.absent()
              : Value(informacoesAdicionais),
    );
  }

  factory ItensNfceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItensNfceData(
      id: serializer.fromJson<int>(json['id']),
      nfceId: serializer.fromJson<int>(json['nfceId']),
      produtoId: serializer.fromJson<int>(json['produtoId']),
      numeroItem: serializer.fromJson<int>(json['numeroItem']),
      descricao: serializer.fromJson<String>(json['descricao']),
      ncm: serializer.fromJson<String>(json['ncm']),
      cfop: serializer.fromJson<String>(json['cfop']),
      unidade: serializer.fromJson<String>(json['unidade']),
      gtin: serializer.fromJson<String?>(json['gtin']),
      quantidade: serializer.fromJson<double>(json['quantidade']),
      valorUnitario: serializer.fromJson<double>(json['valorUnitario']),
      valorTotal: serializer.fromJson<double>(json['valorTotal']),
      valorDesconto: serializer.fromJson<double>(json['valorDesconto']),
      icmsOrigem: serializer.fromJson<int>(json['icmsOrigem']),
      icmsCst: serializer.fromJson<String>(json['icmsCst']),
      icmsBaseCalculo: serializer.fromJson<double>(json['icmsBaseCalculo']),
      icmsAliquota: serializer.fromJson<double>(json['icmsAliquota']),
      icmsValor: serializer.fromJson<double>(json['icmsValor']),
      pisCst: serializer.fromJson<String>(json['pisCst']),
      pisBaseCalculo: serializer.fromJson<double>(json['pisBaseCalculo']),
      pisAliquota: serializer.fromJson<double>(json['pisAliquota']),
      pisValor: serializer.fromJson<double>(json['pisValor']),
      cofinsCst: serializer.fromJson<String>(json['cofinsCst']),
      cofinsBaseCalculo: serializer.fromJson<double>(json['cofinsBaseCalculo']),
      cofinsAliquota: serializer.fromJson<double>(json['cofinsAliquota']),
      cofinsValor: serializer.fromJson<double>(json['cofinsValor']),
      informacoesAdicionais: serializer.fromJson<String?>(
        json['informacoesAdicionais'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nfceId': serializer.toJson<int>(nfceId),
      'produtoId': serializer.toJson<int>(produtoId),
      'numeroItem': serializer.toJson<int>(numeroItem),
      'descricao': serializer.toJson<String>(descricao),
      'ncm': serializer.toJson<String>(ncm),
      'cfop': serializer.toJson<String>(cfop),
      'unidade': serializer.toJson<String>(unidade),
      'gtin': serializer.toJson<String?>(gtin),
      'quantidade': serializer.toJson<double>(quantidade),
      'valorUnitario': serializer.toJson<double>(valorUnitario),
      'valorTotal': serializer.toJson<double>(valorTotal),
      'valorDesconto': serializer.toJson<double>(valorDesconto),
      'icmsOrigem': serializer.toJson<int>(icmsOrigem),
      'icmsCst': serializer.toJson<String>(icmsCst),
      'icmsBaseCalculo': serializer.toJson<double>(icmsBaseCalculo),
      'icmsAliquota': serializer.toJson<double>(icmsAliquota),
      'icmsValor': serializer.toJson<double>(icmsValor),
      'pisCst': serializer.toJson<String>(pisCst),
      'pisBaseCalculo': serializer.toJson<double>(pisBaseCalculo),
      'pisAliquota': serializer.toJson<double>(pisAliquota),
      'pisValor': serializer.toJson<double>(pisValor),
      'cofinsCst': serializer.toJson<String>(cofinsCst),
      'cofinsBaseCalculo': serializer.toJson<double>(cofinsBaseCalculo),
      'cofinsAliquota': serializer.toJson<double>(cofinsAliquota),
      'cofinsValor': serializer.toJson<double>(cofinsValor),
      'informacoesAdicionais': serializer.toJson<String?>(
        informacoesAdicionais,
      ),
    };
  }

  ItensNfceData copyWith({
    int? id,
    int? nfceId,
    int? produtoId,
    int? numeroItem,
    String? descricao,
    String? ncm,
    String? cfop,
    String? unidade,
    Value<String?> gtin = const Value.absent(),
    double? quantidade,
    double? valorUnitario,
    double? valorTotal,
    double? valorDesconto,
    int? icmsOrigem,
    String? icmsCst,
    double? icmsBaseCalculo,
    double? icmsAliquota,
    double? icmsValor,
    String? pisCst,
    double? pisBaseCalculo,
    double? pisAliquota,
    double? pisValor,
    String? cofinsCst,
    double? cofinsBaseCalculo,
    double? cofinsAliquota,
    double? cofinsValor,
    Value<String?> informacoesAdicionais = const Value.absent(),
  }) => ItensNfceData(
    id: id ?? this.id,
    nfceId: nfceId ?? this.nfceId,
    produtoId: produtoId ?? this.produtoId,
    numeroItem: numeroItem ?? this.numeroItem,
    descricao: descricao ?? this.descricao,
    ncm: ncm ?? this.ncm,
    cfop: cfop ?? this.cfop,
    unidade: unidade ?? this.unidade,
    gtin: gtin.present ? gtin.value : this.gtin,
    quantidade: quantidade ?? this.quantidade,
    valorUnitario: valorUnitario ?? this.valorUnitario,
    valorTotal: valorTotal ?? this.valorTotal,
    valorDesconto: valorDesconto ?? this.valorDesconto,
    icmsOrigem: icmsOrigem ?? this.icmsOrigem,
    icmsCst: icmsCst ?? this.icmsCst,
    icmsBaseCalculo: icmsBaseCalculo ?? this.icmsBaseCalculo,
    icmsAliquota: icmsAliquota ?? this.icmsAliquota,
    icmsValor: icmsValor ?? this.icmsValor,
    pisCst: pisCst ?? this.pisCst,
    pisBaseCalculo: pisBaseCalculo ?? this.pisBaseCalculo,
    pisAliquota: pisAliquota ?? this.pisAliquota,
    pisValor: pisValor ?? this.pisValor,
    cofinsCst: cofinsCst ?? this.cofinsCst,
    cofinsBaseCalculo: cofinsBaseCalculo ?? this.cofinsBaseCalculo,
    cofinsAliquota: cofinsAliquota ?? this.cofinsAliquota,
    cofinsValor: cofinsValor ?? this.cofinsValor,
    informacoesAdicionais:
        informacoesAdicionais.present
            ? informacoesAdicionais.value
            : this.informacoesAdicionais,
  );
  ItensNfceData copyWithCompanion(ItensNfceCompanion data) {
    return ItensNfceData(
      id: data.id.present ? data.id.value : this.id,
      nfceId: data.nfceId.present ? data.nfceId.value : this.nfceId,
      produtoId: data.produtoId.present ? data.produtoId.value : this.produtoId,
      numeroItem:
          data.numeroItem.present ? data.numeroItem.value : this.numeroItem,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      ncm: data.ncm.present ? data.ncm.value : this.ncm,
      cfop: data.cfop.present ? data.cfop.value : this.cfop,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      gtin: data.gtin.present ? data.gtin.value : this.gtin,
      quantidade:
          data.quantidade.present ? data.quantidade.value : this.quantidade,
      valorUnitario:
          data.valorUnitario.present
              ? data.valorUnitario.value
              : this.valorUnitario,
      valorTotal:
          data.valorTotal.present ? data.valorTotal.value : this.valorTotal,
      valorDesconto:
          data.valorDesconto.present
              ? data.valorDesconto.value
              : this.valorDesconto,
      icmsOrigem:
          data.icmsOrigem.present ? data.icmsOrigem.value : this.icmsOrigem,
      icmsCst: data.icmsCst.present ? data.icmsCst.value : this.icmsCst,
      icmsBaseCalculo:
          data.icmsBaseCalculo.present
              ? data.icmsBaseCalculo.value
              : this.icmsBaseCalculo,
      icmsAliquota:
          data.icmsAliquota.present
              ? data.icmsAliquota.value
              : this.icmsAliquota,
      icmsValor: data.icmsValor.present ? data.icmsValor.value : this.icmsValor,
      pisCst: data.pisCst.present ? data.pisCst.value : this.pisCst,
      pisBaseCalculo:
          data.pisBaseCalculo.present
              ? data.pisBaseCalculo.value
              : this.pisBaseCalculo,
      pisAliquota:
          data.pisAliquota.present ? data.pisAliquota.value : this.pisAliquota,
      pisValor: data.pisValor.present ? data.pisValor.value : this.pisValor,
      cofinsCst: data.cofinsCst.present ? data.cofinsCst.value : this.cofinsCst,
      cofinsBaseCalculo:
          data.cofinsBaseCalculo.present
              ? data.cofinsBaseCalculo.value
              : this.cofinsBaseCalculo,
      cofinsAliquota:
          data.cofinsAliquota.present
              ? data.cofinsAliquota.value
              : this.cofinsAliquota,
      cofinsValor:
          data.cofinsValor.present ? data.cofinsValor.value : this.cofinsValor,
      informacoesAdicionais:
          data.informacoesAdicionais.present
              ? data.informacoesAdicionais.value
              : this.informacoesAdicionais,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItensNfceData(')
          ..write('id: $id, ')
          ..write('nfceId: $nfceId, ')
          ..write('produtoId: $produtoId, ')
          ..write('numeroItem: $numeroItem, ')
          ..write('descricao: $descricao, ')
          ..write('ncm: $ncm, ')
          ..write('cfop: $cfop, ')
          ..write('unidade: $unidade, ')
          ..write('gtin: $gtin, ')
          ..write('quantidade: $quantidade, ')
          ..write('valorUnitario: $valorUnitario, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('valorDesconto: $valorDesconto, ')
          ..write('icmsOrigem: $icmsOrigem, ')
          ..write('icmsCst: $icmsCst, ')
          ..write('icmsBaseCalculo: $icmsBaseCalculo, ')
          ..write('icmsAliquota: $icmsAliquota, ')
          ..write('icmsValor: $icmsValor, ')
          ..write('pisCst: $pisCst, ')
          ..write('pisBaseCalculo: $pisBaseCalculo, ')
          ..write('pisAliquota: $pisAliquota, ')
          ..write('pisValor: $pisValor, ')
          ..write('cofinsCst: $cofinsCst, ')
          ..write('cofinsBaseCalculo: $cofinsBaseCalculo, ')
          ..write('cofinsAliquota: $cofinsAliquota, ')
          ..write('cofinsValor: $cofinsValor, ')
          ..write('informacoesAdicionais: $informacoesAdicionais')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    nfceId,
    produtoId,
    numeroItem,
    descricao,
    ncm,
    cfop,
    unidade,
    gtin,
    quantidade,
    valorUnitario,
    valorTotal,
    valorDesconto,
    icmsOrigem,
    icmsCst,
    icmsBaseCalculo,
    icmsAliquota,
    icmsValor,
    pisCst,
    pisBaseCalculo,
    pisAliquota,
    pisValor,
    cofinsCst,
    cofinsBaseCalculo,
    cofinsAliquota,
    cofinsValor,
    informacoesAdicionais,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItensNfceData &&
          other.id == this.id &&
          other.nfceId == this.nfceId &&
          other.produtoId == this.produtoId &&
          other.numeroItem == this.numeroItem &&
          other.descricao == this.descricao &&
          other.ncm == this.ncm &&
          other.cfop == this.cfop &&
          other.unidade == this.unidade &&
          other.gtin == this.gtin &&
          other.quantidade == this.quantidade &&
          other.valorUnitario == this.valorUnitario &&
          other.valorTotal == this.valorTotal &&
          other.valorDesconto == this.valorDesconto &&
          other.icmsOrigem == this.icmsOrigem &&
          other.icmsCst == this.icmsCst &&
          other.icmsBaseCalculo == this.icmsBaseCalculo &&
          other.icmsAliquota == this.icmsAliquota &&
          other.icmsValor == this.icmsValor &&
          other.pisCst == this.pisCst &&
          other.pisBaseCalculo == this.pisBaseCalculo &&
          other.pisAliquota == this.pisAliquota &&
          other.pisValor == this.pisValor &&
          other.cofinsCst == this.cofinsCst &&
          other.cofinsBaseCalculo == this.cofinsBaseCalculo &&
          other.cofinsAliquota == this.cofinsAliquota &&
          other.cofinsValor == this.cofinsValor &&
          other.informacoesAdicionais == this.informacoesAdicionais);
}

class ItensNfceCompanion extends UpdateCompanion<ItensNfceData> {
  final Value<int> id;
  final Value<int> nfceId;
  final Value<int> produtoId;
  final Value<int> numeroItem;
  final Value<String> descricao;
  final Value<String> ncm;
  final Value<String> cfop;
  final Value<String> unidade;
  final Value<String?> gtin;
  final Value<double> quantidade;
  final Value<double> valorUnitario;
  final Value<double> valorTotal;
  final Value<double> valorDesconto;
  final Value<int> icmsOrigem;
  final Value<String> icmsCst;
  final Value<double> icmsBaseCalculo;
  final Value<double> icmsAliquota;
  final Value<double> icmsValor;
  final Value<String> pisCst;
  final Value<double> pisBaseCalculo;
  final Value<double> pisAliquota;
  final Value<double> pisValor;
  final Value<String> cofinsCst;
  final Value<double> cofinsBaseCalculo;
  final Value<double> cofinsAliquota;
  final Value<double> cofinsValor;
  final Value<String?> informacoesAdicionais;
  const ItensNfceCompanion({
    this.id = const Value.absent(),
    this.nfceId = const Value.absent(),
    this.produtoId = const Value.absent(),
    this.numeroItem = const Value.absent(),
    this.descricao = const Value.absent(),
    this.ncm = const Value.absent(),
    this.cfop = const Value.absent(),
    this.unidade = const Value.absent(),
    this.gtin = const Value.absent(),
    this.quantidade = const Value.absent(),
    this.valorUnitario = const Value.absent(),
    this.valorTotal = const Value.absent(),
    this.valorDesconto = const Value.absent(),
    this.icmsOrigem = const Value.absent(),
    this.icmsCst = const Value.absent(),
    this.icmsBaseCalculo = const Value.absent(),
    this.icmsAliquota = const Value.absent(),
    this.icmsValor = const Value.absent(),
    this.pisCst = const Value.absent(),
    this.pisBaseCalculo = const Value.absent(),
    this.pisAliquota = const Value.absent(),
    this.pisValor = const Value.absent(),
    this.cofinsCst = const Value.absent(),
    this.cofinsBaseCalculo = const Value.absent(),
    this.cofinsAliquota = const Value.absent(),
    this.cofinsValor = const Value.absent(),
    this.informacoesAdicionais = const Value.absent(),
  });
  ItensNfceCompanion.insert({
    this.id = const Value.absent(),
    required int nfceId,
    required int produtoId,
    required int numeroItem,
    required String descricao,
    required String ncm,
    required String cfop,
    required String unidade,
    this.gtin = const Value.absent(),
    required double quantidade,
    required double valorUnitario,
    required double valorTotal,
    this.valorDesconto = const Value.absent(),
    this.icmsOrigem = const Value.absent(),
    required String icmsCst,
    this.icmsBaseCalculo = const Value.absent(),
    this.icmsAliquota = const Value.absent(),
    this.icmsValor = const Value.absent(),
    required String pisCst,
    this.pisBaseCalculo = const Value.absent(),
    this.pisAliquota = const Value.absent(),
    this.pisValor = const Value.absent(),
    required String cofinsCst,
    this.cofinsBaseCalculo = const Value.absent(),
    this.cofinsAliquota = const Value.absent(),
    this.cofinsValor = const Value.absent(),
    this.informacoesAdicionais = const Value.absent(),
  }) : nfceId = Value(nfceId),
       produtoId = Value(produtoId),
       numeroItem = Value(numeroItem),
       descricao = Value(descricao),
       ncm = Value(ncm),
       cfop = Value(cfop),
       unidade = Value(unidade),
       quantidade = Value(quantidade),
       valorUnitario = Value(valorUnitario),
       valorTotal = Value(valorTotal),
       icmsCst = Value(icmsCst),
       pisCst = Value(pisCst),
       cofinsCst = Value(cofinsCst);
  static Insertable<ItensNfceData> custom({
    Expression<int>? id,
    Expression<int>? nfceId,
    Expression<int>? produtoId,
    Expression<int>? numeroItem,
    Expression<String>? descricao,
    Expression<String>? ncm,
    Expression<String>? cfop,
    Expression<String>? unidade,
    Expression<String>? gtin,
    Expression<double>? quantidade,
    Expression<double>? valorUnitario,
    Expression<double>? valorTotal,
    Expression<double>? valorDesconto,
    Expression<int>? icmsOrigem,
    Expression<String>? icmsCst,
    Expression<double>? icmsBaseCalculo,
    Expression<double>? icmsAliquota,
    Expression<double>? icmsValor,
    Expression<String>? pisCst,
    Expression<double>? pisBaseCalculo,
    Expression<double>? pisAliquota,
    Expression<double>? pisValor,
    Expression<String>? cofinsCst,
    Expression<double>? cofinsBaseCalculo,
    Expression<double>? cofinsAliquota,
    Expression<double>? cofinsValor,
    Expression<String>? informacoesAdicionais,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nfceId != null) 'nfce_id': nfceId,
      if (produtoId != null) 'produto_id': produtoId,
      if (numeroItem != null) 'numero_item': numeroItem,
      if (descricao != null) 'descricao': descricao,
      if (ncm != null) 'ncm': ncm,
      if (cfop != null) 'cfop': cfop,
      if (unidade != null) 'unidade': unidade,
      if (gtin != null) 'gtin': gtin,
      if (quantidade != null) 'quantidade': quantidade,
      if (valorUnitario != null) 'valor_unitario': valorUnitario,
      if (valorTotal != null) 'valor_total': valorTotal,
      if (valorDesconto != null) 'valor_desconto': valorDesconto,
      if (icmsOrigem != null) 'icms_origem': icmsOrigem,
      if (icmsCst != null) 'icms_cst': icmsCst,
      if (icmsBaseCalculo != null) 'icms_base_calculo': icmsBaseCalculo,
      if (icmsAliquota != null) 'icms_aliquota': icmsAliquota,
      if (icmsValor != null) 'icms_valor': icmsValor,
      if (pisCst != null) 'pis_cst': pisCst,
      if (pisBaseCalculo != null) 'pis_base_calculo': pisBaseCalculo,
      if (pisAliquota != null) 'pis_aliquota': pisAliquota,
      if (pisValor != null) 'pis_valor': pisValor,
      if (cofinsCst != null) 'cofins_cst': cofinsCst,
      if (cofinsBaseCalculo != null) 'cofins_base_calculo': cofinsBaseCalculo,
      if (cofinsAliquota != null) 'cofins_aliquota': cofinsAliquota,
      if (cofinsValor != null) 'cofins_valor': cofinsValor,
      if (informacoesAdicionais != null)
        'informacoes_adicionais': informacoesAdicionais,
    });
  }

  ItensNfceCompanion copyWith({
    Value<int>? id,
    Value<int>? nfceId,
    Value<int>? produtoId,
    Value<int>? numeroItem,
    Value<String>? descricao,
    Value<String>? ncm,
    Value<String>? cfop,
    Value<String>? unidade,
    Value<String?>? gtin,
    Value<double>? quantidade,
    Value<double>? valorUnitario,
    Value<double>? valorTotal,
    Value<double>? valorDesconto,
    Value<int>? icmsOrigem,
    Value<String>? icmsCst,
    Value<double>? icmsBaseCalculo,
    Value<double>? icmsAliquota,
    Value<double>? icmsValor,
    Value<String>? pisCst,
    Value<double>? pisBaseCalculo,
    Value<double>? pisAliquota,
    Value<double>? pisValor,
    Value<String>? cofinsCst,
    Value<double>? cofinsBaseCalculo,
    Value<double>? cofinsAliquota,
    Value<double>? cofinsValor,
    Value<String?>? informacoesAdicionais,
  }) {
    return ItensNfceCompanion(
      id: id ?? this.id,
      nfceId: nfceId ?? this.nfceId,
      produtoId: produtoId ?? this.produtoId,
      numeroItem: numeroItem ?? this.numeroItem,
      descricao: descricao ?? this.descricao,
      ncm: ncm ?? this.ncm,
      cfop: cfop ?? this.cfop,
      unidade: unidade ?? this.unidade,
      gtin: gtin ?? this.gtin,
      quantidade: quantidade ?? this.quantidade,
      valorUnitario: valorUnitario ?? this.valorUnitario,
      valorTotal: valorTotal ?? this.valorTotal,
      valorDesconto: valorDesconto ?? this.valorDesconto,
      icmsOrigem: icmsOrigem ?? this.icmsOrigem,
      icmsCst: icmsCst ?? this.icmsCst,
      icmsBaseCalculo: icmsBaseCalculo ?? this.icmsBaseCalculo,
      icmsAliquota: icmsAliquota ?? this.icmsAliquota,
      icmsValor: icmsValor ?? this.icmsValor,
      pisCst: pisCst ?? this.pisCst,
      pisBaseCalculo: pisBaseCalculo ?? this.pisBaseCalculo,
      pisAliquota: pisAliquota ?? this.pisAliquota,
      pisValor: pisValor ?? this.pisValor,
      cofinsCst: cofinsCst ?? this.cofinsCst,
      cofinsBaseCalculo: cofinsBaseCalculo ?? this.cofinsBaseCalculo,
      cofinsAliquota: cofinsAliquota ?? this.cofinsAliquota,
      cofinsValor: cofinsValor ?? this.cofinsValor,
      informacoesAdicionais:
          informacoesAdicionais ?? this.informacoesAdicionais,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nfceId.present) {
      map['nfce_id'] = Variable<int>(nfceId.value);
    }
    if (produtoId.present) {
      map['produto_id'] = Variable<int>(produtoId.value);
    }
    if (numeroItem.present) {
      map['numero_item'] = Variable<int>(numeroItem.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (ncm.present) {
      map['ncm'] = Variable<String>(ncm.value);
    }
    if (cfop.present) {
      map['cfop'] = Variable<String>(cfop.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (gtin.present) {
      map['gtin'] = Variable<String>(gtin.value);
    }
    if (quantidade.present) {
      map['quantidade'] = Variable<double>(quantidade.value);
    }
    if (valorUnitario.present) {
      map['valor_unitario'] = Variable<double>(valorUnitario.value);
    }
    if (valorTotal.present) {
      map['valor_total'] = Variable<double>(valorTotal.value);
    }
    if (valorDesconto.present) {
      map['valor_desconto'] = Variable<double>(valorDesconto.value);
    }
    if (icmsOrigem.present) {
      map['icms_origem'] = Variable<int>(icmsOrigem.value);
    }
    if (icmsCst.present) {
      map['icms_cst'] = Variable<String>(icmsCst.value);
    }
    if (icmsBaseCalculo.present) {
      map['icms_base_calculo'] = Variable<double>(icmsBaseCalculo.value);
    }
    if (icmsAliquota.present) {
      map['icms_aliquota'] = Variable<double>(icmsAliquota.value);
    }
    if (icmsValor.present) {
      map['icms_valor'] = Variable<double>(icmsValor.value);
    }
    if (pisCst.present) {
      map['pis_cst'] = Variable<String>(pisCst.value);
    }
    if (pisBaseCalculo.present) {
      map['pis_base_calculo'] = Variable<double>(pisBaseCalculo.value);
    }
    if (pisAliquota.present) {
      map['pis_aliquota'] = Variable<double>(pisAliquota.value);
    }
    if (pisValor.present) {
      map['pis_valor'] = Variable<double>(pisValor.value);
    }
    if (cofinsCst.present) {
      map['cofins_cst'] = Variable<String>(cofinsCst.value);
    }
    if (cofinsBaseCalculo.present) {
      map['cofins_base_calculo'] = Variable<double>(cofinsBaseCalculo.value);
    }
    if (cofinsAliquota.present) {
      map['cofins_aliquota'] = Variable<double>(cofinsAliquota.value);
    }
    if (cofinsValor.present) {
      map['cofins_valor'] = Variable<double>(cofinsValor.value);
    }
    if (informacoesAdicionais.present) {
      map['informacoes_adicionais'] = Variable<String>(
        informacoesAdicionais.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItensNfceCompanion(')
          ..write('id: $id, ')
          ..write('nfceId: $nfceId, ')
          ..write('produtoId: $produtoId, ')
          ..write('numeroItem: $numeroItem, ')
          ..write('descricao: $descricao, ')
          ..write('ncm: $ncm, ')
          ..write('cfop: $cfop, ')
          ..write('unidade: $unidade, ')
          ..write('gtin: $gtin, ')
          ..write('quantidade: $quantidade, ')
          ..write('valorUnitario: $valorUnitario, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('valorDesconto: $valorDesconto, ')
          ..write('icmsOrigem: $icmsOrigem, ')
          ..write('icmsCst: $icmsCst, ')
          ..write('icmsBaseCalculo: $icmsBaseCalculo, ')
          ..write('icmsAliquota: $icmsAliquota, ')
          ..write('icmsValor: $icmsValor, ')
          ..write('pisCst: $pisCst, ')
          ..write('pisBaseCalculo: $pisBaseCalculo, ')
          ..write('pisAliquota: $pisAliquota, ')
          ..write('pisValor: $pisValor, ')
          ..write('cofinsCst: $cofinsCst, ')
          ..write('cofinsBaseCalculo: $cofinsBaseCalculo, ')
          ..write('cofinsAliquota: $cofinsAliquota, ')
          ..write('cofinsValor: $cofinsValor, ')
          ..write('informacoesAdicionais: $informacoesAdicionais')
          ..write(')'))
        .toString();
  }
}

class $PagamentosTable extends Pagamentos
    with TableInfo<$PagamentosTable, Pagamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PagamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nfceIdMeta = const VerificationMeta('nfceId');
  @override
  late final GeneratedColumn<int> nfceId = GeneratedColumn<int>(
    'nfce_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES nfces (id)',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cnpjOperadoraMeta = const VerificationMeta(
    'cnpjOperadora',
  );
  @override
  late final GeneratedColumn<String> cnpjOperadora = GeneratedColumn<String>(
    'cnpj_operadora',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bandeiraMeta = const VerificationMeta(
    'bandeira',
  );
  @override
  late final GeneratedColumn<String> bandeira = GeneratedColumn<String>(
    'bandeira',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autorizacaoMeta = const VerificationMeta(
    'autorizacao',
  );
  @override
  late final GeneratedColumn<String> autorizacao = GeneratedColumn<String>(
    'autorizacao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nfceId,
    tipo,
    valor,
    cnpjOperadora,
    bandeira,
    autorizacao,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pagamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Pagamento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nfce_id')) {
      context.handle(
        _nfceIdMeta,
        nfceId.isAcceptableOrUnknown(data['nfce_id']!, _nfceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_nfceIdMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('cnpj_operadora')) {
      context.handle(
        _cnpjOperadoraMeta,
        cnpjOperadora.isAcceptableOrUnknown(
          data['cnpj_operadora']!,
          _cnpjOperadoraMeta,
        ),
      );
    }
    if (data.containsKey('bandeira')) {
      context.handle(
        _bandeiraMeta,
        bandeira.isAcceptableOrUnknown(data['bandeira']!, _bandeiraMeta),
      );
    }
    if (data.containsKey('autorizacao')) {
      context.handle(
        _autorizacaoMeta,
        autorizacao.isAcceptableOrUnknown(
          data['autorizacao']!,
          _autorizacaoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pagamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pagamento(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      nfceId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}nfce_id'],
          )!,
      tipo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}tipo'],
          )!,
      valor:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}valor'],
          )!,
      cnpjOperadora: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cnpj_operadora'],
      ),
      bandeira: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bandeira'],
      ),
      autorizacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}autorizacao'],
      ),
    );
  }

  @override
  $PagamentosTable createAlias(String alias) {
    return $PagamentosTable(attachedDatabase, alias);
  }
}

class Pagamento extends DataClass implements Insertable<Pagamento> {
  final int id;
  final int nfceId;
  final String tipo;
  final double valor;
  final String? cnpjOperadora;
  final String? bandeira;
  final String? autorizacao;
  const Pagamento({
    required this.id,
    required this.nfceId,
    required this.tipo,
    required this.valor,
    this.cnpjOperadora,
    this.bandeira,
    this.autorizacao,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nfce_id'] = Variable<int>(nfceId);
    map['tipo'] = Variable<String>(tipo);
    map['valor'] = Variable<double>(valor);
    if (!nullToAbsent || cnpjOperadora != null) {
      map['cnpj_operadora'] = Variable<String>(cnpjOperadora);
    }
    if (!nullToAbsent || bandeira != null) {
      map['bandeira'] = Variable<String>(bandeira);
    }
    if (!nullToAbsent || autorizacao != null) {
      map['autorizacao'] = Variable<String>(autorizacao);
    }
    return map;
  }

  PagamentosCompanion toCompanion(bool nullToAbsent) {
    return PagamentosCompanion(
      id: Value(id),
      nfceId: Value(nfceId),
      tipo: Value(tipo),
      valor: Value(valor),
      cnpjOperadora:
          cnpjOperadora == null && nullToAbsent
              ? const Value.absent()
              : Value(cnpjOperadora),
      bandeira:
          bandeira == null && nullToAbsent
              ? const Value.absent()
              : Value(bandeira),
      autorizacao:
          autorizacao == null && nullToAbsent
              ? const Value.absent()
              : Value(autorizacao),
    );
  }

  factory Pagamento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pagamento(
      id: serializer.fromJson<int>(json['id']),
      nfceId: serializer.fromJson<int>(json['nfceId']),
      tipo: serializer.fromJson<String>(json['tipo']),
      valor: serializer.fromJson<double>(json['valor']),
      cnpjOperadora: serializer.fromJson<String?>(json['cnpjOperadora']),
      bandeira: serializer.fromJson<String?>(json['bandeira']),
      autorizacao: serializer.fromJson<String?>(json['autorizacao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nfceId': serializer.toJson<int>(nfceId),
      'tipo': serializer.toJson<String>(tipo),
      'valor': serializer.toJson<double>(valor),
      'cnpjOperadora': serializer.toJson<String?>(cnpjOperadora),
      'bandeira': serializer.toJson<String?>(bandeira),
      'autorizacao': serializer.toJson<String?>(autorizacao),
    };
  }

  Pagamento copyWith({
    int? id,
    int? nfceId,
    String? tipo,
    double? valor,
    Value<String?> cnpjOperadora = const Value.absent(),
    Value<String?> bandeira = const Value.absent(),
    Value<String?> autorizacao = const Value.absent(),
  }) => Pagamento(
    id: id ?? this.id,
    nfceId: nfceId ?? this.nfceId,
    tipo: tipo ?? this.tipo,
    valor: valor ?? this.valor,
    cnpjOperadora:
        cnpjOperadora.present ? cnpjOperadora.value : this.cnpjOperadora,
    bandeira: bandeira.present ? bandeira.value : this.bandeira,
    autorizacao: autorizacao.present ? autorizacao.value : this.autorizacao,
  );
  Pagamento copyWithCompanion(PagamentosCompanion data) {
    return Pagamento(
      id: data.id.present ? data.id.value : this.id,
      nfceId: data.nfceId.present ? data.nfceId.value : this.nfceId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      valor: data.valor.present ? data.valor.value : this.valor,
      cnpjOperadora:
          data.cnpjOperadora.present
              ? data.cnpjOperadora.value
              : this.cnpjOperadora,
      bandeira: data.bandeira.present ? data.bandeira.value : this.bandeira,
      autorizacao:
          data.autorizacao.present ? data.autorizacao.value : this.autorizacao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pagamento(')
          ..write('id: $id, ')
          ..write('nfceId: $nfceId, ')
          ..write('tipo: $tipo, ')
          ..write('valor: $valor, ')
          ..write('cnpjOperadora: $cnpjOperadora, ')
          ..write('bandeira: $bandeira, ')
          ..write('autorizacao: $autorizacao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nfceId,
    tipo,
    valor,
    cnpjOperadora,
    bandeira,
    autorizacao,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pagamento &&
          other.id == this.id &&
          other.nfceId == this.nfceId &&
          other.tipo == this.tipo &&
          other.valor == this.valor &&
          other.cnpjOperadora == this.cnpjOperadora &&
          other.bandeira == this.bandeira &&
          other.autorizacao == this.autorizacao);
}

class PagamentosCompanion extends UpdateCompanion<Pagamento> {
  final Value<int> id;
  final Value<int> nfceId;
  final Value<String> tipo;
  final Value<double> valor;
  final Value<String?> cnpjOperadora;
  final Value<String?> bandeira;
  final Value<String?> autorizacao;
  const PagamentosCompanion({
    this.id = const Value.absent(),
    this.nfceId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.valor = const Value.absent(),
    this.cnpjOperadora = const Value.absent(),
    this.bandeira = const Value.absent(),
    this.autorizacao = const Value.absent(),
  });
  PagamentosCompanion.insert({
    this.id = const Value.absent(),
    required int nfceId,
    required String tipo,
    required double valor,
    this.cnpjOperadora = const Value.absent(),
    this.bandeira = const Value.absent(),
    this.autorizacao = const Value.absent(),
  }) : nfceId = Value(nfceId),
       tipo = Value(tipo),
       valor = Value(valor);
  static Insertable<Pagamento> custom({
    Expression<int>? id,
    Expression<int>? nfceId,
    Expression<String>? tipo,
    Expression<double>? valor,
    Expression<String>? cnpjOperadora,
    Expression<String>? bandeira,
    Expression<String>? autorizacao,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nfceId != null) 'nfce_id': nfceId,
      if (tipo != null) 'tipo': tipo,
      if (valor != null) 'valor': valor,
      if (cnpjOperadora != null) 'cnpj_operadora': cnpjOperadora,
      if (bandeira != null) 'bandeira': bandeira,
      if (autorizacao != null) 'autorizacao': autorizacao,
    });
  }

  PagamentosCompanion copyWith({
    Value<int>? id,
    Value<int>? nfceId,
    Value<String>? tipo,
    Value<double>? valor,
    Value<String?>? cnpjOperadora,
    Value<String?>? bandeira,
    Value<String?>? autorizacao,
  }) {
    return PagamentosCompanion(
      id: id ?? this.id,
      nfceId: nfceId ?? this.nfceId,
      tipo: tipo ?? this.tipo,
      valor: valor ?? this.valor,
      cnpjOperadora: cnpjOperadora ?? this.cnpjOperadora,
      bandeira: bandeira ?? this.bandeira,
      autorizacao: autorizacao ?? this.autorizacao,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nfceId.present) {
      map['nfce_id'] = Variable<int>(nfceId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (cnpjOperadora.present) {
      map['cnpj_operadora'] = Variable<String>(cnpjOperadora.value);
    }
    if (bandeira.present) {
      map['bandeira'] = Variable<String>(bandeira.value);
    }
    if (autorizacao.present) {
      map['autorizacao'] = Variable<String>(autorizacao.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PagamentosCompanion(')
          ..write('id: $id, ')
          ..write('nfceId: $nfceId, ')
          ..write('tipo: $tipo, ')
          ..write('valor: $valor, ')
          ..write('cnpjOperadora: $cnpjOperadora, ')
          ..write('bandeira: $bandeira, ')
          ..write('autorizacao: $autorizacao')
          ..write(')'))
        .toString();
  }
}

class $EventosTable extends Eventos with TableInfo<$EventosTable, Evento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nfceIdMeta = const VerificationMeta('nfceId');
  @override
  late final GeneratedColumn<int> nfceId = GeneratedColumn<int>(
    'nfce_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES nfces (id)',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chaveAcessoMeta = const VerificationMeta(
    'chaveAcesso',
  );
  @override
  late final GeneratedColumn<String> chaveAcesso = GeneratedColumn<String>(
    'chave_acesso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _protocoloMeta = const VerificationMeta(
    'protocolo',
  );
  @override
  late final GeneratedColumn<String> protocolo = GeneratedColumn<String>(
    'protocolo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sequenciaMeta = const VerificationMeta(
    'sequencia',
  );
  @override
  late final GeneratedColumn<int> sequencia = GeneratedColumn<int>(
    'sequencia',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _justificativaMeta = const VerificationMeta(
    'justificativa',
  );
  @override
  late final GeneratedColumn<String> justificativa = GeneratedColumn<String>(
    'justificativa',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _xmlEnvioMeta = const VerificationMeta(
    'xmlEnvio',
  );
  @override
  late final GeneratedColumn<String> xmlEnvio = GeneratedColumn<String>(
    'xml_envio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _xmlRetornoMeta = const VerificationMeta(
    'xmlRetorno',
  );
  @override
  late final GeneratedColumn<String> xmlRetorno = GeneratedColumn<String>(
    'xml_retorno',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codigoStatusMeta = const VerificationMeta(
    'codigoStatus',
  );
  @override
  late final GeneratedColumn<int> codigoStatus = GeneratedColumn<int>(
    'codigo_status',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _motivoStatusMeta = const VerificationMeta(
    'motivoStatus',
  );
  @override
  late final GeneratedColumn<String> motivoStatus = GeneratedColumn<String>(
    'motivo_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataEventoMeta = const VerificationMeta(
    'dataEvento',
  );
  @override
  late final GeneratedColumn<DateTime> dataEvento = GeneratedColumn<DateTime>(
    'data_evento',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _numeroInicialMeta = const VerificationMeta(
    'numeroInicial',
  );
  @override
  late final GeneratedColumn<int> numeroInicial = GeneratedColumn<int>(
    'numero_inicial',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numeroFinalMeta = const VerificationMeta(
    'numeroFinal',
  );
  @override
  late final GeneratedColumn<int> numeroFinal = GeneratedColumn<int>(
    'numero_final',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serieMeta = const VerificationMeta('serie');
  @override
  late final GeneratedColumn<int> serie = GeneratedColumn<int>(
    'serie',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nfceId,
    tipo,
    chaveAcesso,
    protocolo,
    sequencia,
    justificativa,
    xmlEnvio,
    xmlRetorno,
    codigoStatus,
    motivoStatus,
    dataEvento,
    numeroInicial,
    numeroFinal,
    serie,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'eventos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Evento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nfce_id')) {
      context.handle(
        _nfceIdMeta,
        nfceId.isAcceptableOrUnknown(data['nfce_id']!, _nfceIdMeta),
      );
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('chave_acesso')) {
      context.handle(
        _chaveAcessoMeta,
        chaveAcesso.isAcceptableOrUnknown(
          data['chave_acesso']!,
          _chaveAcessoMeta,
        ),
      );
    }
    if (data.containsKey('protocolo')) {
      context.handle(
        _protocoloMeta,
        protocolo.isAcceptableOrUnknown(data['protocolo']!, _protocoloMeta),
      );
    }
    if (data.containsKey('sequencia')) {
      context.handle(
        _sequenciaMeta,
        sequencia.isAcceptableOrUnknown(data['sequencia']!, _sequenciaMeta),
      );
    }
    if (data.containsKey('justificativa')) {
      context.handle(
        _justificativaMeta,
        justificativa.isAcceptableOrUnknown(
          data['justificativa']!,
          _justificativaMeta,
        ),
      );
    }
    if (data.containsKey('xml_envio')) {
      context.handle(
        _xmlEnvioMeta,
        xmlEnvio.isAcceptableOrUnknown(data['xml_envio']!, _xmlEnvioMeta),
      );
    }
    if (data.containsKey('xml_retorno')) {
      context.handle(
        _xmlRetornoMeta,
        xmlRetorno.isAcceptableOrUnknown(data['xml_retorno']!, _xmlRetornoMeta),
      );
    }
    if (data.containsKey('codigo_status')) {
      context.handle(
        _codigoStatusMeta,
        codigoStatus.isAcceptableOrUnknown(
          data['codigo_status']!,
          _codigoStatusMeta,
        ),
      );
    }
    if (data.containsKey('motivo_status')) {
      context.handle(
        _motivoStatusMeta,
        motivoStatus.isAcceptableOrUnknown(
          data['motivo_status']!,
          _motivoStatusMeta,
        ),
      );
    }
    if (data.containsKey('data_evento')) {
      context.handle(
        _dataEventoMeta,
        dataEvento.isAcceptableOrUnknown(data['data_evento']!, _dataEventoMeta),
      );
    }
    if (data.containsKey('numero_inicial')) {
      context.handle(
        _numeroInicialMeta,
        numeroInicial.isAcceptableOrUnknown(
          data['numero_inicial']!,
          _numeroInicialMeta,
        ),
      );
    }
    if (data.containsKey('numero_final')) {
      context.handle(
        _numeroFinalMeta,
        numeroFinal.isAcceptableOrUnknown(
          data['numero_final']!,
          _numeroFinalMeta,
        ),
      );
    }
    if (data.containsKey('serie')) {
      context.handle(
        _serieMeta,
        serie.isAcceptableOrUnknown(data['serie']!, _serieMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Evento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Evento(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      nfceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nfce_id'],
      ),
      tipo:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}tipo'],
          )!,
      chaveAcesso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chave_acesso'],
      ),
      protocolo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protocolo'],
      ),
      sequencia:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sequencia'],
          )!,
      justificativa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}justificativa'],
      ),
      xmlEnvio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}xml_envio'],
      ),
      xmlRetorno: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}xml_retorno'],
      ),
      codigoStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}codigo_status'],
      ),
      motivoStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo_status'],
      ),
      dataEvento:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}data_evento'],
          )!,
      numeroInicial: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero_inicial'],
      ),
      numeroFinal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero_final'],
      ),
      serie: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}serie'],
      ),
    );
  }

  @override
  $EventosTable createAlias(String alias) {
    return $EventosTable(attachedDatabase, alias);
  }
}

class Evento extends DataClass implements Insertable<Evento> {
  final int id;
  final int? nfceId;
  final String tipo;
  final String? chaveAcesso;
  final String? protocolo;
  final int sequencia;
  final String? justificativa;
  final String? xmlEnvio;
  final String? xmlRetorno;
  final int? codigoStatus;
  final String? motivoStatus;
  final DateTime dataEvento;
  final int? numeroInicial;
  final int? numeroFinal;
  final int? serie;
  const Evento({
    required this.id,
    this.nfceId,
    required this.tipo,
    this.chaveAcesso,
    this.protocolo,
    required this.sequencia,
    this.justificativa,
    this.xmlEnvio,
    this.xmlRetorno,
    this.codigoStatus,
    this.motivoStatus,
    required this.dataEvento,
    this.numeroInicial,
    this.numeroFinal,
    this.serie,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nfceId != null) {
      map['nfce_id'] = Variable<int>(nfceId);
    }
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || chaveAcesso != null) {
      map['chave_acesso'] = Variable<String>(chaveAcesso);
    }
    if (!nullToAbsent || protocolo != null) {
      map['protocolo'] = Variable<String>(protocolo);
    }
    map['sequencia'] = Variable<int>(sequencia);
    if (!nullToAbsent || justificativa != null) {
      map['justificativa'] = Variable<String>(justificativa);
    }
    if (!nullToAbsent || xmlEnvio != null) {
      map['xml_envio'] = Variable<String>(xmlEnvio);
    }
    if (!nullToAbsent || xmlRetorno != null) {
      map['xml_retorno'] = Variable<String>(xmlRetorno);
    }
    if (!nullToAbsent || codigoStatus != null) {
      map['codigo_status'] = Variable<int>(codigoStatus);
    }
    if (!nullToAbsent || motivoStatus != null) {
      map['motivo_status'] = Variable<String>(motivoStatus);
    }
    map['data_evento'] = Variable<DateTime>(dataEvento);
    if (!nullToAbsent || numeroInicial != null) {
      map['numero_inicial'] = Variable<int>(numeroInicial);
    }
    if (!nullToAbsent || numeroFinal != null) {
      map['numero_final'] = Variable<int>(numeroFinal);
    }
    if (!nullToAbsent || serie != null) {
      map['serie'] = Variable<int>(serie);
    }
    return map;
  }

  EventosCompanion toCompanion(bool nullToAbsent) {
    return EventosCompanion(
      id: Value(id),
      nfceId:
          nfceId == null && nullToAbsent ? const Value.absent() : Value(nfceId),
      tipo: Value(tipo),
      chaveAcesso:
          chaveAcesso == null && nullToAbsent
              ? const Value.absent()
              : Value(chaveAcesso),
      protocolo:
          protocolo == null && nullToAbsent
              ? const Value.absent()
              : Value(protocolo),
      sequencia: Value(sequencia),
      justificativa:
          justificativa == null && nullToAbsent
              ? const Value.absent()
              : Value(justificativa),
      xmlEnvio:
          xmlEnvio == null && nullToAbsent
              ? const Value.absent()
              : Value(xmlEnvio),
      xmlRetorno:
          xmlRetorno == null && nullToAbsent
              ? const Value.absent()
              : Value(xmlRetorno),
      codigoStatus:
          codigoStatus == null && nullToAbsent
              ? const Value.absent()
              : Value(codigoStatus),
      motivoStatus:
          motivoStatus == null && nullToAbsent
              ? const Value.absent()
              : Value(motivoStatus),
      dataEvento: Value(dataEvento),
      numeroInicial:
          numeroInicial == null && nullToAbsent
              ? const Value.absent()
              : Value(numeroInicial),
      numeroFinal:
          numeroFinal == null && nullToAbsent
              ? const Value.absent()
              : Value(numeroFinal),
      serie:
          serie == null && nullToAbsent ? const Value.absent() : Value(serie),
    );
  }

  factory Evento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Evento(
      id: serializer.fromJson<int>(json['id']),
      nfceId: serializer.fromJson<int?>(json['nfceId']),
      tipo: serializer.fromJson<String>(json['tipo']),
      chaveAcesso: serializer.fromJson<String?>(json['chaveAcesso']),
      protocolo: serializer.fromJson<String?>(json['protocolo']),
      sequencia: serializer.fromJson<int>(json['sequencia']),
      justificativa: serializer.fromJson<String?>(json['justificativa']),
      xmlEnvio: serializer.fromJson<String?>(json['xmlEnvio']),
      xmlRetorno: serializer.fromJson<String?>(json['xmlRetorno']),
      codigoStatus: serializer.fromJson<int?>(json['codigoStatus']),
      motivoStatus: serializer.fromJson<String?>(json['motivoStatus']),
      dataEvento: serializer.fromJson<DateTime>(json['dataEvento']),
      numeroInicial: serializer.fromJson<int?>(json['numeroInicial']),
      numeroFinal: serializer.fromJson<int?>(json['numeroFinal']),
      serie: serializer.fromJson<int?>(json['serie']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nfceId': serializer.toJson<int?>(nfceId),
      'tipo': serializer.toJson<String>(tipo),
      'chaveAcesso': serializer.toJson<String?>(chaveAcesso),
      'protocolo': serializer.toJson<String?>(protocolo),
      'sequencia': serializer.toJson<int>(sequencia),
      'justificativa': serializer.toJson<String?>(justificativa),
      'xmlEnvio': serializer.toJson<String?>(xmlEnvio),
      'xmlRetorno': serializer.toJson<String?>(xmlRetorno),
      'codigoStatus': serializer.toJson<int?>(codigoStatus),
      'motivoStatus': serializer.toJson<String?>(motivoStatus),
      'dataEvento': serializer.toJson<DateTime>(dataEvento),
      'numeroInicial': serializer.toJson<int?>(numeroInicial),
      'numeroFinal': serializer.toJson<int?>(numeroFinal),
      'serie': serializer.toJson<int?>(serie),
    };
  }

  Evento copyWith({
    int? id,
    Value<int?> nfceId = const Value.absent(),
    String? tipo,
    Value<String?> chaveAcesso = const Value.absent(),
    Value<String?> protocolo = const Value.absent(),
    int? sequencia,
    Value<String?> justificativa = const Value.absent(),
    Value<String?> xmlEnvio = const Value.absent(),
    Value<String?> xmlRetorno = const Value.absent(),
    Value<int?> codigoStatus = const Value.absent(),
    Value<String?> motivoStatus = const Value.absent(),
    DateTime? dataEvento,
    Value<int?> numeroInicial = const Value.absent(),
    Value<int?> numeroFinal = const Value.absent(),
    Value<int?> serie = const Value.absent(),
  }) => Evento(
    id: id ?? this.id,
    nfceId: nfceId.present ? nfceId.value : this.nfceId,
    tipo: tipo ?? this.tipo,
    chaveAcesso: chaveAcesso.present ? chaveAcesso.value : this.chaveAcesso,
    protocolo: protocolo.present ? protocolo.value : this.protocolo,
    sequencia: sequencia ?? this.sequencia,
    justificativa:
        justificativa.present ? justificativa.value : this.justificativa,
    xmlEnvio: xmlEnvio.present ? xmlEnvio.value : this.xmlEnvio,
    xmlRetorno: xmlRetorno.present ? xmlRetorno.value : this.xmlRetorno,
    codigoStatus: codigoStatus.present ? codigoStatus.value : this.codigoStatus,
    motivoStatus: motivoStatus.present ? motivoStatus.value : this.motivoStatus,
    dataEvento: dataEvento ?? this.dataEvento,
    numeroInicial:
        numeroInicial.present ? numeroInicial.value : this.numeroInicial,
    numeroFinal: numeroFinal.present ? numeroFinal.value : this.numeroFinal,
    serie: serie.present ? serie.value : this.serie,
  );
  Evento copyWithCompanion(EventosCompanion data) {
    return Evento(
      id: data.id.present ? data.id.value : this.id,
      nfceId: data.nfceId.present ? data.nfceId.value : this.nfceId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      chaveAcesso:
          data.chaveAcesso.present ? data.chaveAcesso.value : this.chaveAcesso,
      protocolo: data.protocolo.present ? data.protocolo.value : this.protocolo,
      sequencia: data.sequencia.present ? data.sequencia.value : this.sequencia,
      justificativa:
          data.justificativa.present
              ? data.justificativa.value
              : this.justificativa,
      xmlEnvio: data.xmlEnvio.present ? data.xmlEnvio.value : this.xmlEnvio,
      xmlRetorno:
          data.xmlRetorno.present ? data.xmlRetorno.value : this.xmlRetorno,
      codigoStatus:
          data.codigoStatus.present
              ? data.codigoStatus.value
              : this.codigoStatus,
      motivoStatus:
          data.motivoStatus.present
              ? data.motivoStatus.value
              : this.motivoStatus,
      dataEvento:
          data.dataEvento.present ? data.dataEvento.value : this.dataEvento,
      numeroInicial:
          data.numeroInicial.present
              ? data.numeroInicial.value
              : this.numeroInicial,
      numeroFinal:
          data.numeroFinal.present ? data.numeroFinal.value : this.numeroFinal,
      serie: data.serie.present ? data.serie.value : this.serie,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Evento(')
          ..write('id: $id, ')
          ..write('nfceId: $nfceId, ')
          ..write('tipo: $tipo, ')
          ..write('chaveAcesso: $chaveAcesso, ')
          ..write('protocolo: $protocolo, ')
          ..write('sequencia: $sequencia, ')
          ..write('justificativa: $justificativa, ')
          ..write('xmlEnvio: $xmlEnvio, ')
          ..write('xmlRetorno: $xmlRetorno, ')
          ..write('codigoStatus: $codigoStatus, ')
          ..write('motivoStatus: $motivoStatus, ')
          ..write('dataEvento: $dataEvento, ')
          ..write('numeroInicial: $numeroInicial, ')
          ..write('numeroFinal: $numeroFinal, ')
          ..write('serie: $serie')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nfceId,
    tipo,
    chaveAcesso,
    protocolo,
    sequencia,
    justificativa,
    xmlEnvio,
    xmlRetorno,
    codigoStatus,
    motivoStatus,
    dataEvento,
    numeroInicial,
    numeroFinal,
    serie,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Evento &&
          other.id == this.id &&
          other.nfceId == this.nfceId &&
          other.tipo == this.tipo &&
          other.chaveAcesso == this.chaveAcesso &&
          other.protocolo == this.protocolo &&
          other.sequencia == this.sequencia &&
          other.justificativa == this.justificativa &&
          other.xmlEnvio == this.xmlEnvio &&
          other.xmlRetorno == this.xmlRetorno &&
          other.codigoStatus == this.codigoStatus &&
          other.motivoStatus == this.motivoStatus &&
          other.dataEvento == this.dataEvento &&
          other.numeroInicial == this.numeroInicial &&
          other.numeroFinal == this.numeroFinal &&
          other.serie == this.serie);
}

class EventosCompanion extends UpdateCompanion<Evento> {
  final Value<int> id;
  final Value<int?> nfceId;
  final Value<String> tipo;
  final Value<String?> chaveAcesso;
  final Value<String?> protocolo;
  final Value<int> sequencia;
  final Value<String?> justificativa;
  final Value<String?> xmlEnvio;
  final Value<String?> xmlRetorno;
  final Value<int?> codigoStatus;
  final Value<String?> motivoStatus;
  final Value<DateTime> dataEvento;
  final Value<int?> numeroInicial;
  final Value<int?> numeroFinal;
  final Value<int?> serie;
  const EventosCompanion({
    this.id = const Value.absent(),
    this.nfceId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.chaveAcesso = const Value.absent(),
    this.protocolo = const Value.absent(),
    this.sequencia = const Value.absent(),
    this.justificativa = const Value.absent(),
    this.xmlEnvio = const Value.absent(),
    this.xmlRetorno = const Value.absent(),
    this.codigoStatus = const Value.absent(),
    this.motivoStatus = const Value.absent(),
    this.dataEvento = const Value.absent(),
    this.numeroInicial = const Value.absent(),
    this.numeroFinal = const Value.absent(),
    this.serie = const Value.absent(),
  });
  EventosCompanion.insert({
    this.id = const Value.absent(),
    this.nfceId = const Value.absent(),
    required String tipo,
    this.chaveAcesso = const Value.absent(),
    this.protocolo = const Value.absent(),
    this.sequencia = const Value.absent(),
    this.justificativa = const Value.absent(),
    this.xmlEnvio = const Value.absent(),
    this.xmlRetorno = const Value.absent(),
    this.codigoStatus = const Value.absent(),
    this.motivoStatus = const Value.absent(),
    this.dataEvento = const Value.absent(),
    this.numeroInicial = const Value.absent(),
    this.numeroFinal = const Value.absent(),
    this.serie = const Value.absent(),
  }) : tipo = Value(tipo);
  static Insertable<Evento> custom({
    Expression<int>? id,
    Expression<int>? nfceId,
    Expression<String>? tipo,
    Expression<String>? chaveAcesso,
    Expression<String>? protocolo,
    Expression<int>? sequencia,
    Expression<String>? justificativa,
    Expression<String>? xmlEnvio,
    Expression<String>? xmlRetorno,
    Expression<int>? codigoStatus,
    Expression<String>? motivoStatus,
    Expression<DateTime>? dataEvento,
    Expression<int>? numeroInicial,
    Expression<int>? numeroFinal,
    Expression<int>? serie,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nfceId != null) 'nfce_id': nfceId,
      if (tipo != null) 'tipo': tipo,
      if (chaveAcesso != null) 'chave_acesso': chaveAcesso,
      if (protocolo != null) 'protocolo': protocolo,
      if (sequencia != null) 'sequencia': sequencia,
      if (justificativa != null) 'justificativa': justificativa,
      if (xmlEnvio != null) 'xml_envio': xmlEnvio,
      if (xmlRetorno != null) 'xml_retorno': xmlRetorno,
      if (codigoStatus != null) 'codigo_status': codigoStatus,
      if (motivoStatus != null) 'motivo_status': motivoStatus,
      if (dataEvento != null) 'data_evento': dataEvento,
      if (numeroInicial != null) 'numero_inicial': numeroInicial,
      if (numeroFinal != null) 'numero_final': numeroFinal,
      if (serie != null) 'serie': serie,
    });
  }

  EventosCompanion copyWith({
    Value<int>? id,
    Value<int?>? nfceId,
    Value<String>? tipo,
    Value<String?>? chaveAcesso,
    Value<String?>? protocolo,
    Value<int>? sequencia,
    Value<String?>? justificativa,
    Value<String?>? xmlEnvio,
    Value<String?>? xmlRetorno,
    Value<int?>? codigoStatus,
    Value<String?>? motivoStatus,
    Value<DateTime>? dataEvento,
    Value<int?>? numeroInicial,
    Value<int?>? numeroFinal,
    Value<int?>? serie,
  }) {
    return EventosCompanion(
      id: id ?? this.id,
      nfceId: nfceId ?? this.nfceId,
      tipo: tipo ?? this.tipo,
      chaveAcesso: chaveAcesso ?? this.chaveAcesso,
      protocolo: protocolo ?? this.protocolo,
      sequencia: sequencia ?? this.sequencia,
      justificativa: justificativa ?? this.justificativa,
      xmlEnvio: xmlEnvio ?? this.xmlEnvio,
      xmlRetorno: xmlRetorno ?? this.xmlRetorno,
      codigoStatus: codigoStatus ?? this.codigoStatus,
      motivoStatus: motivoStatus ?? this.motivoStatus,
      dataEvento: dataEvento ?? this.dataEvento,
      numeroInicial: numeroInicial ?? this.numeroInicial,
      numeroFinal: numeroFinal ?? this.numeroFinal,
      serie: serie ?? this.serie,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nfceId.present) {
      map['nfce_id'] = Variable<int>(nfceId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (chaveAcesso.present) {
      map['chave_acesso'] = Variable<String>(chaveAcesso.value);
    }
    if (protocolo.present) {
      map['protocolo'] = Variable<String>(protocolo.value);
    }
    if (sequencia.present) {
      map['sequencia'] = Variable<int>(sequencia.value);
    }
    if (justificativa.present) {
      map['justificativa'] = Variable<String>(justificativa.value);
    }
    if (xmlEnvio.present) {
      map['xml_envio'] = Variable<String>(xmlEnvio.value);
    }
    if (xmlRetorno.present) {
      map['xml_retorno'] = Variable<String>(xmlRetorno.value);
    }
    if (codigoStatus.present) {
      map['codigo_status'] = Variable<int>(codigoStatus.value);
    }
    if (motivoStatus.present) {
      map['motivo_status'] = Variable<String>(motivoStatus.value);
    }
    if (dataEvento.present) {
      map['data_evento'] = Variable<DateTime>(dataEvento.value);
    }
    if (numeroInicial.present) {
      map['numero_inicial'] = Variable<int>(numeroInicial.value);
    }
    if (numeroFinal.present) {
      map['numero_final'] = Variable<int>(numeroFinal.value);
    }
    if (serie.present) {
      map['serie'] = Variable<int>(serie.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventosCompanion(')
          ..write('id: $id, ')
          ..write('nfceId: $nfceId, ')
          ..write('tipo: $tipo, ')
          ..write('chaveAcesso: $chaveAcesso, ')
          ..write('protocolo: $protocolo, ')
          ..write('sequencia: $sequencia, ')
          ..write('justificativa: $justificativa, ')
          ..write('xmlEnvio: $xmlEnvio, ')
          ..write('xmlRetorno: $xmlRetorno, ')
          ..write('codigoStatus: $codigoStatus, ')
          ..write('motivoStatus: $motivoStatus, ')
          ..write('dataEvento: $dataEvento, ')
          ..write('numeroInicial: $numeroInicial, ')
          ..write('numeroFinal: $numeroFinal, ')
          ..write('serie: $serie')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EmpresasTable empresas = $EmpresasTable(this);
  late final $GruposTributacaoTable gruposTributacao = $GruposTributacaoTable(
    this,
  );
  late final $ProdutosTable produtos = $ProdutosTable(this);
  late final $ClientesTable clientes = $ClientesTable(this);
  late final $NfcesTable nfces = $NfcesTable(this);
  late final $ItensNfceTable itensNfce = $ItensNfceTable(this);
  late final $PagamentosTable pagamentos = $PagamentosTable(this);
  late final $EventosTable eventos = $EventosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    empresas,
    gruposTributacao,
    produtos,
    clientes,
    nfces,
    itensNfce,
    pagamentos,
    eventos,
  ];
}

typedef $$EmpresasTableCreateCompanionBuilder =
    EmpresasCompanion Function({
      Value<int> id,
      required String cnpj,
      required String razaoSocial,
      Value<String?> nomeFantasia,
      Value<String?> inscricaoEstadual,
      Value<String?> inscricaoMunicipal,
      Value<int> crt,
      Value<String?> logradouro,
      Value<String?> numero,
      Value<String?> complemento,
      Value<String?> bairro,
      Value<String?> codigoMunicipio,
      Value<String?> municipio,
      Value<String> uf,
      Value<String?> cep,
      Value<String?> telefone,
      Value<String?> csc,
      Value<String?> cscId,
      Value<int> ambiente,
      Value<int> serie,
      Value<int> proximoNumero,
      Value<String?> certificadoPath,
      Value<Uint8List?> certificadoBytes,
      Value<String?> certificadoSenha,
      Value<DateTime?> certificadoValidade,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });
typedef $$EmpresasTableUpdateCompanionBuilder =
    EmpresasCompanion Function({
      Value<int> id,
      Value<String> cnpj,
      Value<String> razaoSocial,
      Value<String?> nomeFantasia,
      Value<String?> inscricaoEstadual,
      Value<String?> inscricaoMunicipal,
      Value<int> crt,
      Value<String?> logradouro,
      Value<String?> numero,
      Value<String?> complemento,
      Value<String?> bairro,
      Value<String?> codigoMunicipio,
      Value<String?> municipio,
      Value<String> uf,
      Value<String?> cep,
      Value<String?> telefone,
      Value<String?> csc,
      Value<String?> cscId,
      Value<int> ambiente,
      Value<int> serie,
      Value<int> proximoNumero,
      Value<String?> certificadoPath,
      Value<Uint8List?> certificadoBytes,
      Value<String?> certificadoSenha,
      Value<DateTime?> certificadoValidade,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });

final class $$EmpresasTableReferences
    extends BaseReferences<_$AppDatabase, $EmpresasTable, Empresa> {
  $$EmpresasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NfcesTable, List<Nfce>> _nfcesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.nfces,
    aliasName: $_aliasNameGenerator(db.empresas.id, db.nfces.empresaId),
  );

  $$NfcesTableProcessedTableManager get nfcesRefs {
    final manager = $$NfcesTableTableManager(
      $_db,
      $_db.nfces,
    ).filter((f) => f.empresaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_nfcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EmpresasTableFilterComposer
    extends Composer<_$AppDatabase, $EmpresasTable> {
  $$EmpresasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cnpj => $composableBuilder(
    column: $table.cnpj,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get razaoSocial => $composableBuilder(
    column: $table.razaoSocial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nomeFantasia => $composableBuilder(
    column: $table.nomeFantasia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inscricaoEstadual => $composableBuilder(
    column: $table.inscricaoEstadual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inscricaoMunicipal => $composableBuilder(
    column: $table.inscricaoMunicipal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get crt => $composableBuilder(
    column: $table.crt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logradouro => $composableBuilder(
    column: $table.logradouro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get complemento => $composableBuilder(
    column: $table.complemento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoMunicipio => $composableBuilder(
    column: $table.codigoMunicipio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get municipio => $composableBuilder(
    column: $table.municipio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uf => $composableBuilder(
    column: $table.uf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cep => $composableBuilder(
    column: $table.cep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get csc => $composableBuilder(
    column: $table.csc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cscId => $composableBuilder(
    column: $table.cscId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ambiente => $composableBuilder(
    column: $table.ambiente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serie => $composableBuilder(
    column: $table.serie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proximoNumero => $composableBuilder(
    column: $table.proximoNumero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get certificadoPath => $composableBuilder(
    column: $table.certificadoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get certificadoBytes => $composableBuilder(
    column: $table.certificadoBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get certificadoSenha => $composableBuilder(
    column: $table.certificadoSenha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get certificadoValidade => $composableBuilder(
    column: $table.certificadoValidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> nfcesRefs(
    Expression<bool> Function($$NfcesTableFilterComposer f) f,
  ) {
    final $$NfcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.empresaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableFilterComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EmpresasTableOrderingComposer
    extends Composer<_$AppDatabase, $EmpresasTable> {
  $$EmpresasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cnpj => $composableBuilder(
    column: $table.cnpj,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get razaoSocial => $composableBuilder(
    column: $table.razaoSocial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nomeFantasia => $composableBuilder(
    column: $table.nomeFantasia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inscricaoEstadual => $composableBuilder(
    column: $table.inscricaoEstadual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inscricaoMunicipal => $composableBuilder(
    column: $table.inscricaoMunicipal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get crt => $composableBuilder(
    column: $table.crt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logradouro => $composableBuilder(
    column: $table.logradouro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get complemento => $composableBuilder(
    column: $table.complemento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoMunicipio => $composableBuilder(
    column: $table.codigoMunicipio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get municipio => $composableBuilder(
    column: $table.municipio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uf => $composableBuilder(
    column: $table.uf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cep => $composableBuilder(
    column: $table.cep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get csc => $composableBuilder(
    column: $table.csc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cscId => $composableBuilder(
    column: $table.cscId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ambiente => $composableBuilder(
    column: $table.ambiente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serie => $composableBuilder(
    column: $table.serie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proximoNumero => $composableBuilder(
    column: $table.proximoNumero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get certificadoPath => $composableBuilder(
    column: $table.certificadoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get certificadoBytes => $composableBuilder(
    column: $table.certificadoBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get certificadoSenha => $composableBuilder(
    column: $table.certificadoSenha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get certificadoValidade => $composableBuilder(
    column: $table.certificadoValidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmpresasTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmpresasTable> {
  $$EmpresasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cnpj =>
      $composableBuilder(column: $table.cnpj, builder: (column) => column);

  GeneratedColumn<String> get razaoSocial => $composableBuilder(
    column: $table.razaoSocial,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nomeFantasia => $composableBuilder(
    column: $table.nomeFantasia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inscricaoEstadual => $composableBuilder(
    column: $table.inscricaoEstadual,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inscricaoMunicipal => $composableBuilder(
    column: $table.inscricaoMunicipal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get crt =>
      $composableBuilder(column: $table.crt, builder: (column) => column);

  GeneratedColumn<String> get logradouro => $composableBuilder(
    column: $table.logradouro,
    builder: (column) => column,
  );

  GeneratedColumn<String> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<String> get complemento => $composableBuilder(
    column: $table.complemento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bairro =>
      $composableBuilder(column: $table.bairro, builder: (column) => column);

  GeneratedColumn<String> get codigoMunicipio => $composableBuilder(
    column: $table.codigoMunicipio,
    builder: (column) => column,
  );

  GeneratedColumn<String> get municipio =>
      $composableBuilder(column: $table.municipio, builder: (column) => column);

  GeneratedColumn<String> get uf =>
      $composableBuilder(column: $table.uf, builder: (column) => column);

  GeneratedColumn<String> get cep =>
      $composableBuilder(column: $table.cep, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get csc =>
      $composableBuilder(column: $table.csc, builder: (column) => column);

  GeneratedColumn<String> get cscId =>
      $composableBuilder(column: $table.cscId, builder: (column) => column);

  GeneratedColumn<int> get ambiente =>
      $composableBuilder(column: $table.ambiente, builder: (column) => column);

  GeneratedColumn<int> get serie =>
      $composableBuilder(column: $table.serie, builder: (column) => column);

  GeneratedColumn<int> get proximoNumero => $composableBuilder(
    column: $table.proximoNumero,
    builder: (column) => column,
  );

  GeneratedColumn<String> get certificadoPath => $composableBuilder(
    column: $table.certificadoPath,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get certificadoBytes => $composableBuilder(
    column: $table.certificadoBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get certificadoSenha => $composableBuilder(
    column: $table.certificadoSenha,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get certificadoValidade => $composableBuilder(
    column: $table.certificadoValidade,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  Expression<T> nfcesRefs<T extends Object>(
    Expression<T> Function($$NfcesTableAnnotationComposer a) f,
  ) {
    final $$NfcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.empresaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableAnnotationComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EmpresasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmpresasTable,
          Empresa,
          $$EmpresasTableFilterComposer,
          $$EmpresasTableOrderingComposer,
          $$EmpresasTableAnnotationComposer,
          $$EmpresasTableCreateCompanionBuilder,
          $$EmpresasTableUpdateCompanionBuilder,
          (Empresa, $$EmpresasTableReferences),
          Empresa,
          PrefetchHooks Function({bool nfcesRefs})
        > {
  $$EmpresasTableTableManager(_$AppDatabase db, $EmpresasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$EmpresasTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$EmpresasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$EmpresasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> cnpj = const Value.absent(),
                Value<String> razaoSocial = const Value.absent(),
                Value<String?> nomeFantasia = const Value.absent(),
                Value<String?> inscricaoEstadual = const Value.absent(),
                Value<String?> inscricaoMunicipal = const Value.absent(),
                Value<int> crt = const Value.absent(),
                Value<String?> logradouro = const Value.absent(),
                Value<String?> numero = const Value.absent(),
                Value<String?> complemento = const Value.absent(),
                Value<String?> bairro = const Value.absent(),
                Value<String?> codigoMunicipio = const Value.absent(),
                Value<String?> municipio = const Value.absent(),
                Value<String> uf = const Value.absent(),
                Value<String?> cep = const Value.absent(),
                Value<String?> telefone = const Value.absent(),
                Value<String?> csc = const Value.absent(),
                Value<String?> cscId = const Value.absent(),
                Value<int> ambiente = const Value.absent(),
                Value<int> serie = const Value.absent(),
                Value<int> proximoNumero = const Value.absent(),
                Value<String?> certificadoPath = const Value.absent(),
                Value<Uint8List?> certificadoBytes = const Value.absent(),
                Value<String?> certificadoSenha = const Value.absent(),
                Value<DateTime?> certificadoValidade = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => EmpresasCompanion(
                id: id,
                cnpj: cnpj,
                razaoSocial: razaoSocial,
                nomeFantasia: nomeFantasia,
                inscricaoEstadual: inscricaoEstadual,
                inscricaoMunicipal: inscricaoMunicipal,
                crt: crt,
                logradouro: logradouro,
                numero: numero,
                complemento: complemento,
                bairro: bairro,
                codigoMunicipio: codigoMunicipio,
                municipio: municipio,
                uf: uf,
                cep: cep,
                telefone: telefone,
                csc: csc,
                cscId: cscId,
                ambiente: ambiente,
                serie: serie,
                proximoNumero: proximoNumero,
                certificadoPath: certificadoPath,
                certificadoBytes: certificadoBytes,
                certificadoSenha: certificadoSenha,
                certificadoValidade: certificadoValidade,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String cnpj,
                required String razaoSocial,
                Value<String?> nomeFantasia = const Value.absent(),
                Value<String?> inscricaoEstadual = const Value.absent(),
                Value<String?> inscricaoMunicipal = const Value.absent(),
                Value<int> crt = const Value.absent(),
                Value<String?> logradouro = const Value.absent(),
                Value<String?> numero = const Value.absent(),
                Value<String?> complemento = const Value.absent(),
                Value<String?> bairro = const Value.absent(),
                Value<String?> codigoMunicipio = const Value.absent(),
                Value<String?> municipio = const Value.absent(),
                Value<String> uf = const Value.absent(),
                Value<String?> cep = const Value.absent(),
                Value<String?> telefone = const Value.absent(),
                Value<String?> csc = const Value.absent(),
                Value<String?> cscId = const Value.absent(),
                Value<int> ambiente = const Value.absent(),
                Value<int> serie = const Value.absent(),
                Value<int> proximoNumero = const Value.absent(),
                Value<String?> certificadoPath = const Value.absent(),
                Value<Uint8List?> certificadoBytes = const Value.absent(),
                Value<String?> certificadoSenha = const Value.absent(),
                Value<DateTime?> certificadoValidade = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => EmpresasCompanion.insert(
                id: id,
                cnpj: cnpj,
                razaoSocial: razaoSocial,
                nomeFantasia: nomeFantasia,
                inscricaoEstadual: inscricaoEstadual,
                inscricaoMunicipal: inscricaoMunicipal,
                crt: crt,
                logradouro: logradouro,
                numero: numero,
                complemento: complemento,
                bairro: bairro,
                codigoMunicipio: codigoMunicipio,
                municipio: municipio,
                uf: uf,
                cep: cep,
                telefone: telefone,
                csc: csc,
                cscId: cscId,
                ambiente: ambiente,
                serie: serie,
                proximoNumero: proximoNumero,
                certificadoPath: certificadoPath,
                certificadoBytes: certificadoBytes,
                certificadoSenha: certificadoSenha,
                certificadoValidade: certificadoValidade,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$EmpresasTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({nfcesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (nfcesRefs) db.nfces],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (nfcesRefs)
                    await $_getPrefetchedData<Empresa, $EmpresasTable, Nfce>(
                      currentTable: table,
                      referencedTable: $$EmpresasTableReferences
                          ._nfcesRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$EmpresasTableReferences(
                                db,
                                table,
                                p0,
                              ).nfcesRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.empresaId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$EmpresasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmpresasTable,
      Empresa,
      $$EmpresasTableFilterComposer,
      $$EmpresasTableOrderingComposer,
      $$EmpresasTableAnnotationComposer,
      $$EmpresasTableCreateCompanionBuilder,
      $$EmpresasTableUpdateCompanionBuilder,
      (Empresa, $$EmpresasTableReferences),
      Empresa,
      PrefetchHooks Function({bool nfcesRefs})
    >;
typedef $$GruposTributacaoTableCreateCompanionBuilder =
    GruposTributacaoCompanion Function({
      Value<int> id,
      required String nome,
      Value<int> icmsOrigem,
      Value<String> icmsCst,
      Value<double> icmsAliquota,
      Value<double> icmsReducao,
      Value<double> icmsStAliquota,
      Value<double> icmsStMva,
      Value<String> pisCst,
      Value<double> pisAliquota,
      Value<String> cofinsCst,
      Value<double> cofinsAliquota,
      Value<String> ipiCst,
      Value<double> ipiAliquota,
      Value<String> cfopDentroEstado,
      Value<String> cfopForaEstado,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });
typedef $$GruposTributacaoTableUpdateCompanionBuilder =
    GruposTributacaoCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<int> icmsOrigem,
      Value<String> icmsCst,
      Value<double> icmsAliquota,
      Value<double> icmsReducao,
      Value<double> icmsStAliquota,
      Value<double> icmsStMva,
      Value<String> pisCst,
      Value<double> pisAliquota,
      Value<String> cofinsCst,
      Value<double> cofinsAliquota,
      Value<String> ipiCst,
      Value<double> ipiAliquota,
      Value<String> cfopDentroEstado,
      Value<String> cfopForaEstado,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });

final class $$GruposTributacaoTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GruposTributacaoTable,
          GruposTributacaoData
        > {
  $$GruposTributacaoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProdutosTable, List<Produto>> _produtosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.produtos,
    aliasName: $_aliasNameGenerator(
      db.gruposTributacao.id,
      db.produtos.grupoTributacaoId,
    ),
  );

  $$ProdutosTableProcessedTableManager get produtosRefs {
    final manager = $$ProdutosTableTableManager(
      $_db,
      $_db.produtos,
    ).filter((f) => f.grupoTributacaoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_produtosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GruposTributacaoTableFilterComposer
    extends Composer<_$AppDatabase, $GruposTributacaoTable> {
  $$GruposTributacaoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get icmsOrigem => $composableBuilder(
    column: $table.icmsOrigem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icmsCst => $composableBuilder(
    column: $table.icmsCst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get icmsAliquota => $composableBuilder(
    column: $table.icmsAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get icmsReducao => $composableBuilder(
    column: $table.icmsReducao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get icmsStAliquota => $composableBuilder(
    column: $table.icmsStAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get icmsStMva => $composableBuilder(
    column: $table.icmsStMva,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pisCst => $composableBuilder(
    column: $table.pisCst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pisAliquota => $composableBuilder(
    column: $table.pisAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cofinsCst => $composableBuilder(
    column: $table.cofinsCst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cofinsAliquota => $composableBuilder(
    column: $table.cofinsAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ipiCst => $composableBuilder(
    column: $table.ipiCst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ipiAliquota => $composableBuilder(
    column: $table.ipiAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cfopDentroEstado => $composableBuilder(
    column: $table.cfopDentroEstado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cfopForaEstado => $composableBuilder(
    column: $table.cfopForaEstado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> produtosRefs(
    Expression<bool> Function($$ProdutosTableFilterComposer f) f,
  ) {
    final $$ProdutosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.produtos,
      getReferencedColumn: (t) => t.grupoTributacaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdutosTableFilterComposer(
            $db: $db,
            $table: $db.produtos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GruposTributacaoTableOrderingComposer
    extends Composer<_$AppDatabase, $GruposTributacaoTable> {
  $$GruposTributacaoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get icmsOrigem => $composableBuilder(
    column: $table.icmsOrigem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icmsCst => $composableBuilder(
    column: $table.icmsCst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get icmsAliquota => $composableBuilder(
    column: $table.icmsAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get icmsReducao => $composableBuilder(
    column: $table.icmsReducao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get icmsStAliquota => $composableBuilder(
    column: $table.icmsStAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get icmsStMva => $composableBuilder(
    column: $table.icmsStMva,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pisCst => $composableBuilder(
    column: $table.pisCst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pisAliquota => $composableBuilder(
    column: $table.pisAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cofinsCst => $composableBuilder(
    column: $table.cofinsCst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cofinsAliquota => $composableBuilder(
    column: $table.cofinsAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ipiCst => $composableBuilder(
    column: $table.ipiCst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ipiAliquota => $composableBuilder(
    column: $table.ipiAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cfopDentroEstado => $composableBuilder(
    column: $table.cfopDentroEstado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cfopForaEstado => $composableBuilder(
    column: $table.cfopForaEstado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GruposTributacaoTableAnnotationComposer
    extends Composer<_$AppDatabase, $GruposTributacaoTable> {
  $$GruposTributacaoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<int> get icmsOrigem => $composableBuilder(
    column: $table.icmsOrigem,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icmsCst =>
      $composableBuilder(column: $table.icmsCst, builder: (column) => column);

  GeneratedColumn<double> get icmsAliquota => $composableBuilder(
    column: $table.icmsAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<double> get icmsReducao => $composableBuilder(
    column: $table.icmsReducao,
    builder: (column) => column,
  );

  GeneratedColumn<double> get icmsStAliquota => $composableBuilder(
    column: $table.icmsStAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<double> get icmsStMva =>
      $composableBuilder(column: $table.icmsStMva, builder: (column) => column);

  GeneratedColumn<String> get pisCst =>
      $composableBuilder(column: $table.pisCst, builder: (column) => column);

  GeneratedColumn<double> get pisAliquota => $composableBuilder(
    column: $table.pisAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cofinsCst =>
      $composableBuilder(column: $table.cofinsCst, builder: (column) => column);

  GeneratedColumn<double> get cofinsAliquota => $composableBuilder(
    column: $table.cofinsAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ipiCst =>
      $composableBuilder(column: $table.ipiCst, builder: (column) => column);

  GeneratedColumn<double> get ipiAliquota => $composableBuilder(
    column: $table.ipiAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cfopDentroEstado => $composableBuilder(
    column: $table.cfopDentroEstado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cfopForaEstado => $composableBuilder(
    column: $table.cfopForaEstado,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  Expression<T> produtosRefs<T extends Object>(
    Expression<T> Function($$ProdutosTableAnnotationComposer a) f,
  ) {
    final $$ProdutosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.produtos,
      getReferencedColumn: (t) => t.grupoTributacaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdutosTableAnnotationComposer(
            $db: $db,
            $table: $db.produtos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GruposTributacaoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GruposTributacaoTable,
          GruposTributacaoData,
          $$GruposTributacaoTableFilterComposer,
          $$GruposTributacaoTableOrderingComposer,
          $$GruposTributacaoTableAnnotationComposer,
          $$GruposTributacaoTableCreateCompanionBuilder,
          $$GruposTributacaoTableUpdateCompanionBuilder,
          (GruposTributacaoData, $$GruposTributacaoTableReferences),
          GruposTributacaoData,
          PrefetchHooks Function({bool produtosRefs})
        > {
  $$GruposTributacaoTableTableManager(
    _$AppDatabase db,
    $GruposTributacaoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$GruposTributacaoTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$GruposTributacaoTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$GruposTributacaoTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<int> icmsOrigem = const Value.absent(),
                Value<String> icmsCst = const Value.absent(),
                Value<double> icmsAliquota = const Value.absent(),
                Value<double> icmsReducao = const Value.absent(),
                Value<double> icmsStAliquota = const Value.absent(),
                Value<double> icmsStMva = const Value.absent(),
                Value<String> pisCst = const Value.absent(),
                Value<double> pisAliquota = const Value.absent(),
                Value<String> cofinsCst = const Value.absent(),
                Value<double> cofinsAliquota = const Value.absent(),
                Value<String> ipiCst = const Value.absent(),
                Value<double> ipiAliquota = const Value.absent(),
                Value<String> cfopDentroEstado = const Value.absent(),
                Value<String> cfopForaEstado = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => GruposTributacaoCompanion(
                id: id,
                nome: nome,
                icmsOrigem: icmsOrigem,
                icmsCst: icmsCst,
                icmsAliquota: icmsAliquota,
                icmsReducao: icmsReducao,
                icmsStAliquota: icmsStAliquota,
                icmsStMva: icmsStMva,
                pisCst: pisCst,
                pisAliquota: pisAliquota,
                cofinsCst: cofinsCst,
                cofinsAliquota: cofinsAliquota,
                ipiCst: ipiCst,
                ipiAliquota: ipiAliquota,
                cfopDentroEstado: cfopDentroEstado,
                cfopForaEstado: cfopForaEstado,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<int> icmsOrigem = const Value.absent(),
                Value<String> icmsCst = const Value.absent(),
                Value<double> icmsAliquota = const Value.absent(),
                Value<double> icmsReducao = const Value.absent(),
                Value<double> icmsStAliquota = const Value.absent(),
                Value<double> icmsStMva = const Value.absent(),
                Value<String> pisCst = const Value.absent(),
                Value<double> pisAliquota = const Value.absent(),
                Value<String> cofinsCst = const Value.absent(),
                Value<double> cofinsAliquota = const Value.absent(),
                Value<String> ipiCst = const Value.absent(),
                Value<double> ipiAliquota = const Value.absent(),
                Value<String> cfopDentroEstado = const Value.absent(),
                Value<String> cfopForaEstado = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => GruposTributacaoCompanion.insert(
                id: id,
                nome: nome,
                icmsOrigem: icmsOrigem,
                icmsCst: icmsCst,
                icmsAliquota: icmsAliquota,
                icmsReducao: icmsReducao,
                icmsStAliquota: icmsStAliquota,
                icmsStMva: icmsStMva,
                pisCst: pisCst,
                pisAliquota: pisAliquota,
                cofinsCst: cofinsCst,
                cofinsAliquota: cofinsAliquota,
                ipiCst: ipiCst,
                ipiAliquota: ipiAliquota,
                cfopDentroEstado: cfopDentroEstado,
                cfopForaEstado: cfopForaEstado,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$GruposTributacaoTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({produtosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (produtosRefs) db.produtos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (produtosRefs)
                    await $_getPrefetchedData<
                      GruposTributacaoData,
                      $GruposTributacaoTable,
                      Produto
                    >(
                      currentTable: table,
                      referencedTable: $$GruposTributacaoTableReferences
                          ._produtosRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$GruposTributacaoTableReferences(
                                db,
                                table,
                                p0,
                              ).produtosRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.grupoTributacaoId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$GruposTributacaoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GruposTributacaoTable,
      GruposTributacaoData,
      $$GruposTributacaoTableFilterComposer,
      $$GruposTributacaoTableOrderingComposer,
      $$GruposTributacaoTableAnnotationComposer,
      $$GruposTributacaoTableCreateCompanionBuilder,
      $$GruposTributacaoTableUpdateCompanionBuilder,
      (GruposTributacaoData, $$GruposTributacaoTableReferences),
      GruposTributacaoData,
      PrefetchHooks Function({bool produtosRefs})
    >;
typedef $$ProdutosTableCreateCompanionBuilder =
    ProdutosCompanion Function({
      Value<int> id,
      Value<String?> codigo,
      required String descricao,
      Value<String> ncm,
      Value<String?> cest,
      Value<String> cfop,
      Value<String> unidade,
      Value<double> preco,
      Value<String?> gtin,
      Value<String?> gtinTributario,
      Value<int?> grupoTributacaoId,
      Value<String?> informacoesAdicionais,
      Value<double?> pesoLiquido,
      Value<double?> pesoBruto,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });
typedef $$ProdutosTableUpdateCompanionBuilder =
    ProdutosCompanion Function({
      Value<int> id,
      Value<String?> codigo,
      Value<String> descricao,
      Value<String> ncm,
      Value<String?> cest,
      Value<String> cfop,
      Value<String> unidade,
      Value<double> preco,
      Value<String?> gtin,
      Value<String?> gtinTributario,
      Value<int?> grupoTributacaoId,
      Value<String?> informacoesAdicionais,
      Value<double?> pesoLiquido,
      Value<double?> pesoBruto,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });

final class $$ProdutosTableReferences
    extends BaseReferences<_$AppDatabase, $ProdutosTable, Produto> {
  $$ProdutosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GruposTributacaoTable _grupoTributacaoIdTable(_$AppDatabase db) =>
      db.gruposTributacao.createAlias(
        $_aliasNameGenerator(
          db.produtos.grupoTributacaoId,
          db.gruposTributacao.id,
        ),
      );

  $$GruposTributacaoTableProcessedTableManager? get grupoTributacaoId {
    final $_column = $_itemColumn<int>('grupo_tributacao_id');
    if ($_column == null) return null;
    final manager = $$GruposTributacaoTableTableManager(
      $_db,
      $_db.gruposTributacao,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_grupoTributacaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ItensNfceTable, List<ItensNfceData>>
  _itensNfceRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.itensNfce,
    aliasName: $_aliasNameGenerator(db.produtos.id, db.itensNfce.produtoId),
  );

  $$ItensNfceTableProcessedTableManager get itensNfceRefs {
    final manager = $$ItensNfceTableTableManager(
      $_db,
      $_db.itensNfce,
    ).filter((f) => f.produtoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_itensNfceRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProdutosTableFilterComposer
    extends Composer<_$AppDatabase, $ProdutosTable> {
  $$ProdutosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ncm => $composableBuilder(
    column: $table.ncm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cest => $composableBuilder(
    column: $table.cest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cfop => $composableBuilder(
    column: $table.cfop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get preco => $composableBuilder(
    column: $table.preco,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gtin => $composableBuilder(
    column: $table.gtin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gtinTributario => $composableBuilder(
    column: $table.gtinTributario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get informacoesAdicionais => $composableBuilder(
    column: $table.informacoesAdicionais,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoLiquido => $composableBuilder(
    column: $table.pesoLiquido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoBruto => $composableBuilder(
    column: $table.pesoBruto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$GruposTributacaoTableFilterComposer get grupoTributacaoId {
    final $$GruposTributacaoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.grupoTributacaoId,
      referencedTable: $db.gruposTributacao,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GruposTributacaoTableFilterComposer(
            $db: $db,
            $table: $db.gruposTributacao,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> itensNfceRefs(
    Expression<bool> Function($$ItensNfceTableFilterComposer f) f,
  ) {
    final $$ItensNfceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensNfce,
      getReferencedColumn: (t) => t.produtoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensNfceTableFilterComposer(
            $db: $db,
            $table: $db.itensNfce,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProdutosTableOrderingComposer
    extends Composer<_$AppDatabase, $ProdutosTable> {
  $$ProdutosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ncm => $composableBuilder(
    column: $table.ncm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cest => $composableBuilder(
    column: $table.cest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cfop => $composableBuilder(
    column: $table.cfop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get preco => $composableBuilder(
    column: $table.preco,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gtin => $composableBuilder(
    column: $table.gtin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gtinTributario => $composableBuilder(
    column: $table.gtinTributario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get informacoesAdicionais => $composableBuilder(
    column: $table.informacoesAdicionais,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoLiquido => $composableBuilder(
    column: $table.pesoLiquido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoBruto => $composableBuilder(
    column: $table.pesoBruto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$GruposTributacaoTableOrderingComposer get grupoTributacaoId {
    final $$GruposTributacaoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.grupoTributacaoId,
      referencedTable: $db.gruposTributacao,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GruposTributacaoTableOrderingComposer(
            $db: $db,
            $table: $db.gruposTributacao,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProdutosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProdutosTable> {
  $$ProdutosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get codigo =>
      $composableBuilder(column: $table.codigo, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get ncm =>
      $composableBuilder(column: $table.ncm, builder: (column) => column);

  GeneratedColumn<String> get cest =>
      $composableBuilder(column: $table.cest, builder: (column) => column);

  GeneratedColumn<String> get cfop =>
      $composableBuilder(column: $table.cfop, builder: (column) => column);

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<double> get preco =>
      $composableBuilder(column: $table.preco, builder: (column) => column);

  GeneratedColumn<String> get gtin =>
      $composableBuilder(column: $table.gtin, builder: (column) => column);

  GeneratedColumn<String> get gtinTributario => $composableBuilder(
    column: $table.gtinTributario,
    builder: (column) => column,
  );

  GeneratedColumn<String> get informacoesAdicionais => $composableBuilder(
    column: $table.informacoesAdicionais,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoLiquido => $composableBuilder(
    column: $table.pesoLiquido,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoBruto =>
      $composableBuilder(column: $table.pesoBruto, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  $$GruposTributacaoTableAnnotationComposer get grupoTributacaoId {
    final $$GruposTributacaoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.grupoTributacaoId,
      referencedTable: $db.gruposTributacao,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GruposTributacaoTableAnnotationComposer(
            $db: $db,
            $table: $db.gruposTributacao,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> itensNfceRefs<T extends Object>(
    Expression<T> Function($$ItensNfceTableAnnotationComposer a) f,
  ) {
    final $$ItensNfceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensNfce,
      getReferencedColumn: (t) => t.produtoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensNfceTableAnnotationComposer(
            $db: $db,
            $table: $db.itensNfce,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProdutosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProdutosTable,
          Produto,
          $$ProdutosTableFilterComposer,
          $$ProdutosTableOrderingComposer,
          $$ProdutosTableAnnotationComposer,
          $$ProdutosTableCreateCompanionBuilder,
          $$ProdutosTableUpdateCompanionBuilder,
          (Produto, $$ProdutosTableReferences),
          Produto,
          PrefetchHooks Function({bool grupoTributacaoId, bool itensNfceRefs})
        > {
  $$ProdutosTableTableManager(_$AppDatabase db, $ProdutosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ProdutosTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ProdutosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ProdutosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> codigo = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String> ncm = const Value.absent(),
                Value<String?> cest = const Value.absent(),
                Value<String> cfop = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<double> preco = const Value.absent(),
                Value<String?> gtin = const Value.absent(),
                Value<String?> gtinTributario = const Value.absent(),
                Value<int?> grupoTributacaoId = const Value.absent(),
                Value<String?> informacoesAdicionais = const Value.absent(),
                Value<double?> pesoLiquido = const Value.absent(),
                Value<double?> pesoBruto = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => ProdutosCompanion(
                id: id,
                codigo: codigo,
                descricao: descricao,
                ncm: ncm,
                cest: cest,
                cfop: cfop,
                unidade: unidade,
                preco: preco,
                gtin: gtin,
                gtinTributario: gtinTributario,
                grupoTributacaoId: grupoTributacaoId,
                informacoesAdicionais: informacoesAdicionais,
                pesoLiquido: pesoLiquido,
                pesoBruto: pesoBruto,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> codigo = const Value.absent(),
                required String descricao,
                Value<String> ncm = const Value.absent(),
                Value<String?> cest = const Value.absent(),
                Value<String> cfop = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<double> preco = const Value.absent(),
                Value<String?> gtin = const Value.absent(),
                Value<String?> gtinTributario = const Value.absent(),
                Value<int?> grupoTributacaoId = const Value.absent(),
                Value<String?> informacoesAdicionais = const Value.absent(),
                Value<double?> pesoLiquido = const Value.absent(),
                Value<double?> pesoBruto = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => ProdutosCompanion.insert(
                id: id,
                codigo: codigo,
                descricao: descricao,
                ncm: ncm,
                cest: cest,
                cfop: cfop,
                unidade: unidade,
                preco: preco,
                gtin: gtin,
                gtinTributario: gtinTributario,
                grupoTributacaoId: grupoTributacaoId,
                informacoesAdicionais: informacoesAdicionais,
                pesoLiquido: pesoLiquido,
                pesoBruto: pesoBruto,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ProdutosTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            grupoTributacaoId = false,
            itensNfceRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (itensNfceRefs) db.itensNfce],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (grupoTributacaoId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.grupoTributacaoId,
                            referencedTable: $$ProdutosTableReferences
                                ._grupoTributacaoIdTable(db),
                            referencedColumn:
                                $$ProdutosTableReferences
                                    ._grupoTributacaoIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (itensNfceRefs)
                    await $_getPrefetchedData<
                      Produto,
                      $ProdutosTable,
                      ItensNfceData
                    >(
                      currentTable: table,
                      referencedTable: $$ProdutosTableReferences
                          ._itensNfceRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ProdutosTableReferences(
                                db,
                                table,
                                p0,
                              ).itensNfceRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.produtoId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProdutosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProdutosTable,
      Produto,
      $$ProdutosTableFilterComposer,
      $$ProdutosTableOrderingComposer,
      $$ProdutosTableAnnotationComposer,
      $$ProdutosTableCreateCompanionBuilder,
      $$ProdutosTableUpdateCompanionBuilder,
      (Produto, $$ProdutosTableReferences),
      Produto,
      PrefetchHooks Function({bool grupoTributacaoId, bool itensNfceRefs})
    >;
typedef $$ClientesTableCreateCompanionBuilder =
    ClientesCompanion Function({
      Value<int> id,
      required String nome,
      Value<String?> cpfCnpj,
      Value<String?> email,
      Value<String?> telefone,
      Value<String?> logradouro,
      Value<String?> numero,
      Value<String?> complemento,
      Value<String?> bairro,
      Value<String?> municipio,
      Value<String?> uf,
      Value<String?> cep,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });
typedef $$ClientesTableUpdateCompanionBuilder =
    ClientesCompanion Function({
      Value<int> id,
      Value<String> nome,
      Value<String?> cpfCnpj,
      Value<String?> email,
      Value<String?> telefone,
      Value<String?> logradouro,
      Value<String?> numero,
      Value<String?> complemento,
      Value<String?> bairro,
      Value<String?> municipio,
      Value<String?> uf,
      Value<String?> cep,
      Value<bool> ativo,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });

final class $$ClientesTableReferences
    extends BaseReferences<_$AppDatabase, $ClientesTable, Cliente> {
  $$ClientesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NfcesTable, List<Nfce>> _nfcesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.nfces,
    aliasName: $_aliasNameGenerator(db.clientes.id, db.nfces.clienteId),
  );

  $$NfcesTableProcessedTableManager get nfcesRefs {
    final manager = $$NfcesTableTableManager(
      $_db,
      $_db.nfces,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_nfcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClientesTableFilterComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cpfCnpj => $composableBuilder(
    column: $table.cpfCnpj,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logradouro => $composableBuilder(
    column: $table.logradouro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get complemento => $composableBuilder(
    column: $table.complemento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get municipio => $composableBuilder(
    column: $table.municipio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uf => $composableBuilder(
    column: $table.uf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cep => $composableBuilder(
    column: $table.cep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> nfcesRefs(
    Expression<bool> Function($$NfcesTableFilterComposer f) f,
  ) {
    final $$NfcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableFilterComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cpfCnpj => $composableBuilder(
    column: $table.cpfCnpj,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logradouro => $composableBuilder(
    column: $table.logradouro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get complemento => $composableBuilder(
    column: $table.complemento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bairro => $composableBuilder(
    column: $table.bairro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get municipio => $composableBuilder(
    column: $table.municipio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uf => $composableBuilder(
    column: $table.uf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cep => $composableBuilder(
    column: $table.cep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get cpfCnpj =>
      $composableBuilder(column: $table.cpfCnpj, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get logradouro => $composableBuilder(
    column: $table.logradouro,
    builder: (column) => column,
  );

  GeneratedColumn<String> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<String> get complemento => $composableBuilder(
    column: $table.complemento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bairro =>
      $composableBuilder(column: $table.bairro, builder: (column) => column);

  GeneratedColumn<String> get municipio =>
      $composableBuilder(column: $table.municipio, builder: (column) => column);

  GeneratedColumn<String> get uf =>
      $composableBuilder(column: $table.uf, builder: (column) => column);

  GeneratedColumn<String> get cep =>
      $composableBuilder(column: $table.cep, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  Expression<T> nfcesRefs<T extends Object>(
    Expression<T> Function($$NfcesTableAnnotationComposer a) f,
  ) {
    final $$NfcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableAnnotationComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientesTable,
          Cliente,
          $$ClientesTableFilterComposer,
          $$ClientesTableOrderingComposer,
          $$ClientesTableAnnotationComposer,
          $$ClientesTableCreateCompanionBuilder,
          $$ClientesTableUpdateCompanionBuilder,
          (Cliente, $$ClientesTableReferences),
          Cliente,
          PrefetchHooks Function({bool nfcesRefs})
        > {
  $$ClientesTableTableManager(_$AppDatabase db, $ClientesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ClientesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ClientesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ClientesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> cpfCnpj = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> telefone = const Value.absent(),
                Value<String?> logradouro = const Value.absent(),
                Value<String?> numero = const Value.absent(),
                Value<String?> complemento = const Value.absent(),
                Value<String?> bairro = const Value.absent(),
                Value<String?> municipio = const Value.absent(),
                Value<String?> uf = const Value.absent(),
                Value<String?> cep = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => ClientesCompanion(
                id: id,
                nome: nome,
                cpfCnpj: cpfCnpj,
                email: email,
                telefone: telefone,
                logradouro: logradouro,
                numero: numero,
                complemento: complemento,
                bairro: bairro,
                municipio: municipio,
                uf: uf,
                cep: cep,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<String?> cpfCnpj = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> telefone = const Value.absent(),
                Value<String?> logradouro = const Value.absent(),
                Value<String?> numero = const Value.absent(),
                Value<String?> complemento = const Value.absent(),
                Value<String?> bairro = const Value.absent(),
                Value<String?> municipio = const Value.absent(),
                Value<String?> uf = const Value.absent(),
                Value<String?> cep = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => ClientesCompanion.insert(
                id: id,
                nome: nome,
                cpfCnpj: cpfCnpj,
                email: email,
                telefone: telefone,
                logradouro: logradouro,
                numero: numero,
                complemento: complemento,
                bairro: bairro,
                municipio: municipio,
                uf: uf,
                cep: cep,
                ativo: ativo,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ClientesTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({nfcesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (nfcesRefs) db.nfces],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (nfcesRefs)
                    await $_getPrefetchedData<Cliente, $ClientesTable, Nfce>(
                      currentTable: table,
                      referencedTable: $$ClientesTableReferences
                          ._nfcesRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ClientesTableReferences(
                                db,
                                table,
                                p0,
                              ).nfcesRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.clienteId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ClientesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientesTable,
      Cliente,
      $$ClientesTableFilterComposer,
      $$ClientesTableOrderingComposer,
      $$ClientesTableAnnotationComposer,
      $$ClientesTableCreateCompanionBuilder,
      $$ClientesTableUpdateCompanionBuilder,
      (Cliente, $$ClientesTableReferences),
      Cliente,
      PrefetchHooks Function({bool nfcesRefs})
    >;
typedef $$NfcesTableCreateCompanionBuilder =
    NfcesCompanion Function({
      Value<int> id,
      required int empresaId,
      required int numero,
      Value<int> serie,
      Value<String?> chaveAcesso,
      Value<String?> protocolo,
      required NfceStatus status,
      Value<String?> xmlEnvio,
      Value<String?> xmlRetorno,
      Value<String?> xmlCancelamento,
      required DateTime dataEmissao,
      Value<double> valorProdutos,
      Value<double> valorDesconto,
      Value<double> valorFrete,
      Value<double> valorOutros,
      Value<double> valorTotal,
      Value<double> valorTroco,
      Value<double> valorIcms,
      Value<double> valorPis,
      Value<double> valorCofins,
      Value<double> valorTotalTributos,
      Value<int?> clienteId,
      Value<String?> destCpfCnpj,
      Value<String?> destNome,
      Value<int> tipoEmissao,
      Value<int> ambiente,
      Value<String?> informacoesComplementares,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });
typedef $$NfcesTableUpdateCompanionBuilder =
    NfcesCompanion Function({
      Value<int> id,
      Value<int> empresaId,
      Value<int> numero,
      Value<int> serie,
      Value<String?> chaveAcesso,
      Value<String?> protocolo,
      Value<NfceStatus> status,
      Value<String?> xmlEnvio,
      Value<String?> xmlRetorno,
      Value<String?> xmlCancelamento,
      Value<DateTime> dataEmissao,
      Value<double> valorProdutos,
      Value<double> valorDesconto,
      Value<double> valorFrete,
      Value<double> valorOutros,
      Value<double> valorTotal,
      Value<double> valorTroco,
      Value<double> valorIcms,
      Value<double> valorPis,
      Value<double> valorCofins,
      Value<double> valorTotalTributos,
      Value<int?> clienteId,
      Value<String?> destCpfCnpj,
      Value<String?> destNome,
      Value<int> tipoEmissao,
      Value<int> ambiente,
      Value<String?> informacoesComplementares,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
    });

final class $$NfcesTableReferences
    extends BaseReferences<_$AppDatabase, $NfcesTable, Nfce> {
  $$NfcesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EmpresasTable _empresaIdTable(_$AppDatabase db) => db.empresas
      .createAlias($_aliasNameGenerator(db.nfces.empresaId, db.empresas.id));

  $$EmpresasTableProcessedTableManager get empresaId {
    final $_column = $_itemColumn<int>('empresa_id')!;

    final manager = $$EmpresasTableTableManager(
      $_db,
      $_db.empresas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_empresaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ClientesTable _clienteIdTable(_$AppDatabase db) => db.clientes
      .createAlias($_aliasNameGenerator(db.nfces.clienteId, db.clientes.id));

  $$ClientesTableProcessedTableManager? get clienteId {
    final $_column = $_itemColumn<int>('cliente_id');
    if ($_column == null) return null;
    final manager = $$ClientesTableTableManager(
      $_db,
      $_db.clientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ItensNfceTable, List<ItensNfceData>>
  _itensNfceRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.itensNfce,
    aliasName: $_aliasNameGenerator(db.nfces.id, db.itensNfce.nfceId),
  );

  $$ItensNfceTableProcessedTableManager get itensNfceRefs {
    final manager = $$ItensNfceTableTableManager(
      $_db,
      $_db.itensNfce,
    ).filter((f) => f.nfceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_itensNfceRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagamentosTable, List<Pagamento>>
  _pagamentosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pagamentos,
    aliasName: $_aliasNameGenerator(db.nfces.id, db.pagamentos.nfceId),
  );

  $$PagamentosTableProcessedTableManager get pagamentosRefs {
    final manager = $$PagamentosTableTableManager(
      $_db,
      $_db.pagamentos,
    ).filter((f) => f.nfceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagamentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EventosTable, List<Evento>> _eventosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.eventos,
    aliasName: $_aliasNameGenerator(db.nfces.id, db.eventos.nfceId),
  );

  $$EventosTableProcessedTableManager get eventosRefs {
    final manager = $$EventosTableTableManager(
      $_db,
      $_db.eventos,
    ).filter((f) => f.nfceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_eventosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NfcesTableFilterComposer extends Composer<_$AppDatabase, $NfcesTable> {
  $$NfcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serie => $composableBuilder(
    column: $table.serie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chaveAcesso => $composableBuilder(
    column: $table.chaveAcesso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get protocolo => $composableBuilder(
    column: $table.protocolo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<NfceStatus, NfceStatus, int> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get xmlEnvio => $composableBuilder(
    column: $table.xmlEnvio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get xmlRetorno => $composableBuilder(
    column: $table.xmlRetorno,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get xmlCancelamento => $composableBuilder(
    column: $table.xmlCancelamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataEmissao => $composableBuilder(
    column: $table.dataEmissao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorProdutos => $composableBuilder(
    column: $table.valorProdutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorDesconto => $composableBuilder(
    column: $table.valorDesconto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorFrete => $composableBuilder(
    column: $table.valorFrete,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorOutros => $composableBuilder(
    column: $table.valorOutros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorTroco => $composableBuilder(
    column: $table.valorTroco,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorIcms => $composableBuilder(
    column: $table.valorIcms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorPis => $composableBuilder(
    column: $table.valorPis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorCofins => $composableBuilder(
    column: $table.valorCofins,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorTotalTributos => $composableBuilder(
    column: $table.valorTotalTributos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destCpfCnpj => $composableBuilder(
    column: $table.destCpfCnpj,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destNome => $composableBuilder(
    column: $table.destNome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipoEmissao => $composableBuilder(
    column: $table.tipoEmissao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ambiente => $composableBuilder(
    column: $table.ambiente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get informacoesComplementares => $composableBuilder(
    column: $table.informacoesComplementares,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$EmpresasTableFilterComposer get empresaId {
    final $$EmpresasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.empresaId,
      referencedTable: $db.empresas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmpresasTableFilterComposer(
            $db: $db,
            $table: $db.empresas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> itensNfceRefs(
    Expression<bool> Function($$ItensNfceTableFilterComposer f) f,
  ) {
    final $$ItensNfceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensNfce,
      getReferencedColumn: (t) => t.nfceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensNfceTableFilterComposer(
            $db: $db,
            $table: $db.itensNfce,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagamentosRefs(
    Expression<bool> Function($$PagamentosTableFilterComposer f) f,
  ) {
    final $$PagamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.nfceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableFilterComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> eventosRefs(
    Expression<bool> Function($$EventosTableFilterComposer f) f,
  ) {
    final $$EventosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.eventos,
      getReferencedColumn: (t) => t.nfceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventosTableFilterComposer(
            $db: $db,
            $table: $db.eventos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NfcesTableOrderingComposer
    extends Composer<_$AppDatabase, $NfcesTable> {
  $$NfcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serie => $composableBuilder(
    column: $table.serie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chaveAcesso => $composableBuilder(
    column: $table.chaveAcesso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protocolo => $composableBuilder(
    column: $table.protocolo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get xmlEnvio => $composableBuilder(
    column: $table.xmlEnvio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get xmlRetorno => $composableBuilder(
    column: $table.xmlRetorno,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get xmlCancelamento => $composableBuilder(
    column: $table.xmlCancelamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataEmissao => $composableBuilder(
    column: $table.dataEmissao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorProdutos => $composableBuilder(
    column: $table.valorProdutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorDesconto => $composableBuilder(
    column: $table.valorDesconto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorFrete => $composableBuilder(
    column: $table.valorFrete,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorOutros => $composableBuilder(
    column: $table.valorOutros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorTroco => $composableBuilder(
    column: $table.valorTroco,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorIcms => $composableBuilder(
    column: $table.valorIcms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorPis => $composableBuilder(
    column: $table.valorPis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorCofins => $composableBuilder(
    column: $table.valorCofins,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorTotalTributos => $composableBuilder(
    column: $table.valorTotalTributos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destCpfCnpj => $composableBuilder(
    column: $table.destCpfCnpj,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destNome => $composableBuilder(
    column: $table.destNome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipoEmissao => $composableBuilder(
    column: $table.tipoEmissao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ambiente => $composableBuilder(
    column: $table.ambiente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get informacoesComplementares => $composableBuilder(
    column: $table.informacoesComplementares,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmpresasTableOrderingComposer get empresaId {
    final $$EmpresasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.empresaId,
      referencedTable: $db.empresas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmpresasTableOrderingComposer(
            $db: $db,
            $table: $db.empresas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NfcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NfcesTable> {
  $$NfcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<int> get serie =>
      $composableBuilder(column: $table.serie, builder: (column) => column);

  GeneratedColumn<String> get chaveAcesso => $composableBuilder(
    column: $table.chaveAcesso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get protocolo =>
      $composableBuilder(column: $table.protocolo, builder: (column) => column);

  GeneratedColumnWithTypeConverter<NfceStatus, int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get xmlEnvio =>
      $composableBuilder(column: $table.xmlEnvio, builder: (column) => column);

  GeneratedColumn<String> get xmlRetorno => $composableBuilder(
    column: $table.xmlRetorno,
    builder: (column) => column,
  );

  GeneratedColumn<String> get xmlCancelamento => $composableBuilder(
    column: $table.xmlCancelamento,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataEmissao => $composableBuilder(
    column: $table.dataEmissao,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorProdutos => $composableBuilder(
    column: $table.valorProdutos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorDesconto => $composableBuilder(
    column: $table.valorDesconto,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorFrete => $composableBuilder(
    column: $table.valorFrete,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorOutros => $composableBuilder(
    column: $table.valorOutros,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorTroco => $composableBuilder(
    column: $table.valorTroco,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorIcms =>
      $composableBuilder(column: $table.valorIcms, builder: (column) => column);

  GeneratedColumn<double> get valorPis =>
      $composableBuilder(column: $table.valorPis, builder: (column) => column);

  GeneratedColumn<double> get valorCofins => $composableBuilder(
    column: $table.valorCofins,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorTotalTributos => $composableBuilder(
    column: $table.valorTotalTributos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destCpfCnpj => $composableBuilder(
    column: $table.destCpfCnpj,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destNome =>
      $composableBuilder(column: $table.destNome, builder: (column) => column);

  GeneratedColumn<int> get tipoEmissao => $composableBuilder(
    column: $table.tipoEmissao,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ambiente =>
      $composableBuilder(column: $table.ambiente, builder: (column) => column);

  GeneratedColumn<String> get informacoesComplementares => $composableBuilder(
    column: $table.informacoesComplementares,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  $$EmpresasTableAnnotationComposer get empresaId {
    final $$EmpresasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.empresaId,
      referencedTable: $db.empresas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmpresasTableAnnotationComposer(
            $db: $db,
            $table: $db.empresas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> itensNfceRefs<T extends Object>(
    Expression<T> Function($$ItensNfceTableAnnotationComposer a) f,
  ) {
    final $$ItensNfceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensNfce,
      getReferencedColumn: (t) => t.nfceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensNfceTableAnnotationComposer(
            $db: $db,
            $table: $db.itensNfce,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagamentosRefs<T extends Object>(
    Expression<T> Function($$PagamentosTableAnnotationComposer a) f,
  ) {
    final $$PagamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.nfceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> eventosRefs<T extends Object>(
    Expression<T> Function($$EventosTableAnnotationComposer a) f,
  ) {
    final $$EventosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.eventos,
      getReferencedColumn: (t) => t.nfceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventosTableAnnotationComposer(
            $db: $db,
            $table: $db.eventos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NfcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NfcesTable,
          Nfce,
          $$NfcesTableFilterComposer,
          $$NfcesTableOrderingComposer,
          $$NfcesTableAnnotationComposer,
          $$NfcesTableCreateCompanionBuilder,
          $$NfcesTableUpdateCompanionBuilder,
          (Nfce, $$NfcesTableReferences),
          Nfce,
          PrefetchHooks Function({
            bool empresaId,
            bool clienteId,
            bool itensNfceRefs,
            bool pagamentosRefs,
            bool eventosRefs,
          })
        > {
  $$NfcesTableTableManager(_$AppDatabase db, $NfcesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$NfcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$NfcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$NfcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> empresaId = const Value.absent(),
                Value<int> numero = const Value.absent(),
                Value<int> serie = const Value.absent(),
                Value<String?> chaveAcesso = const Value.absent(),
                Value<String?> protocolo = const Value.absent(),
                Value<NfceStatus> status = const Value.absent(),
                Value<String?> xmlEnvio = const Value.absent(),
                Value<String?> xmlRetorno = const Value.absent(),
                Value<String?> xmlCancelamento = const Value.absent(),
                Value<DateTime> dataEmissao = const Value.absent(),
                Value<double> valorProdutos = const Value.absent(),
                Value<double> valorDesconto = const Value.absent(),
                Value<double> valorFrete = const Value.absent(),
                Value<double> valorOutros = const Value.absent(),
                Value<double> valorTotal = const Value.absent(),
                Value<double> valorTroco = const Value.absent(),
                Value<double> valorIcms = const Value.absent(),
                Value<double> valorPis = const Value.absent(),
                Value<double> valorCofins = const Value.absent(),
                Value<double> valorTotalTributos = const Value.absent(),
                Value<int?> clienteId = const Value.absent(),
                Value<String?> destCpfCnpj = const Value.absent(),
                Value<String?> destNome = const Value.absent(),
                Value<int> tipoEmissao = const Value.absent(),
                Value<int> ambiente = const Value.absent(),
                Value<String?> informacoesComplementares = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => NfcesCompanion(
                id: id,
                empresaId: empresaId,
                numero: numero,
                serie: serie,
                chaveAcesso: chaveAcesso,
                protocolo: protocolo,
                status: status,
                xmlEnvio: xmlEnvio,
                xmlRetorno: xmlRetorno,
                xmlCancelamento: xmlCancelamento,
                dataEmissao: dataEmissao,
                valorProdutos: valorProdutos,
                valorDesconto: valorDesconto,
                valorFrete: valorFrete,
                valorOutros: valorOutros,
                valorTotal: valorTotal,
                valorTroco: valorTroco,
                valorIcms: valorIcms,
                valorPis: valorPis,
                valorCofins: valorCofins,
                valorTotalTributos: valorTotalTributos,
                clienteId: clienteId,
                destCpfCnpj: destCpfCnpj,
                destNome: destNome,
                tipoEmissao: tipoEmissao,
                ambiente: ambiente,
                informacoesComplementares: informacoesComplementares,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int empresaId,
                required int numero,
                Value<int> serie = const Value.absent(),
                Value<String?> chaveAcesso = const Value.absent(),
                Value<String?> protocolo = const Value.absent(),
                required NfceStatus status,
                Value<String?> xmlEnvio = const Value.absent(),
                Value<String?> xmlRetorno = const Value.absent(),
                Value<String?> xmlCancelamento = const Value.absent(),
                required DateTime dataEmissao,
                Value<double> valorProdutos = const Value.absent(),
                Value<double> valorDesconto = const Value.absent(),
                Value<double> valorFrete = const Value.absent(),
                Value<double> valorOutros = const Value.absent(),
                Value<double> valorTotal = const Value.absent(),
                Value<double> valorTroco = const Value.absent(),
                Value<double> valorIcms = const Value.absent(),
                Value<double> valorPis = const Value.absent(),
                Value<double> valorCofins = const Value.absent(),
                Value<double> valorTotalTributos = const Value.absent(),
                Value<int?> clienteId = const Value.absent(),
                Value<String?> destCpfCnpj = const Value.absent(),
                Value<String?> destNome = const Value.absent(),
                Value<int> tipoEmissao = const Value.absent(),
                Value<int> ambiente = const Value.absent(),
                Value<String?> informacoesComplementares = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
              }) => NfcesCompanion.insert(
                id: id,
                empresaId: empresaId,
                numero: numero,
                serie: serie,
                chaveAcesso: chaveAcesso,
                protocolo: protocolo,
                status: status,
                xmlEnvio: xmlEnvio,
                xmlRetorno: xmlRetorno,
                xmlCancelamento: xmlCancelamento,
                dataEmissao: dataEmissao,
                valorProdutos: valorProdutos,
                valorDesconto: valorDesconto,
                valorFrete: valorFrete,
                valorOutros: valorOutros,
                valorTotal: valorTotal,
                valorTroco: valorTroco,
                valorIcms: valorIcms,
                valorPis: valorPis,
                valorCofins: valorCofins,
                valorTotalTributos: valorTotalTributos,
                clienteId: clienteId,
                destCpfCnpj: destCpfCnpj,
                destNome: destNome,
                tipoEmissao: tipoEmissao,
                ambiente: ambiente,
                informacoesComplementares: informacoesComplementares,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$NfcesTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            empresaId = false,
            clienteId = false,
            itensNfceRefs = false,
            pagamentosRefs = false,
            eventosRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (itensNfceRefs) db.itensNfce,
                if (pagamentosRefs) db.pagamentos,
                if (eventosRefs) db.eventos,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (empresaId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.empresaId,
                            referencedTable: $$NfcesTableReferences
                                ._empresaIdTable(db),
                            referencedColumn:
                                $$NfcesTableReferences._empresaIdTable(db).id,
                          )
                          as T;
                }
                if (clienteId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.clienteId,
                            referencedTable: $$NfcesTableReferences
                                ._clienteIdTable(db),
                            referencedColumn:
                                $$NfcesTableReferences._clienteIdTable(db).id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (itensNfceRefs)
                    await $_getPrefetchedData<Nfce, $NfcesTable, ItensNfceData>(
                      currentTable: table,
                      referencedTable: $$NfcesTableReferences
                          ._itensNfceRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$NfcesTableReferences(
                                db,
                                table,
                                p0,
                              ).itensNfceRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) =>
                              referencedItems.where((e) => e.nfceId == item.id),
                      typedResults: items,
                    ),
                  if (pagamentosRefs)
                    await $_getPrefetchedData<Nfce, $NfcesTable, Pagamento>(
                      currentTable: table,
                      referencedTable: $$NfcesTableReferences
                          ._pagamentosRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$NfcesTableReferences(
                                db,
                                table,
                                p0,
                              ).pagamentosRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) =>
                              referencedItems.where((e) => e.nfceId == item.id),
                      typedResults: items,
                    ),
                  if (eventosRefs)
                    await $_getPrefetchedData<Nfce, $NfcesTable, Evento>(
                      currentTable: table,
                      referencedTable: $$NfcesTableReferences._eventosRefsTable(
                        db,
                      ),
                      managerFromTypedResult:
                          (p0) =>
                              $$NfcesTableReferences(db, table, p0).eventosRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) =>
                              referencedItems.where((e) => e.nfceId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$NfcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NfcesTable,
      Nfce,
      $$NfcesTableFilterComposer,
      $$NfcesTableOrderingComposer,
      $$NfcesTableAnnotationComposer,
      $$NfcesTableCreateCompanionBuilder,
      $$NfcesTableUpdateCompanionBuilder,
      (Nfce, $$NfcesTableReferences),
      Nfce,
      PrefetchHooks Function({
        bool empresaId,
        bool clienteId,
        bool itensNfceRefs,
        bool pagamentosRefs,
        bool eventosRefs,
      })
    >;
typedef $$ItensNfceTableCreateCompanionBuilder =
    ItensNfceCompanion Function({
      Value<int> id,
      required int nfceId,
      required int produtoId,
      required int numeroItem,
      required String descricao,
      required String ncm,
      required String cfop,
      required String unidade,
      Value<String?> gtin,
      required double quantidade,
      required double valorUnitario,
      required double valorTotal,
      Value<double> valorDesconto,
      Value<int> icmsOrigem,
      required String icmsCst,
      Value<double> icmsBaseCalculo,
      Value<double> icmsAliquota,
      Value<double> icmsValor,
      required String pisCst,
      Value<double> pisBaseCalculo,
      Value<double> pisAliquota,
      Value<double> pisValor,
      required String cofinsCst,
      Value<double> cofinsBaseCalculo,
      Value<double> cofinsAliquota,
      Value<double> cofinsValor,
      Value<String?> informacoesAdicionais,
    });
typedef $$ItensNfceTableUpdateCompanionBuilder =
    ItensNfceCompanion Function({
      Value<int> id,
      Value<int> nfceId,
      Value<int> produtoId,
      Value<int> numeroItem,
      Value<String> descricao,
      Value<String> ncm,
      Value<String> cfop,
      Value<String> unidade,
      Value<String?> gtin,
      Value<double> quantidade,
      Value<double> valorUnitario,
      Value<double> valorTotal,
      Value<double> valorDesconto,
      Value<int> icmsOrigem,
      Value<String> icmsCst,
      Value<double> icmsBaseCalculo,
      Value<double> icmsAliquota,
      Value<double> icmsValor,
      Value<String> pisCst,
      Value<double> pisBaseCalculo,
      Value<double> pisAliquota,
      Value<double> pisValor,
      Value<String> cofinsCst,
      Value<double> cofinsBaseCalculo,
      Value<double> cofinsAliquota,
      Value<double> cofinsValor,
      Value<String?> informacoesAdicionais,
    });

final class $$ItensNfceTableReferences
    extends BaseReferences<_$AppDatabase, $ItensNfceTable, ItensNfceData> {
  $$ItensNfceTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $NfcesTable _nfceIdTable(_$AppDatabase db) => db.nfces.createAlias(
    $_aliasNameGenerator(db.itensNfce.nfceId, db.nfces.id),
  );

  $$NfcesTableProcessedTableManager get nfceId {
    final $_column = $_itemColumn<int>('nfce_id')!;

    final manager = $$NfcesTableTableManager(
      $_db,
      $_db.nfces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_nfceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProdutosTable _produtoIdTable(_$AppDatabase db) =>
      db.produtos.createAlias(
        $_aliasNameGenerator(db.itensNfce.produtoId, db.produtos.id),
      );

  $$ProdutosTableProcessedTableManager get produtoId {
    final $_column = $_itemColumn<int>('produto_id')!;

    final manager = $$ProdutosTableTableManager(
      $_db,
      $_db.produtos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produtoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItensNfceTableFilterComposer
    extends Composer<_$AppDatabase, $ItensNfceTable> {
  $$ItensNfceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numeroItem => $composableBuilder(
    column: $table.numeroItem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ncm => $composableBuilder(
    column: $table.ncm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cfop => $composableBuilder(
    column: $table.cfop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gtin => $composableBuilder(
    column: $table.gtin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorUnitario => $composableBuilder(
    column: $table.valorUnitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorDesconto => $composableBuilder(
    column: $table.valorDesconto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get icmsOrigem => $composableBuilder(
    column: $table.icmsOrigem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icmsCst => $composableBuilder(
    column: $table.icmsCst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get icmsBaseCalculo => $composableBuilder(
    column: $table.icmsBaseCalculo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get icmsAliquota => $composableBuilder(
    column: $table.icmsAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get icmsValor => $composableBuilder(
    column: $table.icmsValor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pisCst => $composableBuilder(
    column: $table.pisCst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pisBaseCalculo => $composableBuilder(
    column: $table.pisBaseCalculo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pisAliquota => $composableBuilder(
    column: $table.pisAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pisValor => $composableBuilder(
    column: $table.pisValor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cofinsCst => $composableBuilder(
    column: $table.cofinsCst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cofinsBaseCalculo => $composableBuilder(
    column: $table.cofinsBaseCalculo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cofinsAliquota => $composableBuilder(
    column: $table.cofinsAliquota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cofinsValor => $composableBuilder(
    column: $table.cofinsValor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get informacoesAdicionais => $composableBuilder(
    column: $table.informacoesAdicionais,
    builder: (column) => ColumnFilters(column),
  );

  $$NfcesTableFilterComposer get nfceId {
    final $$NfcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableFilterComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdutosTableFilterComposer get produtoId {
    final $$ProdutosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produtoId,
      referencedTable: $db.produtos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdutosTableFilterComposer(
            $db: $db,
            $table: $db.produtos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensNfceTableOrderingComposer
    extends Composer<_$AppDatabase, $ItensNfceTable> {
  $$ItensNfceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroItem => $composableBuilder(
    column: $table.numeroItem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ncm => $composableBuilder(
    column: $table.ncm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cfop => $composableBuilder(
    column: $table.cfop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gtin => $composableBuilder(
    column: $table.gtin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorUnitario => $composableBuilder(
    column: $table.valorUnitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorDesconto => $composableBuilder(
    column: $table.valorDesconto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get icmsOrigem => $composableBuilder(
    column: $table.icmsOrigem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icmsCst => $composableBuilder(
    column: $table.icmsCst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get icmsBaseCalculo => $composableBuilder(
    column: $table.icmsBaseCalculo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get icmsAliquota => $composableBuilder(
    column: $table.icmsAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get icmsValor => $composableBuilder(
    column: $table.icmsValor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pisCst => $composableBuilder(
    column: $table.pisCst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pisBaseCalculo => $composableBuilder(
    column: $table.pisBaseCalculo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pisAliquota => $composableBuilder(
    column: $table.pisAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pisValor => $composableBuilder(
    column: $table.pisValor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cofinsCst => $composableBuilder(
    column: $table.cofinsCst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cofinsBaseCalculo => $composableBuilder(
    column: $table.cofinsBaseCalculo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cofinsAliquota => $composableBuilder(
    column: $table.cofinsAliquota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cofinsValor => $composableBuilder(
    column: $table.cofinsValor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get informacoesAdicionais => $composableBuilder(
    column: $table.informacoesAdicionais,
    builder: (column) => ColumnOrderings(column),
  );

  $$NfcesTableOrderingComposer get nfceId {
    final $$NfcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableOrderingComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdutosTableOrderingComposer get produtoId {
    final $$ProdutosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produtoId,
      referencedTable: $db.produtos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdutosTableOrderingComposer(
            $db: $db,
            $table: $db.produtos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensNfceTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItensNfceTable> {
  $$ItensNfceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get numeroItem => $composableBuilder(
    column: $table.numeroItem,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get ncm =>
      $composableBuilder(column: $table.ncm, builder: (column) => column);

  GeneratedColumn<String> get cfop =>
      $composableBuilder(column: $table.cfop, builder: (column) => column);

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<String> get gtin =>
      $composableBuilder(column: $table.gtin, builder: (column) => column);

  GeneratedColumn<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorUnitario => $composableBuilder(
    column: $table.valorUnitario,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorTotal => $composableBuilder(
    column: $table.valorTotal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorDesconto => $composableBuilder(
    column: $table.valorDesconto,
    builder: (column) => column,
  );

  GeneratedColumn<int> get icmsOrigem => $composableBuilder(
    column: $table.icmsOrigem,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icmsCst =>
      $composableBuilder(column: $table.icmsCst, builder: (column) => column);

  GeneratedColumn<double> get icmsBaseCalculo => $composableBuilder(
    column: $table.icmsBaseCalculo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get icmsAliquota => $composableBuilder(
    column: $table.icmsAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<double> get icmsValor =>
      $composableBuilder(column: $table.icmsValor, builder: (column) => column);

  GeneratedColumn<String> get pisCst =>
      $composableBuilder(column: $table.pisCst, builder: (column) => column);

  GeneratedColumn<double> get pisBaseCalculo => $composableBuilder(
    column: $table.pisBaseCalculo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pisAliquota => $composableBuilder(
    column: $table.pisAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pisValor =>
      $composableBuilder(column: $table.pisValor, builder: (column) => column);

  GeneratedColumn<String> get cofinsCst =>
      $composableBuilder(column: $table.cofinsCst, builder: (column) => column);

  GeneratedColumn<double> get cofinsBaseCalculo => $composableBuilder(
    column: $table.cofinsBaseCalculo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cofinsAliquota => $composableBuilder(
    column: $table.cofinsAliquota,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cofinsValor => $composableBuilder(
    column: $table.cofinsValor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get informacoesAdicionais => $composableBuilder(
    column: $table.informacoesAdicionais,
    builder: (column) => column,
  );

  $$NfcesTableAnnotationComposer get nfceId {
    final $$NfcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableAnnotationComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdutosTableAnnotationComposer get produtoId {
    final $$ProdutosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produtoId,
      referencedTable: $db.produtos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdutosTableAnnotationComposer(
            $db: $db,
            $table: $db.produtos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensNfceTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItensNfceTable,
          ItensNfceData,
          $$ItensNfceTableFilterComposer,
          $$ItensNfceTableOrderingComposer,
          $$ItensNfceTableAnnotationComposer,
          $$ItensNfceTableCreateCompanionBuilder,
          $$ItensNfceTableUpdateCompanionBuilder,
          (ItensNfceData, $$ItensNfceTableReferences),
          ItensNfceData,
          PrefetchHooks Function({bool nfceId, bool produtoId})
        > {
  $$ItensNfceTableTableManager(_$AppDatabase db, $ItensNfceTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ItensNfceTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ItensNfceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ItensNfceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> nfceId = const Value.absent(),
                Value<int> produtoId = const Value.absent(),
                Value<int> numeroItem = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String> ncm = const Value.absent(),
                Value<String> cfop = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<String?> gtin = const Value.absent(),
                Value<double> quantidade = const Value.absent(),
                Value<double> valorUnitario = const Value.absent(),
                Value<double> valorTotal = const Value.absent(),
                Value<double> valorDesconto = const Value.absent(),
                Value<int> icmsOrigem = const Value.absent(),
                Value<String> icmsCst = const Value.absent(),
                Value<double> icmsBaseCalculo = const Value.absent(),
                Value<double> icmsAliquota = const Value.absent(),
                Value<double> icmsValor = const Value.absent(),
                Value<String> pisCst = const Value.absent(),
                Value<double> pisBaseCalculo = const Value.absent(),
                Value<double> pisAliquota = const Value.absent(),
                Value<double> pisValor = const Value.absent(),
                Value<String> cofinsCst = const Value.absent(),
                Value<double> cofinsBaseCalculo = const Value.absent(),
                Value<double> cofinsAliquota = const Value.absent(),
                Value<double> cofinsValor = const Value.absent(),
                Value<String?> informacoesAdicionais = const Value.absent(),
              }) => ItensNfceCompanion(
                id: id,
                nfceId: nfceId,
                produtoId: produtoId,
                numeroItem: numeroItem,
                descricao: descricao,
                ncm: ncm,
                cfop: cfop,
                unidade: unidade,
                gtin: gtin,
                quantidade: quantidade,
                valorUnitario: valorUnitario,
                valorTotal: valorTotal,
                valorDesconto: valorDesconto,
                icmsOrigem: icmsOrigem,
                icmsCst: icmsCst,
                icmsBaseCalculo: icmsBaseCalculo,
                icmsAliquota: icmsAliquota,
                icmsValor: icmsValor,
                pisCst: pisCst,
                pisBaseCalculo: pisBaseCalculo,
                pisAliquota: pisAliquota,
                pisValor: pisValor,
                cofinsCst: cofinsCst,
                cofinsBaseCalculo: cofinsBaseCalculo,
                cofinsAliquota: cofinsAliquota,
                cofinsValor: cofinsValor,
                informacoesAdicionais: informacoesAdicionais,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int nfceId,
                required int produtoId,
                required int numeroItem,
                required String descricao,
                required String ncm,
                required String cfop,
                required String unidade,
                Value<String?> gtin = const Value.absent(),
                required double quantidade,
                required double valorUnitario,
                required double valorTotal,
                Value<double> valorDesconto = const Value.absent(),
                Value<int> icmsOrigem = const Value.absent(),
                required String icmsCst,
                Value<double> icmsBaseCalculo = const Value.absent(),
                Value<double> icmsAliquota = const Value.absent(),
                Value<double> icmsValor = const Value.absent(),
                required String pisCst,
                Value<double> pisBaseCalculo = const Value.absent(),
                Value<double> pisAliquota = const Value.absent(),
                Value<double> pisValor = const Value.absent(),
                required String cofinsCst,
                Value<double> cofinsBaseCalculo = const Value.absent(),
                Value<double> cofinsAliquota = const Value.absent(),
                Value<double> cofinsValor = const Value.absent(),
                Value<String?> informacoesAdicionais = const Value.absent(),
              }) => ItensNfceCompanion.insert(
                id: id,
                nfceId: nfceId,
                produtoId: produtoId,
                numeroItem: numeroItem,
                descricao: descricao,
                ncm: ncm,
                cfop: cfop,
                unidade: unidade,
                gtin: gtin,
                quantidade: quantidade,
                valorUnitario: valorUnitario,
                valorTotal: valorTotal,
                valorDesconto: valorDesconto,
                icmsOrigem: icmsOrigem,
                icmsCst: icmsCst,
                icmsBaseCalculo: icmsBaseCalculo,
                icmsAliquota: icmsAliquota,
                icmsValor: icmsValor,
                pisCst: pisCst,
                pisBaseCalculo: pisBaseCalculo,
                pisAliquota: pisAliquota,
                pisValor: pisValor,
                cofinsCst: cofinsCst,
                cofinsBaseCalculo: cofinsBaseCalculo,
                cofinsAliquota: cofinsAliquota,
                cofinsValor: cofinsValor,
                informacoesAdicionais: informacoesAdicionais,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ItensNfceTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({nfceId = false, produtoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (nfceId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.nfceId,
                            referencedTable: $$ItensNfceTableReferences
                                ._nfceIdTable(db),
                            referencedColumn:
                                $$ItensNfceTableReferences._nfceIdTable(db).id,
                          )
                          as T;
                }
                if (produtoId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.produtoId,
                            referencedTable: $$ItensNfceTableReferences
                                ._produtoIdTable(db),
                            referencedColumn:
                                $$ItensNfceTableReferences
                                    ._produtoIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ItensNfceTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItensNfceTable,
      ItensNfceData,
      $$ItensNfceTableFilterComposer,
      $$ItensNfceTableOrderingComposer,
      $$ItensNfceTableAnnotationComposer,
      $$ItensNfceTableCreateCompanionBuilder,
      $$ItensNfceTableUpdateCompanionBuilder,
      (ItensNfceData, $$ItensNfceTableReferences),
      ItensNfceData,
      PrefetchHooks Function({bool nfceId, bool produtoId})
    >;
typedef $$PagamentosTableCreateCompanionBuilder =
    PagamentosCompanion Function({
      Value<int> id,
      required int nfceId,
      required String tipo,
      required double valor,
      Value<String?> cnpjOperadora,
      Value<String?> bandeira,
      Value<String?> autorizacao,
    });
typedef $$PagamentosTableUpdateCompanionBuilder =
    PagamentosCompanion Function({
      Value<int> id,
      Value<int> nfceId,
      Value<String> tipo,
      Value<double> valor,
      Value<String?> cnpjOperadora,
      Value<String?> bandeira,
      Value<String?> autorizacao,
    });

final class $$PagamentosTableReferences
    extends BaseReferences<_$AppDatabase, $PagamentosTable, Pagamento> {
  $$PagamentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $NfcesTable _nfceIdTable(_$AppDatabase db) => db.nfces.createAlias(
    $_aliasNameGenerator(db.pagamentos.nfceId, db.nfces.id),
  );

  $$NfcesTableProcessedTableManager get nfceId {
    final $_column = $_itemColumn<int>('nfce_id')!;

    final manager = $$NfcesTableTableManager(
      $_db,
      $_db.nfces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_nfceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PagamentosTableFilterComposer
    extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cnpjOperadora => $composableBuilder(
    column: $table.cnpjOperadora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bandeira => $composableBuilder(
    column: $table.bandeira,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autorizacao => $composableBuilder(
    column: $table.autorizacao,
    builder: (column) => ColumnFilters(column),
  );

  $$NfcesTableFilterComposer get nfceId {
    final $$NfcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableFilterComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableOrderingComposer
    extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cnpjOperadora => $composableBuilder(
    column: $table.cnpjOperadora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bandeira => $composableBuilder(
    column: $table.bandeira,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autorizacao => $composableBuilder(
    column: $table.autorizacao,
    builder: (column) => ColumnOrderings(column),
  );

  $$NfcesTableOrderingComposer get nfceId {
    final $$NfcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableOrderingComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<String> get cnpjOperadora => $composableBuilder(
    column: $table.cnpjOperadora,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bandeira =>
      $composableBuilder(column: $table.bandeira, builder: (column) => column);

  GeneratedColumn<String> get autorizacao => $composableBuilder(
    column: $table.autorizacao,
    builder: (column) => column,
  );

  $$NfcesTableAnnotationComposer get nfceId {
    final $$NfcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableAnnotationComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PagamentosTable,
          Pagamento,
          $$PagamentosTableFilterComposer,
          $$PagamentosTableOrderingComposer,
          $$PagamentosTableAnnotationComposer,
          $$PagamentosTableCreateCompanionBuilder,
          $$PagamentosTableUpdateCompanionBuilder,
          (Pagamento, $$PagamentosTableReferences),
          Pagamento,
          PrefetchHooks Function({bool nfceId})
        > {
  $$PagamentosTableTableManager(_$AppDatabase db, $PagamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$PagamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$PagamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$PagamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> nfceId = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<String?> cnpjOperadora = const Value.absent(),
                Value<String?> bandeira = const Value.absent(),
                Value<String?> autorizacao = const Value.absent(),
              }) => PagamentosCompanion(
                id: id,
                nfceId: nfceId,
                tipo: tipo,
                valor: valor,
                cnpjOperadora: cnpjOperadora,
                bandeira: bandeira,
                autorizacao: autorizacao,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int nfceId,
                required String tipo,
                required double valor,
                Value<String?> cnpjOperadora = const Value.absent(),
                Value<String?> bandeira = const Value.absent(),
                Value<String?> autorizacao = const Value.absent(),
              }) => PagamentosCompanion.insert(
                id: id,
                nfceId: nfceId,
                tipo: tipo,
                valor: valor,
                cnpjOperadora: cnpjOperadora,
                bandeira: bandeira,
                autorizacao: autorizacao,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$PagamentosTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({nfceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (nfceId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.nfceId,
                            referencedTable: $$PagamentosTableReferences
                                ._nfceIdTable(db),
                            referencedColumn:
                                $$PagamentosTableReferences._nfceIdTable(db).id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PagamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PagamentosTable,
      Pagamento,
      $$PagamentosTableFilterComposer,
      $$PagamentosTableOrderingComposer,
      $$PagamentosTableAnnotationComposer,
      $$PagamentosTableCreateCompanionBuilder,
      $$PagamentosTableUpdateCompanionBuilder,
      (Pagamento, $$PagamentosTableReferences),
      Pagamento,
      PrefetchHooks Function({bool nfceId})
    >;
typedef $$EventosTableCreateCompanionBuilder =
    EventosCompanion Function({
      Value<int> id,
      Value<int?> nfceId,
      required String tipo,
      Value<String?> chaveAcesso,
      Value<String?> protocolo,
      Value<int> sequencia,
      Value<String?> justificativa,
      Value<String?> xmlEnvio,
      Value<String?> xmlRetorno,
      Value<int?> codigoStatus,
      Value<String?> motivoStatus,
      Value<DateTime> dataEvento,
      Value<int?> numeroInicial,
      Value<int?> numeroFinal,
      Value<int?> serie,
    });
typedef $$EventosTableUpdateCompanionBuilder =
    EventosCompanion Function({
      Value<int> id,
      Value<int?> nfceId,
      Value<String> tipo,
      Value<String?> chaveAcesso,
      Value<String?> protocolo,
      Value<int> sequencia,
      Value<String?> justificativa,
      Value<String?> xmlEnvio,
      Value<String?> xmlRetorno,
      Value<int?> codigoStatus,
      Value<String?> motivoStatus,
      Value<DateTime> dataEvento,
      Value<int?> numeroInicial,
      Value<int?> numeroFinal,
      Value<int?> serie,
    });

final class $$EventosTableReferences
    extends BaseReferences<_$AppDatabase, $EventosTable, Evento> {
  $$EventosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $NfcesTable _nfceIdTable(_$AppDatabase db) => db.nfces.createAlias(
    $_aliasNameGenerator(db.eventos.nfceId, db.nfces.id),
  );

  $$NfcesTableProcessedTableManager? get nfceId {
    final $_column = $_itemColumn<int>('nfce_id');
    if ($_column == null) return null;
    final manager = $$NfcesTableTableManager(
      $_db,
      $_db.nfces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_nfceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EventosTableFilterComposer
    extends Composer<_$AppDatabase, $EventosTable> {
  $$EventosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chaveAcesso => $composableBuilder(
    column: $table.chaveAcesso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get protocolo => $composableBuilder(
    column: $table.protocolo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequencia => $composableBuilder(
    column: $table.sequencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get justificativa => $composableBuilder(
    column: $table.justificativa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get xmlEnvio => $composableBuilder(
    column: $table.xmlEnvio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get xmlRetorno => $composableBuilder(
    column: $table.xmlRetorno,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get codigoStatus => $composableBuilder(
    column: $table.codigoStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivoStatus => $composableBuilder(
    column: $table.motivoStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataEvento => $composableBuilder(
    column: $table.dataEvento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numeroInicial => $composableBuilder(
    column: $table.numeroInicial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numeroFinal => $composableBuilder(
    column: $table.numeroFinal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serie => $composableBuilder(
    column: $table.serie,
    builder: (column) => ColumnFilters(column),
  );

  $$NfcesTableFilterComposer get nfceId {
    final $$NfcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableFilterComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EventosTableOrderingComposer
    extends Composer<_$AppDatabase, $EventosTable> {
  $$EventosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chaveAcesso => $composableBuilder(
    column: $table.chaveAcesso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protocolo => $composableBuilder(
    column: $table.protocolo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequencia => $composableBuilder(
    column: $table.sequencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get justificativa => $composableBuilder(
    column: $table.justificativa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get xmlEnvio => $composableBuilder(
    column: $table.xmlEnvio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get xmlRetorno => $composableBuilder(
    column: $table.xmlRetorno,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get codigoStatus => $composableBuilder(
    column: $table.codigoStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivoStatus => $composableBuilder(
    column: $table.motivoStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataEvento => $composableBuilder(
    column: $table.dataEvento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroInicial => $composableBuilder(
    column: $table.numeroInicial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroFinal => $composableBuilder(
    column: $table.numeroFinal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serie => $composableBuilder(
    column: $table.serie,
    builder: (column) => ColumnOrderings(column),
  );

  $$NfcesTableOrderingComposer get nfceId {
    final $$NfcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableOrderingComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EventosTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventosTable> {
  $$EventosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get chaveAcesso => $composableBuilder(
    column: $table.chaveAcesso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get protocolo =>
      $composableBuilder(column: $table.protocolo, builder: (column) => column);

  GeneratedColumn<int> get sequencia =>
      $composableBuilder(column: $table.sequencia, builder: (column) => column);

  GeneratedColumn<String> get justificativa => $composableBuilder(
    column: $table.justificativa,
    builder: (column) => column,
  );

  GeneratedColumn<String> get xmlEnvio =>
      $composableBuilder(column: $table.xmlEnvio, builder: (column) => column);

  GeneratedColumn<String> get xmlRetorno => $composableBuilder(
    column: $table.xmlRetorno,
    builder: (column) => column,
  );

  GeneratedColumn<int> get codigoStatus => $composableBuilder(
    column: $table.codigoStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivoStatus => $composableBuilder(
    column: $table.motivoStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataEvento => $composableBuilder(
    column: $table.dataEvento,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numeroInicial => $composableBuilder(
    column: $table.numeroInicial,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numeroFinal => $composableBuilder(
    column: $table.numeroFinal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serie =>
      $composableBuilder(column: $table.serie, builder: (column) => column);

  $$NfcesTableAnnotationComposer get nfceId {
    final $$NfcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.nfceId,
      referencedTable: $db.nfces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NfcesTableAnnotationComposer(
            $db: $db,
            $table: $db.nfces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EventosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventosTable,
          Evento,
          $$EventosTableFilterComposer,
          $$EventosTableOrderingComposer,
          $$EventosTableAnnotationComposer,
          $$EventosTableCreateCompanionBuilder,
          $$EventosTableUpdateCompanionBuilder,
          (Evento, $$EventosTableReferences),
          Evento,
          PrefetchHooks Function({bool nfceId})
        > {
  $$EventosTableTableManager(_$AppDatabase db, $EventosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$EventosTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$EventosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$EventosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> nfceId = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String?> chaveAcesso = const Value.absent(),
                Value<String?> protocolo = const Value.absent(),
                Value<int> sequencia = const Value.absent(),
                Value<String?> justificativa = const Value.absent(),
                Value<String?> xmlEnvio = const Value.absent(),
                Value<String?> xmlRetorno = const Value.absent(),
                Value<int?> codigoStatus = const Value.absent(),
                Value<String?> motivoStatus = const Value.absent(),
                Value<DateTime> dataEvento = const Value.absent(),
                Value<int?> numeroInicial = const Value.absent(),
                Value<int?> numeroFinal = const Value.absent(),
                Value<int?> serie = const Value.absent(),
              }) => EventosCompanion(
                id: id,
                nfceId: nfceId,
                tipo: tipo,
                chaveAcesso: chaveAcesso,
                protocolo: protocolo,
                sequencia: sequencia,
                justificativa: justificativa,
                xmlEnvio: xmlEnvio,
                xmlRetorno: xmlRetorno,
                codigoStatus: codigoStatus,
                motivoStatus: motivoStatus,
                dataEvento: dataEvento,
                numeroInicial: numeroInicial,
                numeroFinal: numeroFinal,
                serie: serie,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> nfceId = const Value.absent(),
                required String tipo,
                Value<String?> chaveAcesso = const Value.absent(),
                Value<String?> protocolo = const Value.absent(),
                Value<int> sequencia = const Value.absent(),
                Value<String?> justificativa = const Value.absent(),
                Value<String?> xmlEnvio = const Value.absent(),
                Value<String?> xmlRetorno = const Value.absent(),
                Value<int?> codigoStatus = const Value.absent(),
                Value<String?> motivoStatus = const Value.absent(),
                Value<DateTime> dataEvento = const Value.absent(),
                Value<int?> numeroInicial = const Value.absent(),
                Value<int?> numeroFinal = const Value.absent(),
                Value<int?> serie = const Value.absent(),
              }) => EventosCompanion.insert(
                id: id,
                nfceId: nfceId,
                tipo: tipo,
                chaveAcesso: chaveAcesso,
                protocolo: protocolo,
                sequencia: sequencia,
                justificativa: justificativa,
                xmlEnvio: xmlEnvio,
                xmlRetorno: xmlRetorno,
                codigoStatus: codigoStatus,
                motivoStatus: motivoStatus,
                dataEvento: dataEvento,
                numeroInicial: numeroInicial,
                numeroFinal: numeroFinal,
                serie: serie,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$EventosTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({nfceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (nfceId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.nfceId,
                            referencedTable: $$EventosTableReferences
                                ._nfceIdTable(db),
                            referencedColumn:
                                $$EventosTableReferences._nfceIdTable(db).id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EventosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventosTable,
      Evento,
      $$EventosTableFilterComposer,
      $$EventosTableOrderingComposer,
      $$EventosTableAnnotationComposer,
      $$EventosTableCreateCompanionBuilder,
      $$EventosTableUpdateCompanionBuilder,
      (Evento, $$EventosTableReferences),
      Evento,
      PrefetchHooks Function({bool nfceId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EmpresasTableTableManager get empresas =>
      $$EmpresasTableTableManager(_db, _db.empresas);
  $$GruposTributacaoTableTableManager get gruposTributacao =>
      $$GruposTributacaoTableTableManager(_db, _db.gruposTributacao);
  $$ProdutosTableTableManager get produtos =>
      $$ProdutosTableTableManager(_db, _db.produtos);
  $$ClientesTableTableManager get clientes =>
      $$ClientesTableTableManager(_db, _db.clientes);
  $$NfcesTableTableManager get nfces =>
      $$NfcesTableTableManager(_db, _db.nfces);
  $$ItensNfceTableTableManager get itensNfce =>
      $$ItensNfceTableTableManager(_db, _db.itensNfce);
  $$PagamentosTableTableManager get pagamentos =>
      $$PagamentosTableTableManager(_db, _db.pagamentos);
  $$EventosTableTableManager get eventos =>
      $$EventosTableTableManager(_db, _db.eventos);
}
