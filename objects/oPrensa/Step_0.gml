// --- primeiro frame: acha o chão embaixo e calcula o curso ---
if (!iniciada) {
    iniciada = true;
    var _cx = x + largura * 0.5;
    chao_y = room_height;
    for (var _yy = y + cilindro_alt; _yy < room_height; _yy += 2) {
        if (collision_point(_cx, _yy, oGround, false, true) != noone
        ||  collision_point(_cx, _yy, oWall,   false, true) != noone) {
            chao_y = _yy;
            break;
        }
    }
    baixo_y  = chao_y - cabeca_alt;                              // cabeça encostando no chão
    alto_y   = max(y + cilindro_alt, baixo_y - curso_folga);     // cabeça lá em cima
    cabeca_y = alto_y;
    timer    = espera_cima + atraso;
}

if (tremor > 0) tremor = max(tremor - 0.5, 0);


// ============================================================
//  CICLO
// ============================================================
switch (estado) {
    case "cima":
        timer--;
        if (timer <= 0) { estado = "aviso"; timer = aviso_dur; }
        break;

    case "aviso":
        timer--;
        tremor = 1.5;
        if (timer <= 0) estado = "descendo";
        break;

    case "descendo":
        cabeca_y = min(cabeca_y + vel_descida, baixo_y);
        if (cabeca_y >= baixo_y) {
            estado = "baixo";
            timer  = espera_baixo;
            tremor = 6;
            // poeira no impacto
            repeat (10) {
                var _p = instance_create_depth(x + random(largura), chao_y - 4, depth - 1, oHitParticle);
                _p.dir_x = random_range(-1.6, 1.6);
                _p.dir_y = random_range(-0.9, -0.2);
                _p.color = choose(make_color_rgb(150, 140, 120), make_color_rgb(110, 104, 96));
                _p.radius = random_range(5, 10);
                _p.fade_speed = 0.035;
            }
        }
        break;

    case "baixo":
        timer--;
        if (timer <= 0) estado = "subindo";
        break;

    case "subindo":
        cabeca_y = max(cabeca_y - vel_subida, alto_y);
        if (cabeca_y <= alto_y) { estado = "cima"; timer = espera_cima; }
        break;
}


// ============================================================
//  ACERTOU O JOGADOR?
// ============================================================
if (estado != "descendo" && estado != "baixo") exit;
if (!instance_exists(oPlayer)) exit;

var _hx1 = x, _hx2 = x + largura;
var _hy1 = cabeca_y, _hy2 = cabeca_y + cabeca_alt;
var _pl  = instance_find(oPlayer, 0);

if (_pl.bbox_right < _hx1 || _pl.bbox_left > _hx2) exit;
if (_pl.bbox_bottom < _hy1 || _pl.bbox_top > _hy2) exit;

var _derruba = (estado == "descendo");
var _centro  = (_hx1 + _hx2) * 0.5;
var _lado    = (_pl.x < _centro) ? -1 : 1;

with (_pl) {
    // posição logo fora da cabeça, pelo lado mais perto
    var _fora_esq = _hx1 - (bbox_right - x) - 2;
    var _fora_dir = _hx2 + (x - bbox_left) + 2;
    var _alvo     = (_lado < 0) ? _fora_esq : _fora_dir;
    var _outro    = (_lado < 0) ? _fora_dir : _fora_esq;

    // se o lado escolhido tiver parede, empurra pro outro
    if (place_meeting(_alvo, y, oWall) || place_meeting(_alvo, y, oGround)) {
        _alvo = _outro;
        _lado = -_lado;
    }
    if (!place_meeting(_alvo, y, oWall) && !place_meeting(_alvo, y, oGround)) {
        x = _alvo;
    }

    hsp = _lado * (_derruba ? 6 : 3);
    if (_derruba) vsp = -3;
    is_dashing = false;     // um dash não atravessa a prensa
}

if (_derruba) scr_sucata_derrubar();
