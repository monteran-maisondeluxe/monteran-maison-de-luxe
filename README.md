# MONTÉRAN — Maison de Luxe

Loja fictícia de roleplay, pronta para publicação inicial no Cloudflare Pages.

## Arquivos
- `index.html`: loja pública.
- `admin.html`: painel administrativo de demonstração.
- `assets/`: estilos e funcionalidades.
- `supabase/schema.sql`: estrutura inicial para futura persistência online.

## Publicar no GitHub
1. Abra o repositório `monteran-maison-de-luxe`.
2. Clique em **Add file → Upload files**.
3. Envie o conteúdo desta pasta (index.html, admin.html, assets/, supabase/, README.md).
4. Clique em **Commit changes**.

## Publicar no Cloudflare Pages
Crie um projeto Pages conectado ao repositório GitHub. Como esta versão usa HTML/CSS/JS puro:
- Framework preset: **None**
- Build command: deixe vazio
- Build output directory: `/` ou `.` (conforme a tela do Cloudflare)

## Painel administrativo
Abra `/admin.html`. Esta versão inicial salva produtos, pedidos e configuração fictícia no armazenamento local do navegador. Isso serve para testar o fluxo, mas os dados não sincronizam entre dispositivos e não há autenticação nesta versão.

Para uso administrativo real entre dispositivos, conecte Supabase Auth + Database + Storage e configure políticas RLS seguras antes de publicar o painel.

## Roleplay e pagamentos
Todos os valores e pedidos são cenográficos. Não existe processamento de pagamento. Não use chave Pix real.
