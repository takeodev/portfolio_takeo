// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get presentation => 'Olá! Eu sou o Takeo';

  @override
  String get profession => 'Desenvolvedor Full-stack / Flutter';

  @override
  String about_me(int years) {
    return 'Desenvolvedor Full-stack com foco em Flutter e mais de $years anos de experiência em soluções para web, mobile e varejo. Crio apps Android e Web, APIs em Laravel, integrações com Smart POS (PagSeguro) e sistemas de checkout e emissão fiscal.\n\nGosto de resolver problemas reais com código limpo, arquitetura bem pensada e entregas contínuas.';
  }

  @override
  String get pt_br => 'Português (Brasil)';

  @override
  String get en_us => 'Inglês (US)';

  @override
  String get nav_label => 'Menu principal';

  @override
  String get menu_open => 'Abrir menu';

  @override
  String get tour_button => 'Tour guiado';

  @override
  String get tour_skip => 'Pular';

  @override
  String get tour_prev => 'Anterior';

  @override
  String get tour_next => 'Próximo';

  @override
  String get tour_done => 'Concluir';

  @override
  String get tour_of => 'de';

  @override
  String get tour_welcome_title => 'Bem-vindo ao meu portfólio';

  @override
  String get tour_welcome_text =>
      'Um tour rápido, de uns 30 segundos, mostra o que há aqui. Use os botões ou as setas do teclado; Esc encerra.';

  @override
  String get tour_menu_title => 'Navegação';

  @override
  String get tour_menu_text => 'Vá direto para qualquer seção: tecnologias, projetos, experiência e contato.';

  @override
  String get tour_language_title => 'Idioma';

  @override
  String get tour_language_text => 'Português ou inglês, quando quiser.';

  @override
  String get tour_theme_title => 'Tema claro ou escuro';

  @override
  String get tour_theme_text => 'Segue o seu sistema, e este botão alterna. Nada é guardado no seu navegador.';

  @override
  String get tour_resume_title => 'Currículo';

  @override
  String get tour_resume_text => 'Baixe o PDF no idioma escolhido, ou veja o LinkedIn.';

  @override
  String get tour_skills_title => 'Tecnologias';

  @override
  String get tour_skills_text => 'O que uso no dia a dia, do Flutter ao back-end e à infraestrutura.';

  @override
  String get tour_projects_title => 'Projetos';

  @override
  String get tour_projects_text => 'Produtos que mantenho e pacotes que publiquei, com o código aberto quando existe.';

  @override
  String get tour_experience_title => 'Experiência';

  @override
  String get tour_experience_text => 'Uma linha do tempo curta. O currículo completo está a um clique.';

  @override
  String get tour_contact_title => 'Contato';

  @override
  String get tour_contact_text => 'Envie uma mensagem por aqui: ela chega direto no meu e-mail.';

  @override
  String get tour_whatsapp_title => 'WhatsApp';

  @override
  String get tour_whatsapp_text => 'Prefere conversar? Fale comigo a qualquer momento.';

  @override
  String get palette_button => 'Buscar comandos (Ctrl+K)';

  @override
  String get palette_hint => 'Digite uma seção ou ação…';

  @override
  String get palette_empty => 'Nada encontrado.';

  @override
  String get palette_keys => '↑ ↓ navegar · Enter abrir · Esc fechar';

  @override
  String get palette_go => 'Ir para';

  @override
  String get palette_actions => 'Ação';

  @override
  String get palette_links => 'Link';

  @override
  String get palette_email => 'Enviar e-mail';

  @override
  String get palette_source => 'Ver o código deste site';

  @override
  String get home => 'Início';

  @override
  String get contacts => 'Contatos';

  @override
  String get projects => 'Projetos';

  @override
  String get phone => 'Contato';

  @override
  String get follow_me => 'Siga-me';

  @override
  String get download_resume => 'Baixar Currículo';

  @override
  String get whatsapp_message =>
      'Olá *Takeo*! Tudo bem?\nEu te encontrei via Portfólio (`https://takeodev.com/`)!\nTeria alguns minutos para conversar?';

  @override
  String get skills => 'Tecnologias';

  @override
  String get skills_title => 'Tecnologias que uso no dia a dia';

  @override
  String get projects_title => 'Produtos que mantenho e pacotes que publiquei';

  @override
  String get contact_title => 'Vamos conversar?';

  @override
  String get contact_text => 'Tem um projeto, uma vaga ou uma ideia? Me chame no WhatsApp ou por e-mail.';

  @override
  String get stat_years => 'anos de experiência';

  @override
  String get stat_products => 'produtos SaaS';

  @override
  String get stat_packages => 'pacotes no pub.dev';

  @override
  String get skill_mobile => 'Mobile e Web';

  @override
  String get skill_backend => 'Back-end e Bancos';

  @override
  String get skill_payments => 'Pagamentos e Fiscal';

  @override
  String get skill_infra => 'Infra e Ferramentas';

  @override
  String get tag_product => 'Produto comercial';

  @override
  String get tag_package => 'Pacote open source';

  @override
  String get status_production => 'Em produção';

  @override
  String get status_development => 'Em desenvolvimento';

  @override
  String get status_published => 'Publicado';

  @override
  String get open_site => 'Visitar site';

  @override
  String get open_pubdev => 'Ver no pub.dev';

  @override
  String get open_github => 'Ver no GitHub';

  @override
  String get copied => 'Copiado para a área de transferência!';

  @override
  String get p_checkout =>
      'Aplicativo de autoatendimento para maquininhas Smart POS (PagSeguro Moderninha Smart2). O cliente escaneia os produtos, escolhe a forma de pagamento e paga sozinho, em minimercados de condomínio sem atendente. Pensado para hardware simples: sem animações pesadas e com botões grandes.';

  @override
  String get p_preco =>
      'Painel administrativo e tabloide de ofertas para lojas com PDV: produtos, preços, estoque, dados fiscais, usuários, empresas, lojas, pagamentos e relatórios. Roda em Android e Web, com API em Laravel e MariaDB.';

  @override
  String get p_bridge =>
      'SaaS que emite NFC-e e NF-e via SEFAZ para lojistas, com painel próprio, API REST documentada em três idiomas, numeração fiscal atômica, contingência offline, cobrança por plano e painéis com gráficos interativos.';

  @override
  String get p_responsive =>
      'Plugin Flutter 100% Dart para responsividade: medidas proporcionais à tela, escala de fonte com acessibilidade e adaptação automática de layouts em Android, iOS, Web e Desktop. Usado em todos os meus apps.';

  @override
  String get p_pagseguro =>
      'Plugin Flutter (não oficial) para o PlugPagServiceWrapper da PagSeguro: pagamentos, estornos, recibos, parcelamento e eventos da maquininha Smart no Android. Base do Poupa Checkout.';

  @override
  String get view_projects => 'Ver projetos';

  @override
  String get hl_checkout =>
      'Atende lojas sem funcionário|Leitura de código de barras e pagamento no próprio terminal|Feito para hardware simples';

  @override
  String get hl_preco =>
      'Produtos, preços, estoque e tabloide num só painel|Dados fiscais e relatórios por loja|Android e Web com a mesma base de código';

  @override
  String get hl_bridge => 'Emissão de NFC-e via SEFAZ|Numeração fiscal sem repetição e contingência offline|API documentada em 3 idiomas';

  @override
  String get hl_responsive =>
      'Medidas proporcionais à tela e escala de fonte|Respeita a fonte do sistema (acessibilidade)|Android, iOS, Web e Desktop';

  @override
  String get hl_pagseguro => 'Pagamento, estorno e recibo na maquininha|Parcelamento e eventos do terminal|Testado em maquininhas reais';

  @override
  String get available => 'Aberto a novas oportunidades';

  @override
  String get profile_alt => 'Foto de Takeo';

  @override
  String get language_pt => 'Mudar para Português';

  @override
  String get language_en => 'Switch to English';

  @override
  String get skill_mobile_sub => 'Apps Android e Web a partir de um único código.';

  @override
  String get skill_backend_sub => 'APIs, regras de negócio e bancos de dados.';

  @override
  String get skill_payments_sub => 'Maquininhas Smart POS, checkout e emissão fiscal.';

  @override
  String get skill_infra_sub => 'Servidores, deploy e ferramentas do dia a dia.';

  @override
  String get form_title => 'Envie uma mensagem';

  @override
  String get form_name => 'Seu nome';

  @override
  String get form_email => 'Seu e-mail';

  @override
  String get form_message => 'Mensagem';

  @override
  String get form_message_hint => 'Conte um pouco sobre o projeto ou a vaga...';

  @override
  String get form_consent => 'Concordo em enviar estes dados ao Takeo para receber uma resposta à minha mensagem.';

  @override
  String get form_privacy =>
      'Seus dados são usados só para responder e não ficam guardados neste site. A mensagem chega por e-mail (Gmail).';

  @override
  String get form_send => 'Enviar mensagem';

  @override
  String get form_sending => 'Enviando...';

  @override
  String get form_required => 'Campo obrigatório';

  @override
  String get form_email_invalid => 'Informe um e-mail válido';

  @override
  String get form_message_short => 'Escreva pelo menos 10 caracteres';

  @override
  String get privacy_policy => 'Política de Privacidade';

  @override
  String get form_consent_required => 'É preciso concordar para enviar';

  @override
  String get form_success_title => 'Mensagem enviada!';

  @override
  String get form_success_text => 'Obrigado pelo contato. Vou responder para o e-mail que você informou.';

  @override
  String get form_send_another => 'Enviar outra mensagem';

  @override
  String get form_error_generic => 'Não foi possível enviar agora. Tente pelo WhatsApp ou por e-mail.';

  @override
  String get form_error_rate => 'Muitas mensagens em pouco tempo. Tente de novo mais tarde ou use o WhatsApp.';

  @override
  String get or_direct => 'Ou fale direto:';

  @override
  String get experience => 'Experiência';

  @override
  String get experience_title => 'Minha trajetória';

  @override
  String get exp1_period => '2026 – hoje';

  @override
  String get exp1_role => 'Desenvolvedor de Software, sistema de PDV';

  @override
  String get exp1_company => 'Visual Mix Tecnologia para o Varejo';

  @override
  String get exp1_text =>
      'PDV de varejo de grande escala: pagamentos (TEF), regras fiscais, integrações e periféricos. Modernização de sistemas legados de Delphi 6 para Delphi 13.';

  @override
  String get exp2_period => '2024 – 2026';

  @override
  String get exp2_role => 'Desenvolvedor Full-stack / Mobile';

  @override
  String get exp2_company => 'Projetos independentes';

  @override
  String get exp2_text =>
      'Criei o Poupa Preço, o Poupa Checkout e o Bridge Fiscal: apps Flutter, APIs em Laravel e integração com Smart POS PagSeguro.';

  @override
  String get exp3_period => '2017 – 2024';

  @override
  String get exp3_role => 'Analista de Sistemas';

  @override
  String get exp3_company => 'Peralta Distribuidora de Alimentos';

  @override
  String get exp3_text =>
      'Apps em Flutter, APIs em Laravel, sistemas web e desktop em Delphi, e administração de SQL Server e Oracle. Comecei na infraestrutura e no suporte.';

  @override
  String get exp4_period => '2013 – 2016';

  @override
  String get exp4_role => 'Supervisor de Informática';

  @override
  String get exp4_company => 'Didier Aron Empreendimentos e Serviços';

  @override
  String get exp4_text => 'Infraestrutura, suporte técnico, comércio eletrônico e implantação de software.';

  @override
  String get exp_more => 'Quer ver o currículo completo? Baixe o PDF ou acesse o LinkedIn.';

  @override
  String get theme_to_light => 'Mudar para o tema claro';

  @override
  String get theme_to_dark => 'Mudar para o tema escuro';

  @override
  String get whatsapp_fab => 'Falar no WhatsApp';

  @override
  String get exp_story_label => 'Como tudo começou';

  @override
  String get exp_tag_automation => 'Automação';

  @override
  String get exp_story =>
      'Antes de virar profissão, era curiosidade: desde a adolescência eu criava scripts para automatizar tarefas e montava sites com HTML, Photoshop e CorelDRAW. Também fiz planilhas em VBA para ajudar na administração de empresas. Essa vontade de automatizar o que é repetitivo virou carreira e ainda guia a forma como eu trabalho.';

  @override
  String get exp_story_sub => 'Curiosidade que virou profissão';

  @override
  String get tag_opensource => 'Código aberto';

  @override
  String get p_portfolio =>
      'Este site: portfólio em Flutter Web com tema claro e escuro, português e inglês e formulário de contato com envio por e-mail. Sem cookies nem rastreadores, e o código está aberto.';

  @override
  String get hl_portfolio => 'Flutter Web com responsive_pro|Formulário em PHP que não guarda os dados|Sem cookies nem rastreadores (LGPD)';
}
