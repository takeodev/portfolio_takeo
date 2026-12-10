<!-- Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde -->
# Portfólio · Takeo Dev

Portfólio profissional de **Fernando Takeo Miyaji** (desenvolvedor Full-stack / Flutter), feito em Flutter Web.

**Site:** <https://www.takeodev.com/> · **LinkedIn:** <https://www.linkedin.com/in/takes/>

<p align="center">
  <img src="web/og.png" alt="Prévia do portfólio" width="640">
</p>

## O que tem aqui

- Seções de apresentação, tecnologias, projetos, experiência e contato, com abertura animada do logotipo.
- Tema claro e escuro (segue o sistema; o botão do topo alterna) e site em português e inglês.
- Responsivo de 390 px a telas largas, usando o pacote
  [responsive_pro](https://pub.dev/packages/responsive_pro), também de minha autoria.
- Acessível: rótulos para leitores de tela, foco por teclado, alvos de toque grandes e respeito a "reduzir movimento".
- Privacidade (LGPD): sem cookies, sem rastreadores e sem requisições a terceiros (fonte, CanvasKit e ícones saem do próprio site).
  A escolha de tema não é gravada no navegador. Política em [web/privacidade.html](web/privacidade.html).
- Formulário de contato que envia o e-mail por SMTP pelo servidor, sem guardar nada
  ([server/contact.php](server/contact.php)): checagem de origem, limite de envios, consentimento e proteção contra injeção de cabeçalhos.
- Anos de experiência calculados a partir de uma data inicial ("kCareerStart"), para nunca ficarem desatualizados.

## Tecnologias

Flutter 3 (Web, CanvasKit), Dart, Provider, responsive_pro, flutter_svg, textos em `.arb` (pt e en), PHP 8 para o formulário, Nginx.

## Estrutura

```
lib/
  brain/      constantes, controladores (seção, tema, idioma) e funções
  theme/      cores, degradês, formas e estilos de texto (fonte única da aparência)
  ui/         telas: home, abertura (splash), barra do topo, rodapé, menu lateral
  widgets/    componentes reutilizáveis (botão, cards, linha do tempo, formulário...)
  l10n/       textos em português e inglês
server/       endpoint PHP do formulário e instruções de publicação
test/         testes de layout (390, 820 e 1440 px, claro e escuro) e do formulário
web/          index.html, ícones e páginas da política de privacidade
```

## Como rodar

```
flutter pub get
flutter gen-l10n
flutter run -d chrome
flutter test
```

## Como publicar

```
flutter build web --release --no-web-resources-cdn
```

O `--no-web-resources-cdn` é obrigatório: sem ele o site busca arquivos no Google e expõe o IP do visitante.
Detalhes do servidor e do formulário em [server/README.md](server/README.md).
O arquivo real de configuração do e-mail (`server/contact.env`) nunca é versionado; veja `server/contact.env.example`.

## Histórico

Veja o [CHANGELOG](CHANGELOG.md).

<!-- Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99 -->
