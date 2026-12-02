# Westan GIF Sync

Plugin de servidor do Discourse para a biblioteca do tema Westan Beta a partir da versão 0.2.0-beta.10. A biblioteca pertence ao membro autenticado. O banco do fórum guarda os endereços dos GIFs. As imagens continuam nos endereços originais.

## Instalação em servidor próprio

1. Inclua a pasta `westan-gif-sync`, com `plugin.rb` na raiz, no diretório `plugins/` do aplicativo Discourse pelo mecanismo de instalação persistente da sua hospedagem. Na instalação Docker padrão, adicione `git clone https://github.com/forumwestan/gifsync.git westan-gif-sync` à lista de comandos do hook `after_code`, no bloco que usa `cd: $home/plugins`. Se o repositório for privado, o servidor precisa de acesso de leitura.
2. Reconstrua a aplicação com o procedimento da hospedagem para carregar o plugin e executar a migração do banco. Na hospedagem gerenciada, a instalação depende do suporte a plugins personalizados.
3. Importe `westan-beta.zip` como atualização do tema beta no painel de temas.
4. Recarregue o fórum usando a beta no navegador que guarda os GIFs antigos. Esse navegador os importa automaticamente para a conta. Entre com a mesma conta no outro navegador e abra a biblioteca no editor. Reabra a biblioteca para buscar alterações feitas em outra sessão.

Uma importação interrompida continua ao reabrir a biblioteca. A chave local antiga fica disponível. O banco rejeita duplicatas, inclusive quando dois navegadores salvam o mesmo GIF. Com apenas o tema instalado, o painel informa que o salvamento é local.

Para rodar os testes de requisição dentro de um checkout Discourse com o plugin instalado, use `LOAD_PLUGINS=1 bundle exec rspec plugins/westan-gif-sync/spec/requests`.
