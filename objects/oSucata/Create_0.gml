// ============================================================
//  oSucata — uma peça de sucata da fábrica (Fase 2).
//
//  Existem 4 TIPOS (engrenagem, cano, placa, mola). O tipo de cada
//  peça vem do Creation Code da instância na sala (botão direito na
//  peça > Creation Code). A máquina exige os tipos numa ordem.
//
//  Ciclo de vida:
//    no chão --(E)--> carregada --(E perto da esteira)--> oSucataNaEsteira
//                        |                                     |
//                        +--(E longe)--> cai no chão           +--> máquina
//                        |                                     |    aceita (fica)
//                        +--(prensa)--> voltando pra casa <----+    ou recusa
//
//  "Casa" é onde a peça nasceu na sala. Peça recusada, derrubada por
//  prensa ou que caiu fora da esteira certa voa de volta pra lá.
//
//  O desenho é feito por código (scr_sucata_desenhar), não por sprite.
//  O trash_spr continua no objeto só como MÁSCARA de colisão e tamanho.
// ============================================================

tipo = SUCATA_ENGRENAGEM;   // o Creation Code da sala troca isto

casa_x = x;                 // onde a peça nasceu
casa_y = y;

carregada  = false;
pego_timer = 0;             // trava pra não pegar e soltar no mesmo aperto de E

raio_pegar   = 78;          // distância do jogador que permite pegar
raio_esteira = 120;         // distância da esteira que permite depositar

// --- física simples: peça solta cai até encostar em algo ---
vsp = 0;
estava_caindo = false;

// --- voo de volta pra casa ---
voltando       = false;
volta_t        = 0;
volta_de_x     = x;
volta_de_y     = y;
volta_duracao  = 50;        // frames
volta_altura   = 120;       // altura do arco

// --- só visual ---
bob_fase  = random(360);
image_speed = 0;
