// ============================================================
//  oPrensa — prensa hidráulica da fábrica.
//
//  Ciclo:  parada em cima -> aviso (luz pisca) -> DESCE rápido
//          -> fica embaixo -> sobe devagar -> repete
//
//  Se a cabeça DESCENDO acertar o jogador: ele é empurrado pra fora e,
//  se estiver carregando sucata, a peça cai da mão e volta pro lugar.
//  Embaixo, parada, ela só funciona como barreira (empurra, não derruba).
//  Não tira vida — o castigo é perder a peça.
//
//  NÃO é sólida de propósito: um bloco sólido descendo em cima do
//  jogador pode enterrar ele na colisão. O empurrão é feito à mão.
//
//  Posição da instância = canto de cima à esquerda do CILINDRO (onde a
//  prensa fica presa). A cabeça desce até o chão que estiver embaixo.
//  Pode ajustar no Creation Code: largura, atraso, espera_cima...
// ============================================================

largura      = 84;     // largura da cabeça
cabeca_alt   = 56;     // altura da cabeça
cilindro_alt = 60;     // altura do cilindro lá em cima
curso_folga  = 210;    // quanto espaço fica livre embaixo quando ela está em cima

espera_cima  = 80;     // frames parada em cima
aviso_dur    = 36;     // frames piscando antes de descer
vel_descida  = 16;     // px por frame
espera_baixo = 26;
vel_subida   = 3;

atraso = 0;            // o Creation Code usa isto pra dessincronizar prensas vizinhas

// estado
estado  = "cima";
timer   = 0;
iniciada = false;      // as posições são calculadas no 1o Step (depois do Creation Code)

cabeca_y   = y + cilindro_alt;
alto_y     = cabeca_y;
baixo_y    = cabeca_y;
chao_y     = room_height;
tremor     = 0;

depth = -2;            // na frente do cenário, atrás das peças carregadas
