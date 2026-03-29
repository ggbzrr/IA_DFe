# Certificados Digitais ICP-Brasil: IE e IM

## Resumo Executivo

**A Inscrição Estadual (IE) e a Inscrição Municipal (IM) NÃO estão presentes nos certificados digitais A1 ICP-Brasil (e-CNPJ/e-CPF).** Essas informações são de competência estadual/municipal e não fazem parte do padrão ICP-Brasil.

## OIDs Disponíveis em Certificados e-CNPJ

Os certificados digitais ICP-Brasil utilizam o campo `SubjectAlternativeName` com OIDs específicos:

| OID | Nome | Descrição |
|-----|------|-----------|
| `2.16.76.1.3.1` | dados-pf | Data nascimento, CPF, PIS, RG (pessoa física) |
| `2.16.76.1.3.2` | nome-pj | Nome do responsável pelo certificado PJ |
| `2.16.76.1.3.3` | **cnpj** | CNPJ da pessoa jurídica (14 dígitos) |
| `2.16.76.1.3.4` | dados-pj | Data nascimento e CPF do responsável pelo certificado |
| `2.16.76.1.3.5` | titulo-eleitor | Título de eleitor (zona, seção, município) |
| `2.16.76.1.3.6` | cei-pf | CEI pessoa física |
| `2.16.76.1.3.7` | cei-pj | CEI pessoa jurídica (INSS) |
| `2.16.76.1.3.8` | nome-cnpj | Razão social na Receita Federal |
| `2.16.76.1.3.9` | ric | Registro de Identidade Civil |
| `2.16.76.1.3.10` | cf-e-sat | Dados para certificados CF-e SAT |

**Referência:** DOC-ICP-04.01 - Atribuição de OID na ICP-Brasil

## Campos NÃO Disponíveis no Certificado

- ❌ Inscrição Estadual (IE)
- ❌ Inscrição Municipal (IM)
- ❌ CNAE
- ❌ Endereço completo
- ❌ Regime tributário
- ❌ Situação cadastral

## Alternativas para Obter IE

### 1. APIs Gratuitas

#### BrasilAPI
- **URL:** `https://brasilapi.com.br/api/cnpj/v1/{cnpj}`
- **Limitação:** Não retorna IE
- **Retorna:** Razão social, endereço, CNAE, situação cadastral, sócios

#### Exemplo de uso:
```dart
final response = await http.get(
  Uri.parse('https://brasilapi.com.br/api/cnpj/v1/12345678000195'),
);
final data = json.decode(response.body);
// data['uf'], data['municipio'], etc.
```

### 2. Consulta SINTEGRA (Por Estado)

Cada estado possui seu sistema SINTEGRA. A maioria requer:
- Acesso manual via navegador
- CAPTCHA para consulta
- Não há API pública unificada

### 3. APIs Pagas

| Serviço | URL | IE Disponível |
|---------|-----|---------------|
| ReceitaWS | receitaws.com.br | Alguns casos |
| CNPJá | cnpja.com | Sim |
| CepLegal | ceplegal.com.br | Sim |

### 4. Solução Recomendada para NFCe

Para emissão de NFC-e, recomenda-se:

1. **Extrair CNPJ do certificado** (disponível)
2. **Consultar BrasilAPI** para dados complementares (UF, município, regime)
3. **Cadastrar IE manualmente** no sistema (campo obrigatório para contribuintes ICMS)

```dart
// Exemplo de fluxo
final cnpj = certificateService.cnpj;
final empresaInfo = await inscricaoEstadualService.consultarBrasilApi(cnpj);

// IE deve ser informada pelo usuário
final ie = await solicitarIeDoUsuario();
```

## Extração de Dados do Certificado em Dart

O Dart nativo (via `dart:io`) permite acessar apenas:
- `subject` (CN com razão social e CNPJ)
- `issuer` (AC emissora)
- `startValidity` / `endValidity` (datas de validade)

Para acessar OIDs específicos (como `2.16.76.1.3.4`), seria necessário:
- Usar biblioteca ASN.1 (ex: `asn1lib`)
- Parsear manualmente a estrutura DER/BER do certificado

**Nota:** A biblioteca `pem` do pub.dev foi descontinuada. O `asn1lib` é a opção mais viável, mas requer implementação manual do parsing de certificados X.509.

## Referências

- [OID Registry - ICP-Brasil](https://oidref.com/2.16.76.1.3)
- [ITI - Documentos ICP-Brasil](https://www.gov.br/iti/pt-br/assuntos/legislacao/documentos-principais)
- [DOC-ICP-04 - Requisitos Mínimos para Políticas de Certificado](https://www.gov.br/iti/pt-br/assuntos/legislacao/documentos-principais/resolucao179_doc-icp-04_compilada.pdf)
- [BrasilAPI - Documentação](https://brasilapi.com.br/docs)
