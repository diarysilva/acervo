# Acervo

Biblioteca pessoal para organizar livros, filmes, séries, jogos e animes.

## Recursos implementados
- Cinco estantes com identidade visual própria e filtros por categoria.
- Cadastro, edição e exclusão de itens.
- Status: quero ver/ler, em andamento, concluído e pausado.
- Avaliação de 0 a 5 estrelas em intervalos de meia estrela.
- Favoritos e filtro para visualizar apenas os favoritos.
- Ordenação por atualização, título, avaliação e ano.
- Campos de autor/direção/estúdio, gênero e anotações.
- Datas de início e conclusão.
- Progresso contextual: páginas para livros, episódios para séries/animes e porcentagem para filmes/jogos.
- Meta anual de leitura, estatísticas da coleção e gráfico de conclusões dos últimos seis meses.
- Sete conquistas desbloqueadas conforme a atividade na biblioteca.
- Exportação e restauração de backup JSON.
- Layout responsivo para Android e notebook.
- PWA com instalação e cache offline.

## Limitações que ainda precisam de configuração
Os registros ainda ficam salvos no armazenamento local do navegador. Isso significa que Android e notebook ainda não compartilham automaticamente a mesma biblioteca. Login, banco de dados em nuvem e sincronização serão implementados numa etapa própria, com configuração de um projeto Supabase. Integrações de catálogos e busca automática de capas também ainda não estão ligadas.

## Publicação
O workflow em `.github/workflows/deploy.yml` publica o site no GitHub Pages após atualizações na branch `main`.

No GitHub, abra **Settings → Pages** e selecione **Build and deployment → Source: GitHub Actions**.

Endereço esperado: https://diarysilva.github.io/acervo/

## Desenvolvimento
O aplicativo é uma página web estática. O service worker é registrado apenas em contexto HTTP/HTTPS.
