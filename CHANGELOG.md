<!-- Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde -->
# Changelog Portfolio Takeo

## Alterações Futuras

- [Add] Galeria de capturas de tela nos cards dos projetos (sem dados reais de clientes).
- [Add] Mensagem no console do navegador com o link do GitHub e o contato.
- [Improve] Anel de foco do teclado mais visível em botões, links e campos.
- [Add] Botão "Ouvir esta página" com as vozes do próprio aparelho, sem enviar dados a terceiros.
- [Improve] Testes de leitor de tela (TalkBack e VoiceOver) e de navegadores (Firefox e Safari).
- [Add] Certificados e cursos na linha do tempo, quando houver.

## 1.0.1+2 (em desenvolvimento)

- [Add] "**TourGuide**" ("_lib/ui/tour/tour_guide.dart_"): tour guiado de 10 passos, com foco animado, cartão e setas/"_Esc_" do teclado.
- [Add] "**TourId**" e "**tourKeys**" ("_lib/brain/tour.dart_"): partes da página que o tour destaca.
- [Add] "**TopBar**": botão "_Tour guiado_" (nada é guardado no navegador, o tour só abre quando o visitante pede).
- [Add] Textos "_tour_*_" em português e inglês e "_test/tour_test.dart_".
- [Improve] "**TourGuide**": ao terminar, pular ou fechar com "_Esc_", a página volta ao início.
- [Fix] Nginx: "_Cache-Control: no-cache_" em JS, wasm, HTML e JSON, para o navegador sempre revalidar a versão do site.
- [Add] "**CommandPalette**" ("_lib/ui/palette/command_palette.dart_"): paleta de comandos com busca sem acento, setas, "_Enter_" e "_Esc_".
- [Add] "**HomeScreen**": atalho "_Ctrl+K_" / "_Cmd+K_" abre a paleta em qualquer ponto da página.
- [Add] "**TopBar**" e "**CustomDrawer**": botão de busca (tela larga) e item do menu lateral (celular) abrem a paleta.
- [Add] Textos "_palette_*_" em português e inglês e "_test/palette_test.dart_".
- [Add] "THIRD_PARTY_LICENSES.md": licenças de terceiros (Geist, Font Awesome Free, bandeiras, pacotes) e aviso de conteúdo pessoal.
- [Improve] "_README.md_": seção "_Licença_" separa o código (MIT) do conteúdo pessoal (direitos reservados).
- [Improve] Repositório renomeado para "_portfolio_takeo_": link do projeto "_Portfólio_" e do README atualizados.
- [Remove] "**index.html**": marca de carregamento (ficam só o fundo e a abertura do logotipo).
- [Add] Acessibilidade: "**SemanticsBinding.ensureSemantics**" em "**main**" (leitor de tela sem passo extra) e marcos "**SemanticsRole**".
- [Add] "**HomeScreen**" e "**TopBar**": menu como "_navigation_", cada seção como "_region_" nomeada e rodapé como "_contentInfo_".
- [Add] "**SectionTitle**" e "**IntroductionScreen**": títulos com "**headingLevel**" (1 na apresentação, 2 nas seções).
- [Add] "**AppGradients.text**": degradê de texto com contraste AA; "**accent**" e "**warning**" do tema claro mais escuros.
- [Add] "test/accessibility_test.dart": contraste AA das cores de texto, marcos, nome único do botão de tema e conteúdo lido sem rolar.
- [Fix] "**FadeSlideIn**": seções ainda não rolada ficavam vazias para leitores de tela ("**alwaysIncludeSemantics**").
- [Fix] Botão de tema: nome lido duas vezes ("**Tooltip**" com "**excludeFromSemantics**").
- [Fix] Bandeiras de idioma: "**InkWell**" no lugar de "~~GestureDetector~~" (foco e ativação por teclado).
- [Fix] "**TopBar**": rótulo do botão de menu traduzido ("~~_Menu_~~" => "_Abrir menu_" / "_Open menu_").
- [Improve] "**IntroSplash**" e "**index.html**": o logotipo é desenhado já na abertura da página (sem tela preta) e o Flutter continua.
- [Add] "tool/gen_boot_logo.py" e "**bootElapsedMs**": geram o desenho do "_index.html_" e sincronizam o tempo com o Flutter.
- [Improve] Publicação com "_--wasm_" (WebAssembly; JS como reserva): primeiro quadro cerca de 1 s mais rápido e 0,3 MB menos no Chrome.
- [Improve] Nginx: ".mjs" servido como "_application/javascript_" (exigido pela versão "_--wasm_").
- [Improve] Nginx: "_Brotli_" estático (nível 11) para JS, "_wasm_", fontes e JSON (_main.dart.js_ 927 => 706 KB; motor 2,0 => 1,5 MB).
- [Improve] Nginx: "_gzip_" para JS, "_wasm_", JSON, SVG e fontes (_main.dart.js_ 3,2 => 0,95 MB; _canvaskit.wasm_ 7,3 => 2,9 MB).
- [Improve] "**IntroSplash**": duração de "~~_2,8 s_~~" => "_3 s_".
- [Improve] Nginx: cache de "_7 dias_" para imagens e ícones e "_30 dias_" para fontes.
- [Improve] "_profile.png_" (1,2 MB) => "_profile.webp_" (640 px).
- [Improve] "_logo.webp_" (140 KB) reduzido para 1100 px, o dobro do maior tamanho exibido.
- [Remove] Pacote "_font_awesome_flutter_" (3 fontes): ícones passam a ser "_Material Icons_".
- [Improve] "**showToast**" (lib/widgets/toast.dart): aviso curto de cópia, no lugar do "~~_AnimatedToast_~~" com fila.
- [Remove] "**showMessage**" (sem uso) de "lib/brain/functions.dart".
- [Remove] "_assets/icons_" e 252 bandeiras sem uso ("_assets/flags_"), todas de terceiros e fora do site.

