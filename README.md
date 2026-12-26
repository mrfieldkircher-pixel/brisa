# Brisa Linux

Desktop de uso pessoal em um serviço web Docker no Render. Usa Debian 12 Slim com Fluxbox, terminal Bash, PCManFM, Mousepad e Nano. O navegador exibe a sessão via noVNC. O usuário brisa não tem sudo. O contêiner usa o kernel do Render.

## Instalação

1. Crie um novo repositório privado no GitHub. Extraia o ZIP e envie todos os arquivos, inclusive .dockerignore, diretamente para a raiz. Não substitua o repositório do jogo.
2. No Render escolha New → Blueprint. Conecte o repositório e confirme o plano Free indicado em render.yaml.
3. Preencha BRISA_PASSWORD com uma senha aleatória exclusiva de 24 a 48 caracteres ASCII. Salve-a no seu gerenciador de senhas. Nunca grave a senha no código.
4. Clique em Apply ou Deploy e aguarde Live. Abra o endereço HTTPS fornecido pelo Render e entre com o usuário brisa e a senha escolhida.
5. Clique com o botão direito no fundo para abrir o menu de aplicativos. Esc sai da tela cheia.

Também é possível escolher New → Web Service, runtime Docker, plano Free. Deixe os comandos de inicialização e o diretório raiz em branco. Adicione BRISA_PASSWORD em Environment e configure /healthz como Health Check Path.

## Uso e segurança

- Use um serviço separado, sem chaves de outros projetos ou credenciais compartilhadas. Quem tem a senha controla o terminal do contêiner. Existe uma única sessão compartilhada entre abas.
- Use somente HTTPS. O proxy exige autenticação e confere a origem do WebSocket. Apenas /healthz responde sem login. A porta pública vem de PORT. VNC e websockify ficam locais.
- Prefira uma janela privativa. Feche todas as janelas privativas para descartar as credenciais em cache. Para revogar acessos, altere BRISA_PASSWORD no Render e faça novo deploy.
- A sessão e os arquivos locais são temporários. O plano gratuito suspende o serviço após 15 minutos sem tráfego de entrada. Reinícios, suspensões e deploys podem apagar tudo. Mantenha cópias externas. O pacote não inclui disco persistente nem navegador dentro do desktop.
- Para acrescentar programas, edite a lista do apt-get no Dockerfile e publique novamente. Evite aplicativos pesados no plano gratuito.
- Se aparecer Desconectado, aguarde a inicialização e use Reconectar. Se o serviço não iniciar, confira a variável de senha e os logs.

Documentação do Render em https://render.com/docs/docker e https://render.com/docs/free
