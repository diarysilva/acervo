# Acervo

Biblioteca pessoal para organizar livros, filmes, séries, jogos e animes.

## Recursos já implementados
- Cinco estantes com filtro por categoria.
- Cadastro, edição e exclusão de itens.
- Status: quero ver/ler, em andamento, concluído e pausado.
- Progresso numérico, ano, capa por URL e anotações.
- Avaliação de 0 a 5 com incrementos de meia estrela.
- Meta anual de leitura e estatísticas.
- Exportação e restauração de backup JSON.
- Layout responsivo para Android e notebook.
- Estrutura inicial de PWA e cache offline.

## O que ainda será desenvolvido
Esta versão salva os registros no armazenamento local do navegador. Sincronização entre dispositivos, autenticação e integração automática com catálogos ainda não foram implementadas.

## Publicação
O workflow em `.github/workflows/deploy.yml` publica o site no GitHub Pages após atualizações na branch `main`.

No GitHub, abra **Settings → Pages** e selecione **Build and deployment → Source: GitHub Actions**.

Depois da publicação, o endereço esperado é:
https://diarysilva.github.io/acervo/

## Desenvolvimento
O aplicativo é uma página web estática. O service worker é registrado apenas em contexto HTTP/HTTPS.
