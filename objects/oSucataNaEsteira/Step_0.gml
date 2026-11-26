// --- primeiro frame: encaixa em cima da esteira e pega a direção ---
if (!ajustada) {
    ajustada = true;
    if (instance_exists(esteira)) {
        direcao = sign(esteira.image_xscale) * sign(esteira.belt_speed);
        if (direcao == 0) direcao = 1;
        y = esteira.bbox_top - sprite_height;   // sprite_height já inclui a escala
    }
}

// --- anda ---
x += direcao * velocidade;
percorrido += velocidade;

var _cx = x + sprite_width  * 0.5;
var _cy = y + sprite_height * 0.5;


// --- 1. chegou na boca da máquina? ---
var _maq = instance_nearest(_cx, _cy, oMaquinaSucata);
if (instance_exists(_maq)
&&  point_in_rectangle(_cx, _cy, _maq.boca_x1, _maq.boca_y1, _maq.boca_x2, _maq.boca_y2)) {
    scr_maquina_receber(_maq, tipo, casa_x, casa_y);
    instance_destroy();
    exit;
}


// --- 2. ainda tem esteira embaixo? segue a altura dela ---
// (a máscara 4px pra baixo: encosta em qualquer esteira sob a peça)
var _abaixo = instance_place(x, y + 4, oFactoryConveyor);
if (instance_exists(_abaixo)) {
    y = _abaixo.bbox_top - sprite_height;
    exit;
}


// --- 3. saiu pela ponta de uma esteira que não leva à máquina ---
if (percorrido < percorrido_minimo) exit;

scr_sucata_mandar_pra_casa(x, y, tipo, casa_x, casa_y);
instance_destroy();
