# Preparar a sincronização do Acervo

Este diretório contém a estrutura inicial do banco de dados Supabase.

## O que o SQL cria
- `acervo_items`: registros da biblioteca de cada usuário.
- `acervo_preferences`: meta anual de leitura.
- Row Level Security (RLS): cada conta só pode ler, criar, alterar e apagar os próprios dados.

## Ativação
1. Crie um projeto no Supabase.
2. Abra **SQL Editor → New query**.
3. Copie e execute o conteúdo de `schema.sql`.
4. Em **Authentication → Providers**, habilite Email.
5. Guarde o **Project URL** e a **anon / publishable key** para a próxima etapa de conexão do aplicativo.

Nunca coloque a chave `service_role` no aplicativo, no GitHub ou em mensagens. Ela concede acesso administrativo e não deve ser pública.

A interface atual ainda não está conectada a este banco. A integração de login, envio e recebimento dos registros será ligada depois que o projeto Supabase for criado e suas credenciais públicas forem configuradas.
