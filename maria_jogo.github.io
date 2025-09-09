<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>Jogo da Maria - Empreendedorismo</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      text-align: center;
      background: #f8f8f8;
    }
    h1 {
      color: #d35400;
    }
    #tabuleiro {
      margin: 20px auto;
      width: 400px;
      display: grid;
      grid-template-columns: repeat(5, 1fr);
      gap: 5px;
    }
    .casa {
      width: 70px;
      height: 70px;
      background: #ecf0f1;
      border: 2px solid #bdc3c7;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 14px;
      border-radius: 10px;
      position: relative;
    }
    .jogador {
      background: #e67e22;
      color: white;
      border-radius: 50%;
      width: 25px;
      height: 25px;
      display: flex;
      align-items: center;
      justify-content: center;
      position: absolute;
      bottom: 2px;
      right: 2px;
    }
    button {
      margin: 15px;
      padding: 10px 20px;
      background: #27ae60;
      color: white;
      border: none;
      border-radius: 8px;
      cursor: pointer;
    }
    button:hover {
      background: #2ecc71;
    }
    #mensagem {
      margin-top: 20px;
      font-size: 18px;
      font-weight: bold;
      color: #2c3e50;
    }
    .pergunta {
      margin: 20px auto;
      padding: 15px;
      width: 60%;
      background: #fff;
      border: 2px solid #ccc;
      border-radius: 10px;
      display: none;
    }
    .opcao {
      display: block;
      margin: 8px auto;
      padding: 10px;
      width: 90%;
      border: 1px solid #aaa;
      border-radius: 8px;
      cursor: pointer;
      background: #00000;
    }
    .opcao:hover {
      background: #ddd;
    }
  </style>
</head>
<body>
  <h1>🎂 Jogo da Maria</h1>
  <p>Ajude Maria a superar os desafios do empreendedorismo!</p>
  
  <div id="tabuleiro"></div>
  
  <button id="botaoJogar" onclick="jogar()">🎲 Jogar dado</button>
  <div id="mensagem"></div>
  <div id="pontuacao">Pontuação: 0</div>

  <div class="pergunta" id="caixaPergunta">
    <p id="textoPergunta"></p>
    <div id="opcoes"></div>
  </div>
  
  <script>
    const tabuleiro = document.getElementById("tabuleiro");
    const mensagem = document.getElementById("mensagem");
    const textoPergunta = document.getElementById("textoPergunta");
    const opcoesDiv = document.getElementById("opcoes");
    const caixaPergunta = document.getElementById("caixaPergunta");
    const pontuacaoDiv = document.getElementById("pontuacao");
    const casas = 20;
    let posicao = 0;
    let pontuacao = 0;

    // Questões com alternativas e pontos
    const questoes = [
      {
        pergunta: "💸 O imposto aumentou! O que Maria pode fazer?",
        opcoes: [
          {texto: "Participar de uma cooperativa de confeiteiros", pontos: 5},
          {texto: "Aumentar o preço sem planejamento", pontos: 1},
          {texto: "Procurar consultoria tributária", pontos: 4}
        ]
      },
      {
        pergunta: "📊 Maria precisa de crédito para crescer, mas o banco negou. O que fazer?",
        opcoes: [
          {texto: "Buscar linhas de crédito coletivas em cooperativas", pontos: 5},
          {texto: "Desistir e parar o negócio", pontos: 0},
          {texto: "Procurar programas de microempreendedor", pontos: 4}
        ]
      },
      {
        pergunta: "🎯 Como Maria pode se diferenciar no mercado?",
        opcoes: [
          {texto: "Criar bolos temáticos da cultura local", pontos: 5},
          {texto: "Fazer sempre o mesmo sem inovação", pontos: 1},
          {texto: "Investir em redes sociais", pontos: 4}
        ]
      },
      {
        pergunta: "📈 Precisa aumentar as vendas. O que fazer?",
        opcoes: [
          {texto: "Participar de feiras gastronômicas", pontos: 5},
          {texto: "Esperar que os clientes apareçam sozinhos", pontos: 0},
          {texto: "Criar promoções sazonais", pontos: 4}
        ]
      },
      {
        pergunta: "🤝 Maria foi convidada para uma rede de empreendedores.",
        opcoes: [
          {texto: "Aceitar e compartilhar recursos", pontos: 5},
          {texto: "Recusar para não dividir ideias", pontos: 1},
          {texto: "Aceitar mas não colaborar", pontos: 2}
        ]
      },
      {
        pergunta: "🎉 Um cliente fiel indica a confeitaria. O que fazer?",
        opcoes: [
          {texto: "Dar desconto como agradecimento", pontos: 3},
          {texto: "Ignorar a indicação", pontos: 0},
          {texto: "Criar um programa de fidelidade", pontos: 5}
        ]
      }
    ];

    // Cria o tabuleiro
    for (let i = 1; i <= casas; i++) {
      const div = document.createElement("div");
      div.classList.add("casa");
      div.textContent = i;
      tabuleiro.appendChild(div);
    }

    function atualizarTabuleiro() {
      const todasCasas = document.querySelectorAll(".casa");
      todasCasas.forEach(c => c.innerHTML = c.textContent); // limpa jogador
      if (posicao < casas) {
        todasCasas[posicao].innerHTML += "<div class='jogador'>M</div>";
      }
    }

    function jogar() {
      const dado = Math.floor(Math.random() * 6) + 1;
      posicao += dado;

      if (posicao >= casas) {
        mensagem.textContent = "🎉 Parabéns! Maria superou todos os desafios!";
        document.getElementById("botaoJogar").disabled = true;
        atualizarTabuleiro();
        return;
      }

      atualizarTabuleiro();
      mensagem.textContent = `Você tirou ${dado}.`;

      // Sorteia uma questão
      const questao = questoes[Math.floor(Math.random() * questoes.length)];
      mostrarQuestao(questao);
    }

    function mostrarQuestao(questao) {
      caixaPergunta.style.display = "block";
      textoPergunta.textContent = questao.pergunta;
      opcoesDiv.innerHTML = "";

      questao.opcoes.forEach(op => {
        const botao = document.createElement("button");
        botao.classList.add("opcao");
        botao.textContent = op.texto;
        botao.onclick = () => {
          pontuacao += op.pontos;
          pontuacaoDiv.textContent = "Pontuação: " + pontuacao;
          caixaPergunta.style.display = "none";
        };
        opcoesDiv.appendChild(botao);
      });
    }

    atualizarTabuleiro();
  </script>
</body>
</html>
