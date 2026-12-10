<!-- Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde -->
# Changelog Portfolio Takeo

## 1.1.0 (em desenvolvimento)

- [Fix] "**mailMime**" (server/contact.php): quebras de linha "_CRLF_" no corpo (antes "~~_LF_~~"), o Gmail não encerrava o "_DATA_" (502)
- [Add] Seções "**SkillsScreen**", "**ProjectsScreen**" e "**ContactScreen**" (antes eram 3 cópias da introdução).
- [Add] "**ProjectCard**": Poupa Checkout, Poupa Preço, Bridge Fiscal, "_responsive_pro_" e "_pagseguro_smart_" com status, tags e link.
- [Add] "**StatBadge**": números de destaque na introdução.
- [Remove] Projetos e certificados de exemplo do template, controllers "**GetX**" e dependências "_get_", "_photo_view_" e "_google_fonts_".
- [Improve] Fonte "_Geist_" embutida ("~~_Open Sans via Google Fonts_~~"): sem requisição a CDN de terceiros (LGPD).
- [Improve] Título de "_Projetos_" e etiquetas: "_Produto comercial_" x "_Pacote open source_" (nem tudo é código aberto).
- [Improve] Textos das novas seções em pt-BR e en; aviso de cópia traduzido.
- [Improve] "**index.html**": título, descrição e nome do app.
- [Fix] "**ProfileImage**" e "**MenuButton**": caminho do asset ("~~_images/_~~" => "_assets/images/_").
- [Fix] "**StyleButton**": alinhado à esquerda e sem ocupar a largura toda dentro de "**Wrap**".
- [Fix] "**PagePadding**": espaço no topo de todas as seções (título não fica sob a barra de navegação).
- [Fix] "**HomeScreen**": no fim da página a última seção (_Contatos_) fica selecionada.
- [Fix] "**FooterView**": menu acima do nome em telas menores (antes sobrepunha o nome).
- [Add] "**TopBar**": barra fixa translúcida (logo, seções com destaque da atual, idiomas e WhatsApp); menu lateral em telas menores.
- [Add] "**OutlineButton**" e botão "_Ver projetos_" na introdução; texto "_Sobre_" mais curto.
- [Add] "**ProjectCard**": três destaques por projeto ("**highlights**").
- [Add] "**FadeSlideIn**": seções aparecem suavemente ao rolar.
- [Add] Ícones do app, favicon e imagem de compartilhamento ("_og.png_") a partir do logotipo; "**manifest.json**" com nome e cores.
- [Improve] "**index.html**": descrição, "_Open Graph_", idioma e cor do tema.
- [Improve] Idioma inicial segue o navegador ("_pt_" => "_pt-BR_", demais => "_en-US_").
- [Upgrade] "**responsive_pro**": "~~_1.2.3_~~" => "_1.3.0_".
- [Improve] "**NaviButton**": sublinhado em gradiente na seção atual, sem variar o tamanho do texto.
- [Add] "**ContactForm**": formulário de contato (nome, e-mail, mensagem, consentimento LGPD) com validação ao sair do campo e trava de duplo envio.
- [Add] "**ContactApi**" e "server/contact.php": envio por SMTP no servidor (credenciais fora do site), com limite de envios, checagem de origem e nada gravado.
- [Add] "server/README.md": senha do e-mail, publicação e migração de servidor.
- [Fix] Textos: "~~_produtos SaaS no ar_~~" => "_produtos SaaS_" e numeração fiscal do Bridge Fiscal em inglês.
- [Fix] LGPD: "_canvaskit_" e fontes reserva servidos pelo próprio site (antes vinham de "_gstatic.com_"); emoji trocado por ícone.
- [Add] "**SkillCard**": cards de tecnologias com ícone em gradiente, destaque da tecnologia principal e luz que segue o mouse.
- [Improve] Ícone da aba, do app e "favicon.ico" com versão compacta do logotipo ("_FTM_"), legível em 16-48 px.
- [Add] "**AppTheme**" (lib/theme/app_theme.dart): cores ("**AppColors**"), gradientes, raios, sombras e estilos de texto ("**context.text**") centralizados.
- [Add] "**AppButton**" e "**AppCard**": botão (primário com gradiente / contornado) e card únicos, com hover, foco e "**Semantics**".
- [Add] "**IntroSplash**": abertura com o logotipo desenhado traço a traço (contornos em "**logo_contours.dart**"), pulo por toque/tecla e sem "reduzir movimento".
- [Improve] Fontes maiores em todo o site, com piso de tamanho no celular.
- [Improve] Paleta mais azulada e menos cinza; botão com sombra suave no lugar do duplo brilho.
- [Improve] "**SelectionArea**": textos selecionáveis; acessibilidade com "**Semantics**" em botões, links e imagens.
- [Improve] "**SectionController**": posição das seções medida a cada rolagem ("**getOffsetToReveal**"); seção atual correta no menu.
- [Improve] "**FadeSlideIn**": animação quando a seção entra na tela.
- [Improve] "**whatsAppUri**": mensagem codificada com "**Uri.encodeComponent**" (antes quebrava quebras de linha).
- [Improve] Tela de carregamento no "**index.html**" até o primeiro quadro do Flutter.
- [Improve] Assets: só as bandeiras "_br_" e "_us_" ("_assets/flags/_" tinha ~4 MB não usados).
- [Remove] "**SplashScreen**" com espera fixa, "**LoadingText**", "**MenuButton**", "**StyleButton**" e "**OutlineButton**".
- [Improve] Tempo da abertura ("**SplashScreen**") de 3 s para 2,2 s.
- [Improve] "server/contact.php": e-mail recebido em HTML no padrão do Bridge Fiscal (cabeçalho, dados, mensagem, botão "_Responder por e-mail_") com versão em texto.
- [Add] "**ContactForm**" ativado em produção (teste de envio real pelo Gmail em pt-BR).
- [Add] Páginas "_privacidade.html_" e "_privacy.html_" (Política de Privacidade, LGPD) e "**PrivacyLink**" no formulário e no rodapé.
- [Add] Bandeiras de idioma nas páginas da Política de Privacidade.
- [Add] "**yearsOfExperience**" e "**kCareerStart**": anos de experiência calculados a partir de uma data inicial ("~~_10+_~~" fixo).
- [Improve] "server/contact.php": e-mail avisa que o endereço do visitante não foi confirmado.
- [Add] "_PostgreSQL_" em Back-end e Bancos.
- [Fix] "server/contact.php": nova tentativa automática quando o Gmail derruba a conexão.
- [Add] "**ExperienceScreen**" e "**TimelineItem**": linha do tempo curta (4 etapas, formação, currículo e LinkedIn) e item "_Experiência_" no menu.
- [Fix] "**TopBar**": links das seções encolhem em vez de estourar a largura ("_FittedBox_").
- [Add] Tema claro e escuro ("**ThemeController**", "**AppColors**" dinâmico): segue o sistema do visitante e o botão do topo alterna, sem gravar nada no navegador.
- [Improve] Botão do WhatsApp como "**FloatingActionButton**" no canto inferior direito; o topo ganha o botão de tema.
- [Remove] Formação acadêmica da seção "_Experiência_".
- [Add] "**ExperienceScreen**": bloco "_Como tudo começou_" (automação, scripts, VBA e web design) antes da linha do tempo, em pt-BR e en.
- [Improve] "**ExperienceScreen**": bloco "_Como tudo começou_" usa o "**SkillCard**" (novo parâmetro "**text**").
- [Add] "**Project**": projeto "_Portfólio_" (repositório no GitHub) e etiqueta "_Código aberto_" ("**openSource**").
- [Improve] "_README.md_" do portfólio (antes era o do pacote "_responsive_pro_") e "_server/README.md_" sem endereço do servidor.
- [Add] Assinatura (hash) do dono no início e no fim de todos os arquivos do projeto.
- [Improve] Favicon da aba: "_T_" em degradê sobre fundo transparente (antes o logotipo com fundo preto, sem definição em 16 px).
- [Fix] Ícones de LinkedIn, GitHub e WhatsApp: "**BrandIcon**" (SVG embutido) no lugar da fonte de ícones, que perdia os glifos no build.
- [Fix] Texto em degradê e botões primários no tema claro ("**ShaderMask**" com "_srcIn_", texto do botão em branco).
- [Remove] Arquivos do site antigo (about, book e menu, css, js, fonts, images) do servidor.

## 1.0.0+1

- [Release] Primeiro Release.

<!-- Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99 -->
