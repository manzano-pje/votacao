# Sistema de Votação Descentralizado

Este projeto é um sistema de votação simples e seguro, desenvolvido em **Solidity**. Ele demonstra um fluxo completo de eleição, desde o cadastro de candidatos até a divulgação do vencedor, garantindo transparência e imutabilidade através da tecnologia blockchain.

### Funcionalidades

O sistema foi projetado com três funcionalidades principais, todas controladas por um contrato inteligente:

* **Cadastro de Candidatos:** O dono do contrato pode cadastrar novos candidatos, associando um nome e um número de identificação a cada um.
* **Votação:** Os eleitores se conectam ao contrato para registrar seu voto. O sistema faz uma verificação para garantir que cada eleitor vote apenas uma vez, prevenindo fraudes.
* **Anúncio do Vencedor:** Somente o dono do contrato pode encerrar a votação. Ao ser fechada, o sistema contabiliza os votos e declara o candidato vencedor, exibindo seu número, nome e a quantidade total de votos.

### Tecnologias Utilizadas

O projeto foi desenvolvido e testado no ecossistema Ethereum.

* **Solidity:** Linguagem de programação para contratos inteligentes.
* **Remix IDE:** Ambiente de desenvolvimento integrado utilizado para a criação e testes do sistema.

### Como Funciona

O fluxo de votação é gerenciado diretamente pelo contrato inteligente, garantindo que as regras sejam aplicadas de forma automática e transparente.

1.  **Início da Eleição:** O dono do contrato inicia o processo cadastrando os candidatos.
2.  **Período de Votação:** Eleitores votam conectando-se ao contrato. A validação de "voto único" é feita no momento da transação.
3.  **Fechamento e Resultado:** A votação é encerrada pelo dono do contrato. O resultado é processado e disponibilizado publicamente, registrando o ganhador permanentemente na blockchain.

### Executando o Projeto

Para interagir com este sistema, você pode clonar o repositório e utilizar a IDE Remix para implantar e testar o contrato.

git clone https://github.com/manzano-pje/votacao.git
