// ============================================================
//  oSucataNaEsteira — a peça já depositada, andando até a máquina.
//
//  A esteira carrega a peça pro lado que ela aponta (o mesmo cálculo
//  do Draw_0 da esteira: sinal do image_xscale vezes o do belt_speed).
//
//  Três finais possíveis:
//    - entrou na boca da oMaquinaSucata -> a máquina confere a ordem
//    - saiu pela ponta de uma esteira que NÃO leva à máquina
//      -> volta voando pro lugar de origem
//    - (a máquina recusou) -> também volta pro lugar de origem
//
//  ATENÇÃO: esteira, tipo, casa_x e casa_y são preenchidos por quem me
//  cria (o oSucata), DEPOIS deste Create. Por isso o encaixe na esteira
//  é feito no primeiro Step.
// ============================================================

esteira    = noone;
tipo       = SUCATA_ENGRENAGEM;
casa_x     = x;
casa_y     = y;

ajustada   = false;
velocidade = 1.5;
direcao    = 1;
percorrido = 0;

// Sem isto, uma peça depositada já na pontinha de uma esteira errada
// voltaria pra casa no mesmo frame, sem o jogador nem ver ela andar.
percorrido_minimo = 20;

image_speed = 0;
depth = -4;
