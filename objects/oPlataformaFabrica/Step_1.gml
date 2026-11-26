// ===== BEGIN STEP — roda antes do Step de todos os objetos =====

if (!iniciada) {
    iniciada  = true;
    inicio_x  = x;
    inicio_y  = y;
    distancia = point_distance(0, 0, desloc_x, desloc_y);
    espera_timer = espera;
}

if (distancia <= 0) exit;               // plataforma parada
if (espera_timer > 0) { espera_timer--; exit; }


// ---- pra onde eu iria neste frame ----
var _novo_p = clamp(progresso + sentido * (velocidade / distancia), 0, 1);
var _nx = inicio_x + desloc_x * _novo_p;
var _ny = inicio_y + desloc_y * _novo_p;
var _dx = _nx - x;
var _dy = _ny - y;


// ---- quem está EM CIMA de mim agora (antes de mexer) ----
var _pl = instance_find(oPlayer, 0);
var _leva_player = false;
if (instance_exists(_pl)) {
    with (_pl) _leva_player = place_meeting(x, y + 2, other) && !place_meeting(x, y, other);
}

var _pecas = [];
with (oSucata) {
    if (!carregada && !voltando && place_meeting(x, y + 2, other) && !place_meeting(x, y, other)) {
        array_push(_pecas, id);
    }
}


// ---- segurança 1: não esmagar o jogador ----
// Descendo, para com 6px de folga acima da cabeça dele. Por que 6: o
// oPlayer testa parede 4px acima do pé quando anda de lado (é o que deixa
// ele subir degrauzinho). Se a plataforma parasse a 2px, essa checagem
// encostaria nela e o jogador não conseguiria sair andando — os dois
// ficariam esperando um pelo outro pra sempre. Achado na simulação.
// De lado NÃO tem folga: senão o vai-e-vem travaria esperando o jogador
// que está parado na beirada esperando ele chegar.
var _folga = (_dy > 0) ? 6 : 0;
if (instance_exists(_pl) && !_leva_player && place_meeting(_nx, _ny + _folga, _pl)) exit;

// ---- segurança 2: não espremer o jogador contra o teto ----
if (_leva_player && _dy < 0) {
    var _bate_teto = false;
    with (_pl) _bate_teto = place_meeting(x, y + _dy, oWall);
    if (_bate_teto) exit;
}


// ---- move ----
x = _nx;
y = _ny;
progresso = _novo_p;

// Leva o jogador junto. Primeiro o vertical, depois o horizontal:
// assim, numa plataforma subindo, a checagem do lado não acha a
// própria plataforma encostada no pé dele.
if (_leva_player) {
    with (_pl) {
        y += _dy;
        if (!place_meeting(x + _dx, y, oWall) && !place_meeting(x + _dx, y, oGround)) x += _dx;
    }
}

for (var _i = 0; _i < array_length(_pecas); _i++) {
    with (_pecas[_i]) { x += _dx; y += _dy; }
}

// ---- chegou numa ponta: espera e volta ----
if (progresso <= 0 || progresso >= 1) {
    sentido = -sentido;
    espera_timer = espera;
}
