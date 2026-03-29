import 'dart:io';

import 'package:drift/drift.dart' hide Column;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/certificate/certificate_service.dart';
import '../../core/services/cnpj_service.dart';
import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class EmpresaFormScreen extends ConsumerStatefulWidget {
  final int? empresaId;

  const EmpresaFormScreen({super.key, this.empresaId});

  @override
  ConsumerState<EmpresaFormScreen> createState() => _EmpresaFormScreenState();
}

class _EmpresaFormScreenState extends ConsumerState<EmpresaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cnpjController = TextEditingController();
  final _razaoSocialController = TextEditingController();
  final _nomeFantasiaController = TextEditingController();
  final _ieController = TextEditingController();
  final _imController = TextEditingController();
  final _logradouroController = TextEditingController();
  final _numeroController = TextEditingController();
  final _complementoController = TextEditingController();
  final _bairroController = TextEditingController();
  final _codMunicipioController = TextEditingController();
  final _municipioController = TextEditingController();
  final _cepController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _cscController = TextEditingController();
  final _cscIdController = TextEditingController();
  final _senhaController = TextEditingController();

  String _uf = 'SP';
  int _crt = 1;
  int _ambiente = 2;
  int _serie = 1;
  int _proximoNumero = 1;
  Uint8List? _certificadoBytes;
  String? _certificadoPath;
  DateTime? _certificadoValidade;
  bool _isLoading = false;

  bool get isEditing => widget.empresaId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _loadEmpresa();
    }
  }

  Future<void> _loadEmpresa() async {
    final db = ref.read(databaseProvider);
    final empresa = await db.getEmpresa(widget.empresaId!);
    setState(() {
      _cnpjController.text = empresa.cnpj;
      _razaoSocialController.text = empresa.razaoSocial;
      _nomeFantasiaController.text = empresa.nomeFantasia ?? '';
      _ieController.text = empresa.inscricaoEstadual ?? '';
      _imController.text = empresa.inscricaoMunicipal ?? '';
      _logradouroController.text = empresa.logradouro ?? '';
      _numeroController.text = empresa.numero ?? '';
      _complementoController.text = empresa.complemento ?? '';
      _bairroController.text = empresa.bairro ?? '';
      _codMunicipioController.text = empresa.codigoMunicipio ?? '';
      _municipioController.text = empresa.municipio ?? '';
      _cepController.text = empresa.cep ?? '';
      _telefoneController.text = empresa.telefone ?? '';
      _cscController.text = empresa.csc ?? '';
      _cscIdController.text = empresa.cscId ?? '';
      _uf = empresa.uf;
      _crt = empresa.crt;
      _ambiente = empresa.ambiente;
      _serie = empresa.serie;
      _proximoNumero = empresa.proximoNumero;
      _certificadoBytes = empresa.certificadoBytes;
      _certificadoPath = empresa.certificadoPath;
      _senhaController.text = empresa.certificadoSenha ?? '';
    });

    // Extrair validade direto do certificado (não do banco)
    if (_certificadoBytes != null && _senhaController.text.isNotEmpty) {
      try {
        final certService = CertificateService();
        await certService.loadPfx(_certificadoBytes!, _senhaController.text);
        if (mounted) {
          setState(() => _certificadoValidade = certService.validade);
        }
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _cnpjController.dispose();
    _razaoSocialController.dispose();
    _nomeFantasiaController.dispose();
    _ieController.dispose();
    _imController.dispose();
    _logradouroController.dispose();
    _numeroController.dispose();
    _complementoController.dispose();
    _bairroController.dispose();
    _codMunicipioController.dispose();
    _municipioController.dispose();
    _cepController.dispose();
    _telefoneController.dispose();
    _cscController.dispose();
    _cscIdController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Empresa' : 'Nova Empresa'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Certificado Digital
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Certificado Digital A1',
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    _certificadoPath != null
                                        ? 'Arquivo: ${_certificadoPath!.split(Platform.pathSeparator).last}'
                                        : 'Nenhum certificado selecionado',
                                  ),
                                ),
                                ElevatedButton.icon(
                                  onPressed: _selecionarCertificado,
                                  icon: const Icon(Icons.upload_file),
                                  label: const Text('Selecionar PFX'),
                                ),
                              ],
                            ),
                            if (_certificadoValidade != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                'Validade: ${_certificadoValidade!.day}/${_certificadoValidade!.month}/${_certificadoValidade!.year}',
                                style: TextStyle(
                                  color: _certificadoValidade!.isAfter(DateTime.now())
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ],
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _senhaController,
                                    decoration: const InputDecoration(labelText: 'Senha do Certificado'),
                                    obscureText: true,
                                  ),
                                ),
                                if (_certificadoBytes != null) ...[
                                  const SizedBox(width: 8),
                                  ElevatedButton.icon(
                                    onPressed: _senhaController.text.isNotEmpty
                                        ? () => _extrairDadosCertificado(_certificadoBytes!, _senhaController.text)
                                        : null,
                                    icon: const Icon(Icons.person_search),
                                    label: const Text('Extrair Dados'),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Dados da Empresa
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dados da Empresa',
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _cnpjController,
                              decoration: const InputDecoration(labelText: 'CNPJ *'),
                              keyboardType: TextInputType.number,
                              maxLength: 14,
                              validator: (v) =>
                                  v == null || v.length != 14 ? 'CNPJ inválido' : null,
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _razaoSocialController,
                              decoration: const InputDecoration(labelText: 'Razão Social *'),
                              validator: (v) =>
                                  v == null || v.isEmpty ? 'Campo obrigatório' : null,
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _nomeFantasiaController,
                              decoration: const InputDecoration(labelText: 'Nome Fantasia'),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _ieController,
                                    decoration: const InputDecoration(labelText: 'Inscrição Estadual'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _imController,
                                    decoration: const InputDecoration(labelText: 'Inscrição Municipal'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<int>(
                              value: _crt,
                              decoration: const InputDecoration(labelText: 'Regime Tributário (CRT)'),
                              items: const [
                                DropdownMenuItem(value: 1, child: Text('1 - Simples Nacional')),
                                DropdownMenuItem(value: 2, child: Text('2 - Simples Nacional Excesso')),
                                DropdownMenuItem(value: 3, child: Text('3 - Regime Normal')),
                              ],
                              onChanged: (v) => setState(() => _crt = v!),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Endereço
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Endereço', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: TextFormField(
                                    controller: _logradouroController,
                                    decoration: const InputDecoration(labelText: 'Logradouro'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _numeroController,
                                    decoration: const InputDecoration(labelText: 'Número'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _complementoController,
                                    decoration: const InputDecoration(labelText: 'Complemento'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _bairroController,
                                    decoration: const InputDecoration(labelText: 'Bairro'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _codMunicipioController,
                                    decoration: const InputDecoration(labelText: 'Cód. Município IBGE'),
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _municipioController,
                                    decoration: const InputDecoration(labelText: 'Município'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: DropdownButtonFormField<String>(
                                    value: _uf,
                                    decoration: const InputDecoration(labelText: 'UF'),
                                    items: ['AC','AL','AM','AP','BA','CE','DF','ES','GO','MA','MG','MS','MT',
                                            'PA','PB','PE','PI','PR','RJ','RN','RO','RR','RS','SC','SE','SP','TO']
                                        .map((uf) => DropdownMenuItem(value: uf, child: Text(uf)))
                                        .toList(),
                                    onChanged: (v) => setState(() => _uf = v!),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _cepController,
                                    decoration: const InputDecoration(labelText: 'CEP'),
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _telefoneController,
                                    decoration: const InputDecoration(labelText: 'Telefone'),
                                    keyboardType: TextInputType.phone,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Configurações NFCe
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Configurações NFCe',
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<int>(
                              value: _ambiente,
                              decoration: const InputDecoration(labelText: 'Ambiente'),
                              items: const [
                                DropdownMenuItem(value: 1, child: Text('1 - Produção')),
                                DropdownMenuItem(value: 2, child: Text('2 - Homologação')),
                              ],
                              onChanged: (v) => setState(() => _ambiente = v!),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _cscController,
                                    decoration: const InputDecoration(labelText: 'CSC (Código Segurança)'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _cscIdController,
                                    decoration: const InputDecoration(labelText: 'ID do CSC'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    initialValue: '$_serie',
                                    decoration: const InputDecoration(labelText: 'Série'),
                                    keyboardType: TextInputType.number,
                                    onChanged: (v) => _serie = int.tryParse(v) ?? 1,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    initialValue: '$_proximoNumero',
                                    decoration: const InputDecoration(labelText: 'Próximo Número'),
                                    keyboardType: TextInputType.number,
                                    onChanged: (v) => _proximoNumero = int.tryParse(v) ?? 1,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    FilledButton.icon(
                      onPressed: _salvar,
                      icon: const Icon(Icons.save),
                      label: Text(isEditing ? 'Salvar Alterações' : 'Cadastrar Empresa'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Future<void> _selecionarCertificado() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pfx', 'p12'],
    );
    if (result == null || result.files.isEmpty) return;

    final file = File(result.files.single.path!);
    final bytes = await file.readAsBytes();

    setState(() {
      _certificadoBytes = bytes;
      _certificadoPath = result.files.single.path;
    });

    // Se a senha já estiver preenchida, extrai os dados automaticamente
    if (_senhaController.text.isNotEmpty) {
      await _extrairDadosCertificado(bytes, _senhaController.text);
    } else {
      // Pede a senha ao usuário
      if (mounted) {
        final senha = await _pedirSenha();
        if (senha != null && senha.isNotEmpty) {
          _senhaController.text = senha;
          await _extrairDadosCertificado(bytes, senha);
        }
      }
    }
  }

  Future<void> _extrairDadosCertificado(Uint8List bytes, String senha) async {
    setState(() => _isLoading = true);
    try {
      // 1. Extrair CNPJ do certificado
      final certService = CertificateService();
      final info = await certService.loadPfx(bytes, senha);

      String cnpj = info.cnpj;

      // Fallback: extrair CNPJ do nome do arquivo PFX
      if (cnpj.isEmpty && _certificadoPath != null) {
        final nomeArquivo = _certificadoPath!.split(Platform.pathSeparator).last;
        final match = RegExp(r'(\d{14})').firstMatch(nomeArquivo);
        if (match != null) cnpj = match.group(1)!;
      }

      setState(() {
        _certificadoValidade = info.validade;
      });

      if (cnpj.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Não foi possível extrair o CNPJ do certificado.'),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      // 2. Consultar dados reais da empresa via BrasilAPI
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Consultando dados da empresa na Receita Federal...')),
        );
      }

      final dados = await CnpjService.consultar(cnpj);

      if (dados != null) {
        setState(() {
          _cnpjController.text = dados.cnpj.replaceAll(RegExp(r'[^\d]'), '');
          if (dados.razaoSocial.isNotEmpty) {
            _razaoSocialController.text = dados.razaoSocial;
          }
          if (dados.nomeFantasia.isNotEmpty) {
            _nomeFantasiaController.text = dados.nomeFantasia;
          } else if (dados.razaoSocial.isNotEmpty) {
            _nomeFantasiaController.text = dados.razaoSocial;
          }
          if (dados.logradouro.isNotEmpty) {
            _logradouroController.text = dados.logradouro;
          }
          if (dados.numero.isNotEmpty) {
            _numeroController.text = dados.numero;
          }
          if (dados.complemento.isNotEmpty) {
            _complementoController.text = dados.complemento;
          }
          if (dados.bairro.isNotEmpty) {
            _bairroController.text = dados.bairro;
          }
          if (dados.municipio.isNotEmpty) {
            _municipioController.text = dados.municipio;
          }
          if (dados.codigoMunicipio > 0) {
            _codMunicipioController.text = dados.codigoMunicipio.toString();
          }
          if (dados.uf.isNotEmpty) {
            _uf = dados.uf.toUpperCase();
          }
          if (dados.cep.isNotEmpty) {
            _cepController.text = dados.cep;
          }
          if (dados.telefone.isNotEmpty) {
            _telefoneController.text = dados.telefone;
          }
          // Se porte = ME (1) ou natureza jurídica indica simples, CRT = 1
          if (dados.porteEmpresa == 1 || dados.porteEmpresa == 3) {
            _crt = 1; // Simples Nacional
          }
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Dados da empresa preenchidos automaticamente!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        // API falhou — preencher o que temos do certificado
        setState(() {
          _cnpjController.text = cnpj;
          if (info.razaoSocial.isNotEmpty) {
            final partes = info.razaoSocial.split(':');
            _razaoSocialController.text = partes.first.trim();
            if (_nomeFantasiaController.text.isEmpty) {
              _nomeFantasiaController.text = partes.first.trim();
            }
          }
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('CNPJ preenchido. Não foi possível consultar a Receita (sem internet?). Preencha os demais campos manualmente.'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao ler certificado: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<String?> _pedirSenha() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Senha do Certificado'),
        content: TextField(
          controller: controller,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Digite a senha do certificado'),
          autofocus: true,
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, controller.text), child: const Text('OK')),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final db = ref.read(databaseProvider);
      final companion = EmpresasCompanion(
        id: isEditing ? Value(widget.empresaId!) : const Value.absent(),
        cnpj: Value(_cnpjController.text.replaceAll(RegExp(r'[^\d]'), '')),
        razaoSocial: Value(_razaoSocialController.text),
        nomeFantasia: Value(_nomeFantasiaController.text.isEmpty ? null : _nomeFantasiaController.text),
        inscricaoEstadual: Value(_ieController.text.isEmpty ? null : _ieController.text),
        inscricaoMunicipal: Value(_imController.text.isEmpty ? null : _imController.text),
        crt: Value(_crt),
        logradouro: Value(_logradouroController.text.isEmpty ? null : _logradouroController.text),
        numero: Value(_numeroController.text.isEmpty ? null : _numeroController.text),
        complemento: Value(_complementoController.text.isEmpty ? null : _complementoController.text),
        bairro: Value(_bairroController.text.isEmpty ? null : _bairroController.text),
        codigoMunicipio: Value(_codMunicipioController.text.isEmpty ? null : _codMunicipioController.text),
        municipio: Value(_municipioController.text.isEmpty ? null : _municipioController.text),
        uf: Value(_uf),
        cep: Value(_cepController.text.isEmpty ? null : _cepController.text),
        telefone: Value(_telefoneController.text.isEmpty ? null : _telefoneController.text),
        csc: Value(_cscController.text.isEmpty ? null : _cscController.text),
        cscId: Value(_cscIdController.text.isEmpty ? null : _cscIdController.text),
        ambiente: Value(_ambiente),
        serie: Value(_serie),
        proximoNumero: Value(_proximoNumero),
        certificadoPath: Value(_certificadoPath),
        certificadoBytes: Value(_certificadoBytes),
        certificadoSenha: Value(_senhaController.text.isEmpty ? null : _senhaController.text),
        certificadoValidade: Value(_certificadoValidade),
        ativo: const Value(true),
        atualizadoEm: Value(DateTime.now()),
      );

      if (isEditing) {
        await db.updateEmpresa(companion);
      } else {
        await db.insertEmpresa(companion);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isEditing ? 'Empresa atualizada!' : 'Empresa cadastrada!')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }
}
