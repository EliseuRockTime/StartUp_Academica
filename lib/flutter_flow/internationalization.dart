import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['pt', 'en', 'es'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? ptText = '',
    String? enText = '',
    String? esText = '',
  }) =>
      [ptText, enText, esText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Criar_Projeto_Cliente
  {
    'fy6a7h7b': {
      'pt': 'Publicar Novo Projeto',
      'en': '',
      'es': '',
    },
    'k3khbzan': {
      'pt': 'Título do Projeto',
      'en': '',
      'es': '',
    },
    's661n3cj': {
      'pt': 'Ex: Desenvolvimento de App Mobile para Delivery',
      'en': '',
      'es': '',
    },
    'tahqzznf': {
      'pt': 'Descrição Detalhada',
      'en': '',
      'es': '',
    },
    '60psyz0t': {
      'pt':
          'Descreva detalhadamente seu projeto, objetivos, funcionalidades desejadas...',
      'en': '',
      'es': '',
    },
    'ertj7z35': {
      'pt': 'Escolha uma das opções abaixo',
      'en': '',
      'es': '',
    },
    '4iddlxw4': {
      'pt': 'Website',
      'en': '',
      'es': '',
    },
    'ukfhhhdf': {
      'pt': 'Aplicativo',
      'en': '',
      'es': '',
    },
    'wokoacta': {
      'pt': 'Website + Aplicativo',
      'en': '',
      'es': '',
    },
    'ulzym15p': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'r6wo2si2': {
      'pt': 'Tecnologias Desejadas',
      'en': '',
      'es': '',
    },
    'cfyitcgk': {
      'pt': 'Ex: Java, Python, React, Node.js, PostgreSQL',
      'en': '',
      'es': '',
    },
    '0ftrx78v': {
      'pt': 'Prazo ',
      'en': '',
      'es': '',
    },
    'o9wj3krm': {
      'pt': 'Ex: 2 meses, 30 dias, até dezembro/2025',
      'en': '',
      'es': '',
    },
    'rjr4bnb6': {
      'pt': 'Seu Contato',
      'en': '',
      'es': '',
    },
    'b4pub4ny': {
      'pt': 'Email ou WhatsApp para contato',
      'en': '',
      'es': '',
    },
    'dewsb6w1': {
      'pt': 'Anexos (Opcional)',
      'en': '',
      'es': '',
    },
    '17t4br9o': {
      'pt': 'Clique para enviar arquivos',
      'en': '',
      'es': '',
    },
    'luw6kwjn': {
      'pt': 'Documentos, imagens, mockups, etc.',
      'en': '',
      'es': '',
    },
    'rqykf03u': {
      'pt': 'Publicar Projeto',
      'en': '',
      'es': '',
    },
  },
  // Time_Suporte
  {
    '9ubmmdal': {
      'pt': 'Todos',
      'en': '',
      'es': '',
    },
    'liskla1b': {
      'pt': 'Benedito Reinan ',
      'en': '',
      'es': '',
    },
    'venadw6n': {
      'pt': 'Desenvolvedor',
      'en': '',
      'es': '',
    },
    'gvgvvqvf': {
      'pt': 'Eliseu Portes',
      'en': '',
      'es': '',
    },
    '7b1lxl6x': {
      'pt': 'Scrum Master',
      'en': '',
      'es': '',
    },
    'm1cmhg9p': {
      'pt': 'Heloisa de Almeida',
      'en': '',
      'es': '',
    },
    '7jyn35lq': {
      'pt': 'Desenvolvedor',
      'en': '',
      'es': '',
    },
    'rotwhnco': {
      'pt': 'Maria Fernanda Coubassier',
      'en': '',
      'es': '',
    },
    '1g7vbakb': {
      'pt': 'Product Owner',
      'en': '',
      'es': '',
    },
    'u00hiol7': {
      'pt': 'Ativos',
      'en': '',
      'es': '',
    },
    'u7rhu65t': {
      'pt': 'Eliseu Portes',
      'en': '',
      'es': '',
    },
    'x116jtbk': {
      'pt': 'Scrum Master',
      'en': '',
      'es': '',
    },
    'cormnjk1': {
      'pt': 'Heloisa de Almeida',
      'en': '',
      'es': '',
    },
    'uzb6dx42': {
      'pt': 'Desenvolvedor',
      'en': '',
      'es': '',
    },
    'xwhzs6pu': {
      'pt': 'Maria Fernanda Coubassier',
      'en': '',
      'es': '',
    },
    '3zzo5fhm': {
      'pt': 'Product Owner',
      'en': '',
      'es': '',
    },
    'ldlebt85': {
      'pt': 'Inativos',
      'en': '',
      'es': '',
    },
    'v09w0rbi': {
      'pt': 'Benedito Reinan ',
      'en': '',
      'es': '',
    },
    'prmf74wx': {
      'pt': 'Desenvolvedor',
      'en': '',
      'es': '',
    },
    'k13ghptp': {
      'pt': 'Time suporte\n',
      'en': '',
      'es': '',
    },
    '64fntzph': {
      'pt': '•',
      'en': '',
      'es': '',
    },
  },
  // Metricas_Admin
  {
    'umyj85tl': {
      'pt': 'Métricas e funcionalidades',
      'en': '',
      'es': '',
    },
    '7ck245cn': {
      'pt': 'Total estudantes',
      'en': '',
      'es': '',
    },
    '0bbzgy90': {
      'pt': 'Total usuários',
      'en': '',
      'es': '',
    },
    '135t03es': {
      'pt': 'Total projetos',
      'en': '',
      'es': '',
    },
    '7bpfvvxd': {
      'pt': 'Projetos',
      'en': '',
      'es': '',
    },
    'r35owudi': {
      'pt': 'Projetos criados',
      'en': '',
      'es': '',
    },
    '4te3zk76': {
      'pt': '50%',
      'en': '',
      'es': '',
    },
    '0i4na9kg': {
      'pt': 'Projetos concluídos',
      'en': '',
      'es': '',
    },
    'stislxyu': {
      'pt': 'Denúncias',
      'en': '',
      'es': '',
    },
    'yswj7ulg': {
      'pt': 'Publicações de denúnicias',
      'en': '',
      'es': '',
    },
    'is9ibrsf': {
      'pt': 'Time suporte',
      'en': '',
      'es': '',
    },
    'v2ihvs6k': {
      'pt': 'Equipe',
      'en': '',
      'es': '',
    },
    '4w52dgip': {
      'pt': 'Usuários',
      'en': '',
      'es': '',
    },
    'aki77hi0': {
      'pt': 'Usuários plataforma',
      'en': '',
      'es': '',
    },
    'y08x0ey8': {
      'pt': 'Clientes',
      'en': '',
      'es': '',
    },
    '2v90u87s': {
      'pt': 'Informações complementares',
      'en': '',
      'es': '',
    },
    'xl7w4fxt': {
      'pt': 'StartUp Acadêmica',
      'en': '',
      'es': '',
    },
    'dqcwairh': {
      'pt': '__',
      'en': '',
      'es': '',
    },
  },
  // Politica_Privacidade
  {
    'xg05vf4y': {
      'pt': 'Política de Privacidade',
      'en': '',
      'es': '',
    },
    'z2g423ie': {
      'pt':
          'A Startup Acadêmica protege e cuida pela privacidade e a proteção de dados pessoais de todos aqueles com quem se relaciona.\n\nEsta Política de Privacidade explica como coletamos, usamos e protegemos as informações pessoais de nossos usuários (Estudantes e Clientes). Ela abrange informações sobre a coleta de dados, como as informações são usadas, com quem são compartilhadas, e as medidas de segurança para proteger as informações.\n\nAo usar esta plataforma online, você concorda com os termos da nossa política de privacidade. É crucial que você leia e compreenda atentamente nossa Política de Privacidade.',
      'en': '',
      'es': '',
    },
    'pcmb89qu': {
      'pt':
          '1. Quem somos nós?\n\nO projeto \"Startup Acadêmica\" (\"Aplicativo\") é uma proposta de plataforma de extensão tecnológica desenvolvida no âmbito da Universidade de Mogi das Cruzes (\"Instituição\") . Nosso objetivo é conectar Estudantes (desenvolvedores em formação) a Clientes (pessoas ou empresas com demandas de tecnologia), visando o desenvolvimento de portfólio e a aplicação prática de conhecimentos acadêmicos .\n\n\n\n2. O que você precisa saber antes de ler esta política?\n\nEsta política descreve como coletamos, armazenamos e usamos suas informações pessoais.\n\nDados Pessoais Sensíveis: São informações que revelam origem racial ou étnica, convicção religiosa, opinião política, filiação sindical, dados de saúde, vida sexual, genéticos ou biométricos. A Startup Acadêmica NÃO solicita dados sensíveis.\n\nEncarregado (DPO): É o seu canal de contato sobre assuntos relacionados à privacidade e proteção de dados.\n\nTitular: É a pessoa física a quem se referem os dados pessoais (neste caso, \"Você\", o Cliente ou Estudante).\n\nTratamento: Qualquer operação realizada com dados pessoais (coleta, uso, armazenamento, exclusão, etc.).\n\nSempre que houver menção a \"Nós\" ou \"Nossos\", estaremos nos referindo ao projeto \"Startup Acadêmica\".\n\n3. Quais dados pessoais são tratados e por quê?\n\n\nA Startup Acadêmica realiza o tratamento dos dados pessoais a seguir, conforme sua relação conosco (Cliente ou Estudante), para atender às finalidades descritas:\n\nUsuário: Cliente\n\ntividade\tDados Pessoais Coletados\tFinalidade (Por que usamos)\n\nCadastro \n\nNome, E-mail, CPF/CNPJ, Senha.\tCriar, validar e autenticar sua conta de Cliente.\n\nGerenciar Perfil \n\nFoto, Descrição (Bio).\tPersonalizar seu perfil na plataforma.\n\nPublicar Demanda \n\nTítulo, Descrição, Tipo (web/app), Tecnologias, Prazo.\tCriar a postagem do seu projeto no \"mural\" para que Estudantes possam ver.\n\nReceber Interesse \n\n(Dados de Estudantes)\tExibir para você quais Estudantes demonstraram interesse na sua demanda.\n\nAtividade\tDados Pessoais Coletados\tFinalidade (Por que usamos)\n\nCadastro \n\nNome, E-mail Institucional, Senha, Curso, Semestre.\t\nCriar sua conta e validar seu vínculo como estudante (requisito da plataforma).\n\n\nGerenciar Perfil \n\nFoto, Bio, Links Externos (GitHub, LinkedIn), Habilidades (Tags).\tConstruir seu perfil público e portfólio, que será visível para Clientes.\nDemonstrar Interesse\t(Dados da Demanda)\t\nRegistrar seu interesse em um projeto e notificar o Cliente.\n\n\nDenunciar Demanda \n\nMotivo da Denúncia.\tRegistrar sua denúncia para análise da moderação.\n\n4. Com quem compartilhamos os seus dados pessoais?\n\nO compartilhamento de dados na Startup Acadêmica é focado na operação principal da plataforma: conectar as partes.\n\n\nEntre Usuários: O seu perfil (como Estudante) contendo sua bio, links de portfólio (GitHub/LinkedIn) e habilidades é compartilhado com Clientes nos quais você demonstra interesse. O contato do Cliente (e-mail) é disponibilizado ao Estudante apenas após a aprovação da candidatura, para que a comunicação externa ocorra.\n\nCom a Instituição (UMC): Dados anonimizados e agregados podem ser usados para fins de relatórios acadêmicos e de extensão, para medir o sucesso do projeto.\n\nObrigações Legais: Podemos compartilhar dados com órgãos públicos ou o Poder Judiciário para cumprir obrigações legais, regulatórias ou responder a processos judiciais.\n\nProvedores de Tecnologia: Seus dados são armazenados em provedores de nuvem (como o Firebase), que agem como operadores e seguem rigorosas normas de segurança.\n\nPara resguardar sua privacidade, exigimos que os terceiros que recebam seus dados confiram a eles a mesma proteção que nós.\n\n5. Por quanto tempo tratamos os seus dados pessoais?\n\nSeus dados pessoais serão tratados pelo tempo necessário para cumprir a finalidade para a qual foram coletados (ex: enquanto sua conta estiver ativa).\n\nPodemos reter os dados por um período mais longo se for necessário para cumprir obrigações legais (ex: fiscais ou de guarda de logs), resolver disputas ou para fins de auditoria. Após o uso, poderemos manter seus dados de forma anonimizada (sem que seja possível identificar você) para fins estatísticos.\n\n6. Como mantemos seus dados pessoais seguros?\n\nAdotamos medidas administrativas e técnicas para manter seus dados seguros:\n\nControle restrito de acesso interno;\n\nProteção contra acessos não autorizados (uso de senhas criptografadas e autenticação);\n\nManutenção de inventário dos acessos, com o momento e a identificação do responsável.\n\n7. Quais são os seus direitos?\n\nVocê, como titular dos dados, possui direitos garantidos pela LGPD (Lei Geral de Proteção de Dados). Você pode, a qualquer momento, solicitar:\n\nConfirmação da existência de tratamento de seus dados.\n\nAcesso aos seus dados.\n\nCorreção de dados incompletos, inexatos ou desatualizados.\n\nAnonimização, bloqueio ou eliminação de dados desnecessários ou excessivos.\n\nPortabilidade dos seus dados a outro fornecedor.\n\nEliminação dos dados pessoais tratados com seu consentimento (ex: sua conta).\n\nInformação sobre com quem compartilhamos seus dados.\n\nInformação sobre a possibilidade de não fornecer consentimento e as consequências.\n\nRevogação do seu consentimento.\n\nPara exercer esses direitos, entre em contato com nosso Encarregado (DPO) (veja o item 9).\n\n8. Políticas de terceiros e atualizações desta política\n\nNão somos responsáveis pelas práticas de privacidade de terceiros. A Startup Acadêmica incentiva o uso de links externos (como GitHub e LinkedIn), mas recomendamos que você analise as políticas de privacidade desses sites.\n\nPoderemos, ocasionalmente, atualizar esta Política. Se a alteração for significativa, utilizaremos esforços razoáveis para que você tenha ciência.\n\n9. Dúvidas?\n\nSe você tiver quaisquer dúvidas sobre esta Política ou como tratamos os seus dados pessoais, entre em contato com nosso Encarregado de Dados:\n\nEncarregado de Dados da StartUp Acadêmica Contato: eliseuportes5@gmail.com',
      'en': '',
      'es': '',
    },
    'cdbjy1fd': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Termos_Condicoes
  {
    'fugo91ey': {
      'pt': 'Termos e condições de uso',
      'en': '',
      'es': '',
    },
    '2ry4ovlb': {
      'pt':
          'Termos e Condições de Uso – Startup Acadêmica\n\nAo concordar com estes Termos e Condições, você compreende que a \"Startup Acadêmica\" é um Projeto de Extensão acadêmico e permite que a Universidade de Mogi das Cruzes utilize seus dados para os fins operacionais da plataforma, respeitando o anonimato e a Lei Geral de Proteção de Dados (LGPD).',
      'en': '',
      'es': '',
    },
    'qnkj80da': {
      'pt':
          '1. Introdução\nBem-vindo ao \"Startup Acadêmica\" (\"Aplicativo\"), uma plataforma de extensão tecnológica desenvolvida no âmbito da Universidade de Mogi das Cruzes (\"Instituição\"). O Aplicativo tem como objetivo conectar Estudantes (desenvolvedores em formação) a Clientes (pessoas ou empresas com demandas de tecnologia) , visando o desenvolvimento de portfólio e a aplicação prática de conhecimentos.\n\nAo utilizar o Aplicativo, você concorda com os seguintes Termos e Condições de Uso.\n\n2. Aceitação dos Termos\nAo se cadastrar no Aplicativo, o Usuário (Estudante ou Cliente) declara ter lido e aceito integralmente os Termos e Condições aqui estabelecidos. Caso não concorde com qualquer cláusula, o uso do Aplicativo deve ser interrompido imediatamente.\n\n3. Cadastro e Conta do Usuário\nPara utilizar os serviços do Aplicativo, o Usuário deve:\nFornecer informações verdadeiras, completas e atualizadas.\nSer maior de 18 anos ou estar devidamente autorizado por seus responsáveis legais.\nManter a segurança e a confidencialidade de suas credenciais de acesso.\n\nPara Estudantes: Fornecer um e-mail institucional válido, conforme as regras da plataforma.\n\n4. Serviços Oferecidos\nO Aplicativo atua como um \"mural\" digital de oportunidades  e não como um intermediário de serviços. A plataforma apenas facilita a conexão inicial entre Estudantes que buscam experiência prática e Clientes que possuem demandas tecnológicas.\n\n\nA \"Startup Acadêmica\":\n\nNÃO é empregadora dos Estudantes, nem parte em qualquer contrato que venha a ser firmado entre os Usuários.\n\n\nNÃO garante a qualidade, execução, prazo ou conclusão dos projetos .\n\n\nNÃO se envolve na negociação, comunicação ou desenvolvimento dos projetos, que devem ocorrer inteiramente fora da plataforma.\n\n\n5. Responsabilidades dos Usuários (Cliente e Estudante)\nO Usuário compromete-se a:\n\nConduzir toda e qualquer negociação, alinhamento de escopo, comunicação e entrega de projetos fora do ambiente do Aplicativo (ex: via e-mail, WhatsApp, etc.) .\n\n\nCumprir todas as leis aplicáveis, incluindo tributárias e de propriedade intelectual.\n\nRespeitar a privacidade e os dados pessoais dos outros Usuários, conforme a LGPD .\n\nNão publicar conteúdo ilegal, ofensivo ou que viole os termos de uso (RN05).\n\n6. Remuneração e Pagamento\nO valor, a forma e as condições de pagamento (ou a ausência de pagamento) pelos projetos são de responsabilidade exclusiva dos Usuários (Cliente e Estudante) e devem ser negociados diretamente entre as partes.\n\nO \"Startup Acadêmica\" não oferece, não processa e não intermedia qualquer tipo de transação financeira, e está isento de qualquer responsabilidade sobre pagamentos ou inadimplência.\n\n\n\n7. Proteção de Dados e Privacidade\nA Instituição se compromete a proteger os dados pessoais dos Usuários, conforme a Lei Geral de Proteção de Dados (Lei nº 13.709/2018) .\n\n7.1. Finalidade do Tratamento de Dados O Aplicativo coleta e trata dados pessoais para:\n\nViabilizar o funcionamento da plataforma e conectar Estudantes e Clientes.\n\nPermitir que Estudantes construam um portfólio.\n\nGerar métricas anonimizadas para fins acadêmicos e de melhoria do projeto de extensão.\n\n7.2. Compartilhamento de Dados Os dados de contato (como e-mail) só serão disponibilizados conforme as regras da plataforma (ex: após o Estudante se candidatar e o Cliente aceitar), para que a comunicação externa ocorra.\n\n7.3. Direitos dos Usuários O Usuário tem o direito de acessar, corrigir e excluir seus dados pessoais, conforme previsto na LGPD.\n\n8. Propriedade Intelectual\nO conteúdo e as funcionalidades do Aplicativo, incluindo logotipos, marcas e textos, são de propriedade da Universidade de Mogi das Cruzes, no contexto do seu projeto de extensão. O uso indevido de qualquer propriedade intelectual é proibido.\n\n9. Isenção de Responsabilidade\nSendo o \"Startup Acadêmica\" um projeto de extensão que atua como um mural, a Instituição não se responsabiliza por:\n\nQualquer dano, prejuízo ou litígio resultante da relação direta entre o Cliente e o Estudante.\n\nInadimplência, atrasos na entrega ou qualidade dos projetos desenvolvidos .\n\nNegociações ou acordos (financeiros ou não) feitos fora da plataforma.\n\nFalhas técnicas que possam interromper temporariamente o funcionamento do Aplicativo.\n\n10. Legislação Aplicável e Foro\nEstes Termos e Condições são regidos pelas leis da República Federativa do Brasil. Qualquer disputa relacionada ao uso do Aplicativo será submetida ao foro da Comarca de Mogi das Cruzes, Estado de São Paulo, com renúncia a qualquer outro.\n\n11. Alterações nos Termos\nA Instituição reserva-se o direito de modificar estes Termos e Condições a qualquer momento. O uso contínuo do Aplicativo após tais alterações será considerado como aceitação das mesmas.\n\n12. Contato\nEm caso de dúvidas ou solicitações, o Usuário pode entrar em contato através do e-mail: [contato@startupacademica.com.br] (ou outro e-mail oficial do projeto).',
      'en': '',
      'es': '',
    },
    'qnfjokdw': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Atualizar_Projeto
  {
    'g6aar166': {
      'pt': 'Atualizar projeto',
      'en': '',
      'es': '',
    },
    'v78lpgwc': {
      'pt': 'Título do Projeto',
      'en': '',
      'es': '',
    },
    'fdxx08fs': {
      'pt': 'Descrição Detalhada',
      'en': '',
      'es': '',
    },
    '585qzkv3': {
      'pt':
          'Descreva detalhadamente seu projeto, objetivos, funcionalidades desejadas...',
      'en': '',
      'es': '',
    },
    '2ch0h10k': {
      'pt': 'Escolha uma das opções abaixo',
      'en': '',
      'es': '',
    },
    'uhfeqgpl': {
      'pt': 'Website',
      'en': '',
      'es': '',
    },
    '05vvixb7': {
      'pt': 'Aplicativo',
      'en': '',
      'es': '',
    },
    '6kp122yk': {
      'pt': 'Website + Aplicativo',
      'en': '',
      'es': '',
    },
    '733cpqme': {
      'pt': 'Tecnologias Desejadas',
      'en': '',
      'es': '',
    },
    'm0j3nlzs': {
      'pt': 'Ex: React Native, Node.js, Firebase, PostgreSQL',
      'en': '',
      'es': '',
    },
    'z3fhpyqe': {
      'pt': 'Prazo ',
      'en': '',
      'es': '',
    },
    'fcsa7yc1': {
      'pt': 'Ex: 2 meses, 30 dias, até dezembro/2024',
      'en': '',
      'es': '',
    },
    'faendts0': {
      'pt': 'Seu Contato',
      'en': '',
      'es': '',
    },
    'nm14cp5c': {
      'pt': 'Email ou WhatsApp para contato',
      'en': '',
      'es': '',
    },
    'b3thyajz': {
      'pt': 'Atualizar ',
      'en': '',
      'es': '',
    },
  },
  // Configuracoes_Estudante
  {
    '3ti7nfm4': {
      'pt': 'Sua conta',
      'en': '',
      'es': '',
    },
    'n39q1gei': {
      'pt': 'Perfil',
      'en': '',
      'es': '',
    },
    'ax5qrqch': {
      'pt': 'Editar perfil',
      'en': '',
      'es': '',
    },
    'wz12908x': {
      'pt': 'Configurações',
      'en': '',
      'es': '',
    },
    'dsvdu4ha': {
      'pt': 'Suporte',
      'en': '',
      'es': '',
    },
    'mrzo5bbg': {
      'pt': 'Termos e Uso',
      'en': '',
      'es': '',
    },
    'tkrpzcua': {
      'pt': 'Política de Privacidade',
      'en': '',
      'es': '',
    },
    '8d50ag08': {
      'pt': 'Sair',
      'en': '',
      'es': '',
    },
    'mcc9e5sl': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Configuracoes_Cliente
  {
    '4j27yazu': {
      'pt': 'Sua conta',
      'en': '',
      'es': '',
    },
    '52ssuv81': {
      'pt': 'Perfil',
      'en': '',
      'es': '',
    },
    'm5kh9iey': {
      'pt': 'Editar perfil',
      'en': '',
      'es': '',
    },
    'gaoqhko5': {
      'pt': 'Configurações',
      'en': '',
      'es': '',
    },
    'zolzmhs2': {
      'pt': 'Suporte',
      'en': '',
      'es': '',
    },
    'i90wyion': {
      'pt': 'Termos e Uso',
      'en': '',
      'es': '',
    },
    'ai3es1uk': {
      'pt': 'Política de Privacidade',
      'en': '',
      'es': '',
    },
    'us6c3mzz': {
      'pt': 'Sair',
      'en': '',
      'es': '',
    },
    'gt8jwoil': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Editar_perfil_Cliente
  {
    'm0aczlxo': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    '28wn8jev': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'atbbehlk': {
      'pt': 'Cargo atual',
      'en': '',
      'es': '',
    },
    'sgyoln4q': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '6675gadz': {
      'pt': 'Meta dentro da Plataforma',
      'en': '',
      'es': '',
    },
    'utqhxo03': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'sm8up9h4': {
      'pt': 'Descrição',
      'en': '',
      'es': '',
    },
    'bvcgdjl7': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'ih3j40zo': {
      'pt': 'Linkedin',
      'en': '',
      'es': '',
    },
    '9jqutvcn': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'gb3pxd8l': {
      'pt': 'Atualizar',
      'en': '',
      'es': '',
    },
    '9juqlgw7': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // HomePage_Estudante
  {
    'dyvv8z94': {
      'pt': 'Categorias',
      'en': '',
      'es': '',
    },
    '2emjc2b5': {
      'pt': 'Aplicativo',
      'en': '',
      'es': '',
    },
    'ydixu86q': {
      'pt': 'Web-Site',
      'en': '',
      'es': '',
    },
    'b2y0wik4': {
      'pt': 'Projetos',
      'en': '',
      'es': '',
    },
    'lvg812qu': {
      'pt': 'Proposta em Aberto',
      'en': '',
      'es': '',
    },
    'bgyi9c2x': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'atd182rl': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'i4vc19bz': {
      'pt': 'Mandar proposta',
      'en': '',
      'es': '',
    },
    'j01azndk': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    '39dyzigb': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'ytlld7yl': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'mjlcz8rf': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'nzny8kzd': {
      'pt': 'Aberto',
      'en': '',
      'es': '',
    },
    'mmfgxzlv': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'l1tfsael': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    '6nhn5j4o': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'yv5wk745': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'c98asdo8': {
      'pt': 'Aberto',
      'en': '',
      'es': '',
    },
    'lempd5b8': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'ofkwhne5': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    '5bv0eehc': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'w12cgd2m': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'o3v844ef': {
      'pt': 'Aberto',
      'en': '',
      'es': '',
    },
    'k8agqrfs': {
      'pt': 'Em andamento',
      'en': '',
      'es': '',
    },
    '8zzy6f5b': {
      'pt': 'Em andamento',
      'en': '',
      'es': '',
    },
    'btnmny1z': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'mgxn6bmw': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'f1m32ymt': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'zums1x4v': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    '7up4mz7c': {
      'pt': 'Em andamento',
      'en': '',
      'es': '',
    },
    'yral1b9r': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'nlskhas1': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'suxggwv0': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'v7w2kuej': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'vxv7iao8': {
      'pt': 'Em andamento',
      'en': '',
      'es': '',
    },
    '5crere2s': {
      'pt': 'Concluídos',
      'en': '',
      'es': '',
    },
    '79tgfs2o': {
      'pt': 'Concluído',
      'en': '',
      'es': '',
    },
    'x94jityn': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'hu8q38mi': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    '5kxvmxoc': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    '1phgbe36': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'mcncnaps': {
      'pt': 'Concluído',
      'en': '',
      'es': '',
    },
    '2n0hj1dp': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'bkexqigu': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'pbp2pwea': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'mrd5b0i8': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'ee6z2tzr': {
      'pt': 'Concluído',
      'en': '',
      'es': '',
    },
    'chznkvgc': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    '7wp464yp': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    '34lv4h3s': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'hpz9zlfv': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    '65g2lgtd': {
      'pt': 'Concluído',
      'en': '',
      'es': '',
    },
    '4fl2yw1a': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Redefinir_Senha_Cliente
  {
    'wrxzqzue': {
      'pt': 'Senha atual:',
      'en': '',
      'es': '',
    },
    'g2htynkp': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'y2v5y0ee': {
      'pt': 'Senha nova',
      'en': '',
      'es': '',
    },
    'u45dc5qv': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'rw1xf9xx': {
      'pt': 'Repetir senha nova',
      'en': '',
      'es': '',
    },
    '9rbuyuze': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '4mm696zr': {
      'pt': 'Redefinir',
      'en': '',
      'es': '',
    },
    'a2ctp1hz': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Redefinir_Senha_Estudante
  {
    '8v8pzqr0': {
      'pt': 'Senha atual',
      'en': '',
      'es': '',
    },
    'y39hi8im': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'iy5u8orz': {
      'pt': 'Senha nova',
      'en': '',
      'es': '',
    },
    '2kph2tn2': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'nym7538i': {
      'pt': 'Repetir senha nova',
      'en': '',
      'es': '',
    },
    '8aicjgqk': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'up45hoju': {
      'pt': 'Redefinir',
      'en': '',
      'es': '',
    },
    'g4pxegox': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Visualizar_Projeto
  {
    'wb98qb3g': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'wdki0opz': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'u3xqfrzy': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'x71cnoq9': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'bfm31jul': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'yfsvmmwg': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'yhn0i46u': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    '22heaq4m': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    '0j3wgacm': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'isj62nsp': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    '0rchdiyk': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'wuez37nf': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'x013kc7p': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'f70edqpg': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'yuteotnl': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    '78rnt8cc': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    '6kdkatp3': {
      'pt': 'Projetos',
      'en': '',
      'es': '',
    },
    'ry8wleqc': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Suporte
  {
    'fgek1wj5': {
      'pt': 'Enviar Tíquete',
      'en': '',
      'es': '',
    },
    'g12fvmq2': {
      'pt': 'Bem-vindo ao Suporte',
      'en': '',
      'es': '',
    },
    '7vryql89': {
      'pt': 'E-mail',
      'en': '',
      'es': '',
    },
    'jgkf4xoe': {
      'pt': 'Digite seu nome',
      'en': '',
      'es': '',
    },
    '8swydays': {
      'pt': 'Faça uma descrição detalhada do ocorrido',
      'en': '',
      'es': '',
    },
    'cm05sik9': {
      'pt': 'Enviar Tíquete',
      'en': '',
      'es': '',
    },
    'nhe8s821': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Login_Cadastro
  {
    'yx32ydoh': {
      'pt': 'Criar conta',
      'en': '',
      'es': '',
    },
    'f3dwpzpe': {
      'pt': 'Criar conta',
      'en': '',
      'es': '',
    },
    'navalyet': {
      'pt':
          'Comece preenchendo o formulário abaixo. Se você for estudante, use seu e-mail institucional para validar o cadastro.',
      'en': '',
      'es': '',
    },
    'r568r11z': {
      'pt': 'Primeiro nome',
      'en': '',
      'es': '',
    },
    'ib85uiuj': {
      'pt': 'Digite seu primeiro nome',
      'en': '',
      'es': '',
    },
    '9mtqmu0r': {
      'pt': 'Sobrenome',
      'en': '',
      'es': '',
    },
    'uy3nnttu': {
      'pt': 'Digite seu sobrenome',
      'en': '',
      'es': '',
    },
    'a04qivlf': {
      'pt': 'E-mail',
      'en': '',
      'es': '',
    },
    'eqsc2ydz': {
      'pt': 'Digite seu e-mail',
      'en': '',
      'es': '',
    },
    'ckobsbn5': {
      'pt': 'Telefone',
      'en': '',
      'es': '',
    },
    'alf5qfa5': {
      'pt': 'Digite seu telefone',
      'en': '',
      'es': '',
    },
    'p5ty44iu': {
      'pt': 'CPF/CNPJ',
      'en': '',
      'es': '',
    },
    'n4xjvafa': {
      'pt': 'Digite seu CPF ou CPNJ',
      'en': '',
      'es': '',
    },
    '6hm3io2a': {
      'pt': 'Senha',
      'en': '',
      'es': '',
    },
    'p49ptpte': {
      'pt': 'Digite sua senha',
      'en': '',
      'es': '',
    },
    's8ef1716': {
      'pt': 'Confimar senha',
      'en': '',
      'es': '',
    },
    'tu64hkx3': {
      'pt': 'Confirme sua senha',
      'en': '',
      'es': '',
    },
    '052wt3e0': {
      'pt': 'Vou me cadastrar como:',
      'en': '',
      'es': '',
    },
    '80kr13ac': {
      'pt': 'Estudante',
      'en': '',
      'es': '',
    },
    '0qxwm1wp': {
      'pt': 'Cliente',
      'en': '',
      'es': '',
    },
    '9s7qdeg8': {
      'pt': 'Admin',
      'en': '',
      'es': '',
    },
    'tkerzhdf': {
      'pt': 'Estudante',
      'en': '',
      'es': '',
    },
    'y94gov9e': {
      'pt':
          'Declaro que li e concordo com os termos e condições da StartUp Acadêmica.',
      'en': '',
      'es': '',
    },
    '16ix6n33': {
      'pt': '  Termos e condições',
      'en': '',
      'es': '',
    },
    'jbckflb3': {
      'pt': 'Comece',
      'en': '',
      'es': '',
    },
    'ambljqqr': {
      'pt': 'Login',
      'en': '',
      'es': '',
    },
    'qnrijcje': {
      'pt': 'Bem-vindo de volta!',
      'en': '',
      'es': '',
    },
    '8lb61n93': {
      'pt': 'Preencha as informações abaixo para acessar sua conta.',
      'en': '',
      'es': '',
    },
    '1xv63xqq': {
      'pt': 'Email',
      'en': '',
      'es': '',
    },
    'hp9wtrbj': {
      'pt': 'Senha',
      'en': '',
      'es': '',
    },
    '3acbdan0': {
      'pt': 'Entrar',
      'en': '',
      'es': '',
    },
    '9mgadvhl': {
      'pt': 'Esqueceu a senha?',
      'en': '',
      'es': '',
    },
    '61c9k3yv': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Esqueceu_Senha
  {
    'izfva1cc': {
      'pt': 'Back',
      'en': '',
      'es': '',
    },
    'an0x0mq3': {
      'pt': 'Esqueceu a senha?',
      'en': '',
      'es': '',
    },
    'ahsu521m': {
      'pt':
          'Não tem problema. Enviaremos um e-mail com um link para redefinir sua senha. Por favor, insira o e-mail associado à sua conta abaixo.',
      'en': '',
      'es': '',
    },
    'jfynaf1y': {
      'pt': 'Seu endereço de email',
      'en': '',
      'es': '',
    },
    'fuoitxw1': {
      'pt': 'Digite seu e-mail',
      'en': '',
      'es': '',
    },
    'g7qh6wvy': {
      'pt': 'Enviar link',
      'en': '',
      'es': '',
    },
    'vry28hhe': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // HomePage_Cliente
  {
    'kau5515m': {
      'pt': 'Categorias',
      'en': '',
      'es': '',
    },
    'wtvgj5ru': {
      'pt': 'Novo',
      'en': '',
      'es': '',
    },
    'o7sqyuw6': {
      'pt': 'Aplicativo',
      'en': '',
      'es': '',
    },
    'a08fhzw8': {
      'pt': 'Website',
      'en': '',
      'es': '',
    },
    'eqkbkeuq': {
      'pt': 'Projetos',
      'en': '',
      'es': '',
    },
    'tumstm9j': {
      'pt': 'Proposta em Aberto',
      'en': '',
      'es': '',
    },
    '3kxpyrko': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '2dcfdttg': {
      'pt': 'Digite o nome do projeto que deseja buscar',
      'en': '',
      'es': '',
    },
    '7qugg7bu': {
      'pt': 'Propostas',
      'en': '',
      'es': '',
    },
    'fpoz6ru3': {
      'pt': 'Em andamento',
      'en': '',
      'es': '',
    },
    'txl6pce4': {
      'pt': 'Em andamento',
      'en': '',
      'es': '',
    },
    '0gc9v52k': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'gnnvdvrv': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'zln11k0k': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'iwu8gxeg': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    '6z3qzx6l': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'lhuq3hao': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'ifs0zlsg': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'ii8zkek1': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    '58s1mu02': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'eil4bbho': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'wpcftgwa': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'vso8upnk': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'ldajpbjl': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'p8ovjhd1': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'vfoak2nc': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'xnl37fe2': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'e4du1ji6': {
      'pt': 'Concluídos',
      'en': '',
      'es': '',
    },
    'tivt5dd5': {
      'pt': 'Concluído',
      'en': '',
      'es': '',
    },
    '7xlcoebx': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'm0n8f64l': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'ahehikol': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    '2yl9oqtc': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    '8hztoivk': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    '3q4s38oi': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    '5z87f905': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    'aqfhhuny': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'rfg79rdc': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'flty9t50': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'lm74tgqy': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    '06iar1xi': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'zenqhytx': {
      'pt': 'Nome do Projeto',
      'en': '',
      'es': '',
    },
    'nwgikh8w': {
      'pt': 'Breve descrição',
      'en': '',
      'es': '',
    },
    'o5qz8g8j': {
      'pt': 'Empresa',
      'en': '',
      'es': '',
    },
    '5mzmreo2': {
      'pt': 'Prazo: 30 dias',
      'en': '',
      'es': '',
    },
    'tu6rwzsw': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Informacoes_Cliente
  {
    'dx0vxh42': {
      'pt': 'Olá,',
      'en': '',
      'es': '',
    },
    'dahp5e6e': {
      'pt':
          'Vamos deixar seu perfil com a sua cara? Para que possamos te conhecer melhor.',
      'en': '',
      'es': '',
    },
    'bg94qspr': {
      'pt': 'Empresa:',
      'en': '',
      'es': '',
    },
    'h9s15lfy': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'lbm8ojve': {
      'pt': 'Digite o nome da sua empresa/startup',
      'en': '',
      'es': '',
    },
    '6ihu67fm': {
      'pt': 'Cargo atual',
      'en': '',
      'es': '',
    },
    'b61a2ewb': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'q66cugtb': {
      'pt': 'Digite seu cargo atual',
      'en': '',
      'es': '',
    },
    'ug0kodhr': {
      'pt': 'Meta dentro da Plataforma',
      'en': '',
      'es': '',
    },
    '3pyh2kuf': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'jxjegjat': {
      'pt': 'Digite o que você busca ',
      'en': '',
      'es': '',
    },
    '0zecx485': {
      'pt': 'Descrição',
      'en': '',
      'es': '',
    },
    'b0ubpjya': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'yfjh2y5k': {
      'pt': 'Breve descrição sobre a empresa/statup ',
      'en': '',
      'es': '',
    },
    'r4pbuzcu': {
      'pt': 'Linkedin',
      'en': '',
      'es': '',
    },
    'jtyedjqq': {
      'pt': 'https://linkedin.com/in/seuusuario',
      'en': '',
      'es': '',
    },
    'yjxz1jb2': {
      'pt': 'Salvar informações',
      'en': '',
      'es': '',
    },
    'netarbot': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Perfil_Cliente
  {
    'pbdccoo5': {
      'pt': 'Linkedin',
      'en': '',
      'es': '',
    },
    'h1qi0gwv': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Informacoes_Estudante
  {
    'k0evb39d': {
      'pt': 'Olá,',
      'en': '',
      'es': '',
    },
    'byhogvxh': {
      'pt':
          'Vamos deixar seu perfil com a sua cara? Para que possamos te conhecer melhor.',
      'en': '',
      'es': '',
    },
    '2tiud2xw': {
      'pt': 'Faculdade',
      'en': '',
      'es': '',
    },
    'oj7qw526': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '007fkxbe': {
      'pt': 'Digite o nome da sua faculdade',
      'en': '',
      'es': '',
    },
    'caa0l456': {
      'pt': 'Curso',
      'en': '',
      'es': '',
    },
    'kj41qggu': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'v2th0407': {
      'pt': 'Digite seu curso',
      'en': '',
      'es': '',
    },
    'niqedc9i': {
      'pt': 'Meta dentro da Plataforma',
      'en': '',
      'es': '',
    },
    'f9e40lur': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '11to2dyn': {
      'pt': 'Digite o que você busca ',
      'en': '',
      'es': '',
    },
    'gpm7medn': {
      'pt': 'Sobre',
      'en': '',
      'es': '',
    },
    'av2mwlj9': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'pd05apq7': {
      'pt': 'Breve apresentação sobre você',
      'en': '',
      'es': '',
    },
    '4slybj89': {
      'pt': 'Linkedin',
      'en': '',
      'es': '',
    },
    'n5nm54he': {
      'pt': 'https://linkedin.com/in/seuusuario',
      'en': '',
      'es': '',
    },
    '1g947nd8': {
      'pt': 'Salvar informações',
      'en': '',
      'es': '',
    },
    '34t1w2er': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // HomePage_Admin
  {
    '2dtj8cyf': {
      'pt': 'Ambiente integrado para administradores',
      'en': '',
      'es': '',
    },
    'ati2pgst': {
      'pt': 'Pesquisar',
      'en': '',
      'es': '',
    },
    '0twnumlu': {
      'pt': 'Métricas',
      'en': '',
      'es': '',
    },
    'xc6lo3ms': {
      'pt': 'Pendências - Modelos - Opções',
      'en': '',
      'es': '',
    },
    'yo2skh6f': {
      'pt': 'Moderação',
      'en': '',
      'es': '',
    },
    'rcerv8ey': {
      'pt': 'Denúncias - Status - Verificações',
      'en': '',
      'es': '',
    },
    'lntxk1jj': {
      'pt': 'Popular',
      'en': '',
      'es': '',
    },
    '05ytgwtd': {
      'pt': 'Atividade recente',
      'en': '',
      'es': '',
    },
    'fabkrzg8': {
      'pt': 'Realtime',
      'en': '',
      'es': '',
    },
    'nqe4otqx': {
      'pt': 'Time suporte',
      'en': '',
      'es': '',
    },
    '6grxggwz': {
      'pt': 'Admini - Soluções',
      'en': '',
      'es': '',
    },
    'kvx1yn2j': {
      'pt': 'Status do sistema',
      'en': '',
      'es': '',
    },
    'h5hsp7cs': {
      'pt': 'Saúde da plataforma',
      'en': '',
      'es': '',
    },
    'f9rg39d0': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Tela_Inicial
  {
    'ind2273b': {
      'pt': 'Start Up Acadêmica',
      'en': '',
      'es': '',
    },
    'sw1dunx2': {
      'pt':
          'Ganhe experiência prática, construa seu portfólio e decole sua carreira ainda na faculdade.',
      'en': '',
      'es': '',
    },
    'x6h2bbnu': {
      'pt': 'Próximo',
      'en': '',
      'es': '',
    },
    'wiwf8hjr': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Editar_perfil_Estudante
  {
    'f9avaq2n': {
      'pt': 'Faculdade',
      'en': '',
      'es': '',
    },
    'atuwzgui': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'n2c94n5d': {
      'pt': 'Curso',
      'en': '',
      'es': '',
    },
    'f1sbcjuv': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '81tq7z6d': {
      'pt': 'Biografia',
      'en': '',
      'es': '',
    },
    'j8w5hwtc': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'jdrrmpm9': {
      'pt': 'Meta dentro da plataforma',
      'en': '',
      'es': '',
    },
    'kyxvrnnq': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'x7o11qeb': {
      'pt': 'Linkedin',
      'en': '',
      'es': '',
    },
    'cby3z5w2': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '1lq4jfh5': {
      'pt': 'Atualizar',
      'en': '',
      'es': '',
    },
    'qn75gnq7': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Perfil
  {
    'nevgdes4': {
      'pt': 'Linkedin',
      'en': '',
      'es': '',
    },
    '8dhwcouw': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // Visualizar_Proposta
  {
    'jnolsdlt': {
      'pt': 'Proposta',
      'en': '',
      'es': '',
    },
    '12uu827m': {
      'pt': 'Informações do Projeto',
      'en': '',
      'es': '',
    },
    'oyq4en0q': {
      'pt': 'Tipo de projeto\n',
      'en': '',
      'es': '',
    },
    'j1ltez59': {
      'pt': 'Prazo\n',
      'en': '',
      'es': '',
    },
    'thabzbn5': {
      'pt': 'Tecnológias desejadas\n',
      'en': '',
      'es': '',
    },
    'uz2dfrpx': {
      'pt': 'Descrição\n',
      'en': '',
      'es': '',
    },
    'p4pz0bj3': {
      'pt': 'Enviar proposta',
      'en': '',
      'es': '',
    },
    'ewph22ax': {
      'pt': 'Nome\n',
      'en': '',
      'es': '',
    },
    'p6ek3cb5': {
      'pt': 'Universidade\n',
      'en': '',
      'es': '',
    },
    '6r0hi0ew': {
      'pt': 'Observação',
      'en': '',
      'es': '',
    },
    '4q886shv': {
      'pt': 'Digite informações adicionais que você acha relevante enviar',
      'en': '',
      'es': '',
    },
    '4z8qh1mz': {
      'pt': 'Contato',
      'en': '',
      'es': '',
    },
    '1j3i63iq': {
      'pt': 'Digite informações adicionais que você acha relevante enviar',
      'en': '',
      'es': '',
    },
    'edw99ni8': {
      'pt': 'Cancelar',
      'en': '',
      'es': '',
    },
    'yhvgva62': {
      'pt': 'Enviar proposta',
      'en': '',
      'es': '',
    },
    'fj10r67w': {
      'pt': 'Recusar',
      'en': '',
      'es': '',
    },
  },
  // Visualizar_Proposta_Cliente
  {
    '4esf0w3q': {
      'pt': 'Proposta',
      'en': '',
      'es': '',
    },
    'upozvdms': {
      'pt': 'Informações do Projeto',
      'en': '',
      'es': '',
    },
    '5ph6v6p2': {
      'pt': 'Tipo de projeto\n',
      'en': '',
      'es': '',
    },
    'zzac3ufc': {
      'pt': 'Prazo\n',
      'en': '',
      'es': '',
    },
    'emc0ys89': {
      'pt': 'Tecnológias desejadas\n',
      'en': '',
      'es': '',
    },
    'crktt0a5': {
      'pt': 'Descrição\n',
      'en': '',
      'es': '',
    },
    '6fj1lfl6': {
      'pt': 'Proposta do Estudante',
      'en': '',
      'es': '',
    },
    'scerhy9v': {
      'pt': 'Nome\n',
      'en': '',
      'es': '',
    },
    'keiqyl4i': {
      'pt': 'Universidade\n',
      'en': '',
      'es': '',
    },
    'q099o5on': {
      'pt': 'Observação',
      'en': '',
      'es': '',
    },
    'bvryutt5': {
      'pt': 'Digite informações adicionais que você acha relevante enviar',
      'en': '',
      'es': '',
    },
    'gdk901jt': {
      'pt': 'Contato',
      'en': '',
      'es': '',
    },
    '25b0wkn2': {
      'pt': 'Digite informações adicionais que você acha relevante enviar',
      'en': '',
      'es': '',
    },
    '8vrq5ujt': {
      'pt': 'Cancelar ',
      'en': '',
      'es': '',
    },
    'n079r1r7': {
      'pt': 'Aceitar proposta',
      'en': '',
      'es': '',
    },
    '7evreapl': {
      'pt': 'Recusar',
      'en': '',
      'es': '',
    },
  },
  // Miscellaneous
  {
    'sn5f14k6': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'd8fkkwkk': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'bilwkwpv': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'kqft5gfa': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'ppq32x1g': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'o8kodn0q': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'a1pjii7v': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'kwehokyi': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '3t1wz9z4': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '2ajum4q2': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'bskagk5d': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '9j45e7b1': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'po2h9f3o': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'qt5ys8h3': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'zxirghs2': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '96rfxrhr': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'i41u5nzg': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'axwn0qnv': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '37wfs4fq': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'hun12lhc': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'chw5matp': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '7v8a7f4q': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'sga8itaq': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'lsfb9eyj': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'cw003as9': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'hcamu557': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'x7elt1vm': {
      'pt': '',
      'en': '',
      'es': '',
    },
  },
].reduce((a, b) => a..addAll(b));
