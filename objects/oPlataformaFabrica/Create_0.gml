// ============================================================
//  oPlataformaFabrica — plataforma de metal da fábrica.
//
//  Filha do oGround: o oPlayer já pisa em qualquer oGround, então
//  não precisou mudar nada no código do jogador.
//
//  PARADA ou MÓVEL. Pra mover, no Creation Code da instância:
//      desloc_x = 400;    // vai 400px pra direita e volta
//      desloc_y = -480;   // ou: sobe 480px e volta (elevador)
//      velocidade = 2;    // px por frame
//      espera = 60;       // frames parada em cada ponta
//
//  O tamanho é a escala da instância na sala (a máscara é 64x64).
//
//  O movimento roda no BEGIN STEP: antes do Step de todo mundo. Assim,
//  quando o oPlayer for checar colisão neste frame, a plataforma já
//  está no lugar novo e ele já foi carregado junto.
//
//  SEGURANÇA
//  - Se o movimento fosse bater no jogador (que não está em cima),
//    a plataforma ESPERA em vez de esmagar.
//  - Se estiver levando o jogador pra cima e ele fosse bater a cabeça,
//    também espera.
// ============================================================

mask_index = ground_1_spr;

desloc_x   = 0;
desloc_y   = 0;
velocidade = 2;
espera     = 60;

// calculados no primeiro Begin Step (depois do Creation Code)
iniciada     = false;
inicio_x     = x;
inicio_y     = y;
distancia    = 0;
progresso    = 0;      // 0 = no início, 1 = na outra ponta
sentido      = 1;
espera_timer = 0;
