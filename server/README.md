<!-- Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde -->
# Servidor do portfólio (takeodev.com)

## O que fica onde

| Local (projeto) | Servidor | Conteúdo |
|---|---|---|
| `build/web/` | `/var/www/takeodev/` | Site (gerado pelo Flutter) |
| `server/contact.php` | `/var/www/takeodev/api/contact.php` | Recebe o formulário e envia o e-mail |
| `server/contact.env` | `/etc/takeodev/contact.env` | Configuração de SMTP **com a senha** |
| não está no projeto | `/var/www/takeodev/files/` | Currículos em PDF e logo: **nunca apagar** |

- Servidor: VPS própria com Nginx + PHP 8.3 FPM (endereço e acesso ficam só nas anotações locais do dono).
- Backups feitos antes de cada publicação: `/root/backups/takeodev_*.tar.gz`.
- `server/contact.env` está no `.gitignore`. Nunca copie esse arquivo para `web/` ou `build/`: ele ficaria público.

## Senha do e-mail

É uma **senha de app** do Gmail (`takeo.dev@gmail.com`), não a senha da conta. Exige a verificação em 2 etapas.

1. Gere em https://myaccount.google.com/apppasswords (nome sugerido: `Portfolio`).
2. Cole em `SMTP_PASS=` no arquivo `server/contact.env`, sem espaços.
3. Envie o arquivo ao servidor (comandos abaixo).

Para trocar a senha, revogue a antiga na mesma página e repita os passos. Trocar a senha da conta Google também revoga as senhas de app.

```
scp server/contact.env root@SERVIDOR:/etc/takeodev/contact.env
ssh root@SERVIDOR "chown root:www-data /etc/takeodev/contact.env && chmod 640 /etc/takeodev/contact.env"
```

## Publicar o site

```
flutter build web --release --no-web-resources-cdn
```

O `--no-web-resources-cdn` é obrigatório: sem ele o site busca arquivos no Google e expõe o IP do visitante (LGPD).
Faça backup no servidor e copie o conteúdo de `build/web/` por cima de `/var/www/takeodev/`, sem apagar `files/` e `api/`.
Para publicar sem o formulário: `flutter build web --release --no-web-resources-cdn --dart-define=CONTACT_FORM=false`.

## Migrar para outro servidor

1. Instale Nginx e PHP-FPM 8.1 ou superior, com as extensões `openssl` e `mbstring`. A saída para `smtp.gmail.com:465` precisa estar liberada.
2. Copie `/var/www/takeodev/` inteiro (inclui `files/` e `api/`) e dê a posse a `www-data`.
3. Crie a pasta da configuração e envie o `contact.env`, como acima:
   `install -d -o root -g www-data -m 750 /etc/takeodev`
4. Copie o arquivo `/etc/nginx/sites-available/takeodev` (ajuste o socket do PHP) e recarregue o Nginx.
5. Aponte o DNS do domínio para o novo IP e emita o certificado: `certbot --nginx -d takeodev.com -d www.takeodev.com`.
6. Se o domínio mudar, ajuste `ALLOWED_ORIGINS` no `contact.env`, os links em `lib/brain/constants.dart` e as tags `og:` em `web/index.html`.
7. Envie uma mensagem de teste pelo formulário.

## Se o formulário não enviar

Veja `/var/log/nginx/takeodev_error.log` e procure `contact:`.

| Mensagem | Causa provável |
|---|---|
| `SMTP unexpected reply: 535` | Senha de app errada ou revogada |
| `SMTP connect failed` | Porta 465 bloqueada |
| `missing config` | `contact.env` ausente ou sem permissão de leitura para `www-data` |

Limites contra abuso (em `contact.php`): 3 mensagens por hora por visitante e 40 por dia no total.

## Compressão e cache (Nginx)

No bloco do site (`/etc/nginx/sites-available/takeodev`), só nele:

- `brotli_static on` serve os arquivos `.br` gerados na publicação (nível 11); `brotli on` e `gzip on` são reserva para quem não tem `.br`.
- Pacotes do servidor: `libnginx-mod-http-brotli-filter` e `libnginx-mod-http-brotli-static` (se migrar, instale os dois).
- `expires`: fontes 30 dias, imagens e ícones 7 dias. JS, `wasm` e HTML não têm cache, para ninguém ficar com versão antiga.
- Ao publicar, gere os `.br` **antes** de enviar (`pip install brotli`, comprimir `.js .mjs .wasm .json .svg .ttf .otf .css .html`
  maiores que 1 KB em `build/web`). Um `.br` velho ao lado de arquivo novo serviria conteúdo antigo.
- O site é publicado com `--wasm`: o Nginx precisa servir `.mjs` como `application/javascript` (`types { application/javascript mjs; }`).

<!-- Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99 -->