## 1.0.0+1

- [Add] Seções "**IntroductionScreen**", "**SkillsScreen**", "**ProjectsScreen**", "**ExperienceScreen**" e "**ContactScreen**" (pt/en).
- [Add] "**TopBar**": barra fixa translúcida com logotipo, seções (a atual em destaque), idiomas e tema; menu lateral em telas menores.
- [Add] "**IntroSplash**": abertura com o logotipo desenhado traço a traço, com pulo por toque/tecla e sem "_reduzir movimento_".
- [Add] "**ProjectCard**": projetos com status, etiquetas, destaques e link (Poupa Checkout, Preço, Bridge Fiscal, "_responsive_pro_").
- [Add] "**ProjectCard**": "_pagseguro_smart_" e "_Portfólio_" (GitHub), com etiqueta "_Código aberto_" ("**openSource**").
- [Add] "**SkillCard**": cards de tecnologias com ícone em gradiente, destaque da principal e luz que segue o mouse.
- [Add] "**TimelineItem**": linha do tempo curta, bloco "_Como tudo começou_" e botões de currículo e LinkedIn.
- [Add] "**StatBadge**": números de destaque na introdução; "**yearsOfExperience**" calcula os anos a partir de "**kCareerStart**".
- [Add] "**ContactForm**" e "**ContactApi**": formulário com consentimento LGPD, validação ao sair do campo e trava de duplo envio.
- [Add] "server/contact.php": envio por SMTP no servidor (credenciais fora do site), com limite de envios e checagem de origem.
- [Add] "server/contact.php": e-mail recebido em HTML no padrão do Bridge Fiscal, com versão em texto e aviso de e-mail não confirmado.
- [Add] "server/README.md": senha do e-mail, publicação e migração de servidor.
- [Add] Tema claro e escuro ("**ThemeController**"): segue o sistema do visitante, o botão do topo alterna e nada é gravado no navegador.
- [Add] "**AppTheme**": cores ("**AppColors**"), gradientes, raios, sombras e estilos de texto ("**context.text**") centralizados.
- [Add] "**AppButton**" e "**AppCard**": botão (primário / contornado) e card únicos, com hover, foco e "**Semantics**".
- [Add] "**BrandIcon**": ícones de LinkedIn, GitHub e WhatsApp em SVG embutido.
- [Add] Botão do WhatsApp como "**FloatingActionButton**" no canto inferior direito.
- [Add] "**FadeSlideIn**": seções aparecem suavemente ao rolar.
- [Add] Política de Privacidade ("_privacidade.html_", "_privacy.html_") com bandeiras de idioma e "**PrivacyLink**" no formulário e rodapé.
- [Add] LGPD: fonte "_Geist_", "_canvaskit_" e fontes reserva servidos pelo próprio site, sem requisição a terceiros.
- [Add] Acessibilidade: "**SelectionArea**" e "**Semantics**" em botões, links e imagens.
- [Add] Idioma inicial pelo navegador ("_pt_" => "_pt-BR_", demais => "_en-US_").
- [Add] "**SectionController**": seção atual do menu medida a cada rolagem ("**getOffsetToReveal**").
- [Add] Ícones do app, favicon ("_T_" em gradiente sobre fundo transparente), imagem de compartilhamento ("_og.png_") e "**manifest.json**".
- [Add] "**index.html**": título, descrição, "_Open Graph_", cor do tema e tela de carregamento até o primeiro quadro do Flutter.
- [Add] Tecnologias: "_PostgreSQL_" em Back-end e Bancos.
- [Add] "**responsive_pro**" "_1.3.0_" no layout, com piso de fonte no celular.
- [Add] Testes de layout (390, 820 e 1440 px, claro e escuro), de formulário e de experiência.
- [Add] "_README.md_" do portfólio, no padrão do "_responsive_pro_".
- [Add] Assinatura (hash) do dono no início e no fim de todos os arquivos do projeto.

<!-- Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99 -->
