<!-- Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde -->
# Portfólio · Takeo Dev

[![Site](https://img.shields.io/badge/site-takeodev.com-1769E8)](https://www.takeodev.com/)
[![Flutter Web](https://img.shields.io/badge/Flutter-Web-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Licença](https://img.shields.io/badge/licen%C3%A7a-MIT-green)](LICENSE)

<p align="center">
  <a href="https://www.takeodev.com/">
    <img src="web/icons/Icon-192.png" alt="Portfólio Takeo Dev" width="120">
  </a>
</p>

---

**Portfólio** profissional de **Fernando Takeo Miyaji**, desenvolvedor Full-stack / Flutter, feito em
**Flutter Web** e publicado em <https://www.takeodev.com/>.

> 🔓 Código aberto para quem quiser ver como o site é feito. Não há cookies, rastreadores nem requisições a terceiros.

---

## <span id="sumario"></span> 📘 Sumário

- [Sobre](#1-sobre)
- [Recursos](#2-recursos)
- [Tecnologias](#3-tecnologias)
- [Como Executar](#4-executar)
    - [Rodar e Testar](#4-1-rodar)
    - [Publicar](#4-2-publicar)
- [Estrutura do Projeto](#5-estrutura)
- [Notas Importantes](#6-notas-importantes)
- [Desenvolvedor](#7-desenvolvedor)
- [Licença](#8-licenca)
- [Contribuições](#9-contribuicao)

---

## <span id="1-sobre"></span> 🎯 Sobre

O objetivo do portfólio é mostrar, de forma simples e direta, do que sou capaz:

- Apresentação, tecnologias, projetos, experiência e contato em uma única página
- Projetos reais, como o Poupa Checkout, o Poupa Preço, o Bridge Fiscal e o pacote
  [responsive_pro](https://pub.dev/packages/responsive_pro)
- Currículo para baixar e link para o LinkedIn, sem repetir tudo o que já está lá
- Código aberto, para quem quiser conferir a qualidade do que eu escrevo

---

## <span id="2-recursos"></span> ✨ Recursos

- 🎨 **Tema claro e escuro:** segue o sistema do visitante e o botão do topo alterna. A escolha não é gravada no navegador.
- 🌎 **Português e inglês:** textos em `.arb`, idioma inicial pelo navegador.
- 📱 **Responsivo:** de 390 px a telas largas, com o pacote [responsive_pro](https://pub.dev/packages/responsive_pro).
- ♿ **Acessível:** leitores de tela recebem menu, seções e rodapé como marcos, títulos em níveis, imagens com descrição e o conteúdo
  completo mesmo antes de rolar. Contraste mínimo 4,5:1 (testado nos dois temas), foco e ativação por teclado, alvos de toque grandes
  e respeito a "reduzir movimento". Não há áudio nem vídeo, então nada depende de som (quem não ouve usa o site por inteiro).
- 🔒 **Privacidade (LGPD):** sem cookies e sem rastreadores. Fonte, CanvasKit e ícones saem do próprio site.
  Política em [web/privacidade.html](web/privacidade.html).
- ✉️ **Formulário de contato:** envia o e-mail por SMTP pelo servidor, sem guardar nada
  ([server/contact.php](server/contact.php)). Tem checagem de origem, limite de envios, consentimento e proteção contra
  injeção de cabeçalhos.
- 🧭 **Linha do tempo curta:** anos de experiência calculados a partir de uma data inicial (`kCareerStart`), para nunca ficarem
  desatualizados.
- 🧭 **Tour guiado:** botão no topo que percorre o site em 10 passos, com setas do teclado e `Esc`. Só abre quando o visitante pede e não guarda nada.
- ⌨️ **Paleta de comandos:** `Ctrl+K` (ou `Cmd+K`) abre uma busca para ir a uma seção, trocar tema e idioma, baixar o currículo e abrir os links.
- ✨ **Abertura animada:** o logotipo é desenhado traço a traço e pode ser pulado por toque ou tecla.

---

## <span id="3-tecnologias"></span> 🧰 Tecnologias

| Área          | Uso                                                   |
|---------------|-------------------------------------------------------|
| Front-end     | Flutter 3 (Web, CanvasKit), Dart, Provider            |
| Layout        | responsive_pro, flutter_svg                           |
| Textos        | `.arb` (pt e en), `flutter gen-l10n`                  |
| Formulário    | PHP 8 (SMTP com TLS), sem banco de dados              |
| Servidor      | Nginx                                                 |

---

## <span id="4-executar"></span> 🚀 Como Executar

### <span id="4-1-rodar"></span> ▶️ Rodar e Testar

``` bash
flutter pub get
flutter gen-l10n
flutter run -d chrome
flutter test
```

### <span id="4-2-publicar"></span> 📦 Publicar

``` bash
flutter build web --release --no-web-resources-cdn --wasm
```

O `--no-web-resources-cdn` é obrigatório: sem ele o site busca arquivos no Google e expõe o IP do visitante.
O `--wasm` gera a versão WebAssembly (mais rápida no Chrome) com a versão JavaScript como reserva para os outros navegadores.
Detalhes do servidor e do formulário em [server/README.md](server/README.md).

---

## <span id="5-estrutura"></span> 🗂 Estrutura do Projeto

``` text
lib/
  brain/      constantes, controladores (seção, tema, idioma) e funções
  theme/      cores, degradês, formas e estilos de texto (fonte única da aparência)
  ui/         telas: home, abertura (splash), barra do topo, rodapé, menu lateral
  widgets/    componentes reutilizáveis (botão, cards, linha do tempo, formulário...)
  l10n/       textos em português e inglês
server/       endpoint PHP do formulário e instruções de publicação
tool/         gerador do desenho do logotipo exibido enquanto o site carrega (`python tool/gen_boot_logo.py`)
test/         testes de layout (390, 820 e 1440 px, claro e escuro) e do formulário
web/          index.html, ícones e páginas da política de privacidade
```

---

## <span id="6-notas-importantes"></span> 📝 Notas Importantes

- O arquivo real de configuração do e-mail (`server/contact.env`) **nunca** é versionado.
  Use `server/contact.env.example` como modelo.
- O formulário só envia no servidor com PHP. Com `flutter run` o endereço `/api/contact.php` não existe e o envio falha.
- Histórico de mudanças em [CHANGELOG.md](CHANGELOG.md).

---

## <span id="7-desenvolvedor"></span> 👨‍💻 Desenvolvedor

<p align="center">
  <a href="https://www.takeodev.com/">
    <img src="assets/images/profile.webp" width="120" height="120" alt="Foto de Perfil">
  </a>
  <br>
  <b>Fernando Takeo Miyaji</b>
  <br>
  <a href="https://www.linkedin.com/in/takes/">LinkedIn</a> · <a href="https://github.com/takeodev">GitHub</a>
</p>

---

## <span id="8-licenca"></span> ⚖️ Licença

O **código** é MIT © 2026 **Fernando Takeo Miyaji** ([LICENSE](LICENSE)).
O **conteúdo pessoal** (foto, textos, currículo, logotipo "FTM Takeo" e identidade visual) tem todos os direitos reservados.
Fontes, ícones e bandeiras de terceiros estão em [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).

---

## <span id="9-contribuicao"></span> ⭐ Contribuições

Sugestões e Pull Requests são sempre Bem Vindos!
Se gostou do projeto, considere dar uma estrela no **[GitHub](https://github.com/takeodev/portfolio_takeo)**.

<!-- Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99 -->
