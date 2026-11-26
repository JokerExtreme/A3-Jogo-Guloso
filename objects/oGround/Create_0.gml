// O sprite override vazio serve apenas para esconder o bloco antigo sob os
// tiles novos. A mascara continua sendo a plataforma 64x64, então a escala
// configurada em cada instancia da room define corretamente toda a largura
// da colisao e dos efeitos de agua/telecinese.
mask_index = ground_1_spr;

// Na BossRoom, existe tile desenhado em cima de mim? Calculado no primeiro
// Draw (quando a camada de tiles com certeza já existe). -1 = ainda não sei.
// Se não houver, o Draw_0 desenha a ilha do tileset em cima da colisão —
// senão a plataforma fica invisível: dá pra pisar mas não dá pra ver.
tem_tile_por_cima = -1;
