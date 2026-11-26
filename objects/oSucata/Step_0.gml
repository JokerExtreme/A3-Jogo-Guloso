if (pego_timer > 0) pego_timer--;
bob_fase += 2.5;


// ============================================================
//  VOLTANDO PRA CASA: voa num arco até o lugar de origem
//  Durante o voo ninguém pega a peça.
// ============================================================
if (voltando) {
    volta_t += 1 / volta_duracao;
    var _t = min(volta_t, 1);
    x = lerp(volta_de_x, casa_x, _t);
    y = lerp(volta_de_y, casa_y, _t) - sin(_t * pi) * volta_altura;

    if (_t >= 1) {
        voltando = false;
        x = casa_x;
        y = casa_y;
        vsp = 0;
        estava_caindo = false;
        depth = 0;
        scr_sucata_faiscas(x + sprite_width * 0.5, y + sprite_height, c_white, scr_sucata_cor(tipo), 6);
    }
    exit;
}


var _player = instance_find(oPlayer, 0);
if (!instance_exists(_player)) exit;

var _cx = x + sprite_width  * 0.5;
var _cy = y + sprite_height * 0.5;
// Tecla de "Interagir" das configurações de controle (E por padrão, ou o
// botão do controle), igual às placas e ao painel das serras.
var _e_apertado = controls_read(Bind.interact, scr_gamepad_slot()) && pego_timer <= 0;


// ============================================================
//  CARREGANDO: a peça acompanha o jogador acima da cabeça
// ============================================================
if (carregada) {
    depth = _player.depth - 1;
    x = _player.x - sprite_width * 0.5;
    y = _player.y - 78 - sprite_height + sin(degtorad(bob_fase * 2.4)) * 2;

    if (_e_apertado) {
        // Esteira mais perto (instance_nearest com o objeto pai também
        // acha oFactoryConveyorStart e oFactoryConveyorEnd).
        var _esteira = instance_nearest(_player.x, _player.y, oFactoryConveyor);
        var _dist = 1000000;
        if (instance_exists(_esteira)) {
            var _px = clamp(_player.x, _esteira.bbox_left, _esteira.bbox_right);
            var _py = clamp(_player.y, _esteira.bbox_top,  _esteira.bbox_bottom);
            _dist = point_distance(_player.x, _player.y, _px, _py);
        }

        if (_dist <= raio_esteira) {
            // --- DEPOSITA NA ESTEIRA ---
            var _peca = instance_create_depth(x, y, depth, oSucataNaEsteira);
            _peca.esteira = _esteira;
            _peca.tipo    = tipo;
            _peca.casa_x  = casa_x;
            _peca.casa_y  = casa_y;
            _player.carregando_sucata = noone;
            instance_destroy();
            exit;
        }

        // --- SOLTA ---
        // Na linha dos pés do jogador; daí a gravidade abaixo leva a peça
        // até o que estiver embaixo (chão, plataforma ou esteira).
        carregada  = false;
        pego_timer = 10;
        _player.carregando_sucata = noone;
        depth = 0;
        x = _player.x - sprite_width * 0.5;
        y = _player.y - sprite_height;
        vsp = 0;
    }
    exit;
}


// ============================================================
//  SOLTA: cai até encostar em algo
// ============================================================
var _apoiada = place_meeting(x, y + 1, oGround) || place_meeting(x, y + 1, oWall);

if (!_apoiada) {
    estava_caindo = true;
    vsp = min(vsp + 0.4, 10);
    if (place_meeting(x, y + vsp, oGround) || place_meeting(x, y + vsp, oWall)) {
        repeat (ceil(vsp)) {     // com limite, nunca while: veja o oPlayer
            if (place_meeting(x, y + 1, oGround) || place_meeting(x, y + 1, oWall)) break;
            y += 1;
        }
        vsp = 0;
    } else {
        y += vsp;
    }

    // Caiu pra fora da sala: volta pra casa em vez de sumir.
    if (y > room_height + 64) {
        scr_sucata_comecar_volta();
        volta_de_y = room_height;
    }
    exit;
}

// Acabou de pousar em cima de uma esteira? Então vira peça de esteira.
// (Dá pra entregar soltando a peça de uma plataforma lá de cima.)
if (estava_caindo) {
    estava_caindo = false;
    var _est = instance_place(x, y + 2, oFactoryConveyor);
    if (_est != noone) {
        var _peca2 = instance_create_depth(x, y, depth, oSucataNaEsteira);
        _peca2.esteira = _est;
        _peca2.tipo    = tipo;
        _peca2.casa_x  = casa_x;
        _peca2.casa_y  = casa_y;
        instance_destroy();
        exit;
    }
}


// ============================================================
//  NO CHÃO: espera o E
// ============================================================
var _perto = point_distance(_cx, _cy, _player.x, _player.y) <= raio_pegar;

if (_perto && _e_apertado && _player.carregando_sucata == noone) {
    carregada  = true;
    pego_timer = 10;
    _player.carregando_sucata = id;
    scr_sucata_faiscas(_cx, _cy, c_white, scr_sucata_cor(tipo), 6);
}
