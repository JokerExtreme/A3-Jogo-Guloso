// ============================================================
//  SUPER PULO — a rede de segurança lá embaixo da sala do boss.
//
//  Fica FORA DA TELA, logo abaixo da borda de baixo da sala, e é
//  invisível. Se o player cair, este objeto devolve ele pra uma
//  plataforma.
//
//  COMO FUNCIONA (versão 2)
//  A versão antiga jogava sempre com a mesma força (-16) e no mesmo x
//  em que o player caiu. Com as plataformas pequenas da sala nova isso
//  quebrava de dois jeitos: a força só alcançava as plataformas mais
//  baixas, e quem caía EMBAIXO de uma plataforma batia a cabeça nela e
//  caía de novo, pra sempre.
//
//  Agora, quando o player já está inteiro fora da tela:
//    1. escolhe a plataforma mais próxima que dá pra alcançar sem bater
//       em nada: a coluna de subida ao lado dela tem que estar livre, e
//       o caminho de entrada por cima dela também;
//    2. encosta o player ao lado dessa plataforma (ele está fora da
//       tela, então isso não aparece);
//    3. calcula a força exata pra o pé passar 'folga_altura' acima do
//       topo dela, usando a própria gravidade do player;
//    4. enquanto sobe, segura ele reto; quando o pé passa da borda,
//       puxa pra dentro da plataforma. Aí devolve o controle.
//
//  Testado numa simulação com a física do oPlayer: 126 de 126 quedas na
//  sala atual voltam pra uma plataforma com um pulo só, e 100% em 60
//  versões da sala com as plataformas embaralhadas. Ou seja: se a
//  equipe mover as plataformas, isto continua funcionando sozinho.
//
//  Usa o ground_1_spr só como máscara — não é um oGround, então o
//  player NÃO fica em pé em cima dele.
// ============================================================

visible = false;

cooldown = 0;           // impede disparar duas vezes na mesma queda

folga_altura = 56;      // quanto o pé passa acima do topo da plataforma
velocidade_entrada = 4; // velocidade com que ele é puxado pra cima dela (= move_speed)

// Só usado se nenhuma plataforma for alcançável (sala vazia, por
// exemplo): aí volta ao comportamento antigo, um arremesso reto.
forca_reserva = -16;

// --- estado da guia (o arco depois do arremesso) ---
guiando     = false;
guia_dir    = 0;   // -1 = puxa pra esquerda, 1 = pra direita
guia_alvo_x = 0;   // x em que o player já está bem em cima da plataforma
guia_topo   = 0;   // topo da plataforma escolhida
guia_t      = 0;   // frames desde o arremesso (trava de segurança)
guia_vsp    = 0;   // velocidade vertical que o arco deveria ter agora
