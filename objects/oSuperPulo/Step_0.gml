if (cooldown > 0) cooldown--;

if (!instance_exists(oPlayer)) {
    guiando = false;
    exit;
}
var _pl = instance_find(oPlayer, 0);


// ============================================================
//  1. GUIA — conduz o arco depois do arremesso
//
//  wall_jump_lock é uma trava que o próprio oPlayer já tinha pro wall
//  jump: enquanto ela é maior que zero, o Step dele não mexe no hsp.
//  Renovando ela a cada frame, o hsp que a gente define aqui vale.
// ============================================================
if (guiando) {
    guia_t++;

    with (_pl) {
        if (y < other.guia_topo - 8) {
            // o pé já passou da borda: puxa pra cima da plataforma
            hsp = other.guia_dir * other.velocidade_entrada;
            wall_jump_lock = 2;
        } else if (vsp < 0 || other.guia_vsp < 0) {
            // ainda subindo: reto, senão entra embaixo dela e bate a cabeça
            hsp = 0;
            wall_jump_lock = 2;

            // PROTEÇÃO CONTRA MARTELAR O PULO
            // O oPlayer corta a subida pela metade quando o espaço é solto
            // (jump_cut_multiplier) e o pulo duplo troca a velocidade por
            // -7.2 — no meio de uma subida a -15 isso é um FREIO. Aqui a
            // gente acompanha a velocidade que o arco deveria ter e, se
            // algo deixou o player mais lento, devolve. Na simulação,
            // martelando o pulo: sem isto 14% voltavam, com isto 94%.
            jump_buffer_counter = 0;
            other.guia_vsp += grav;
            if (other.guia_vsp < 0 && vsp > other.guia_vsp + 0.5) {
                vsp = other.guia_vsp;
            }
        }
    }

    var _chegou = (guia_dir > 0) ? (_pl.x >= guia_alvo_x) : (_pl.x <= guia_alvo_x);
    var _no_chao = false;
    with (_pl) {
        _no_chao = (place_meeting(x, y + 2, oGround) || place_meeting(x, y + 2, oWall)) && vsp >= 0;
    }

    // Terminou: chegou em cima, pousou, ou passou tempo demais (trava).
    // Depois disso o controle volta todo pro jogador.
    if (_chegou || _no_chao || guia_t > 150) {
        if (_chegou) _pl.hsp *= 0.5;
        guiando = false;
    }
}


// ============================================================
//  2. GATILHO — o player caiu?
// ============================================================
if (cooldown > 0) exit;
if (!place_meeting(x, y, oPlayer)) exit;

// Espera ele sair INTEIRO da tela antes de agir. O passo 3 move o
// player na horizontal, e isso não pode acontecer à vista.
if (_pl.bbox_top < room_height) exit;


// ============================================================
//  3. ESCOLHE A PLATAFORMA
//
//  Pra cada plataforma, testa os dois lados (esquerda e direita):
//    - a COLUNA de subida ao lado dela tem que estar livre, do player
//      até o pico do pulo;
//    - o CAMINHO DE ENTRADA por cima dela (do pico até o pé encostar)
//      também tem que estar livre.
//  Fica com a opção mais perto de onde o player caiu.
// ============================================================

// Tamanho do player medido na hora — se a equipe trocar o sprite ou a
// máscara dele, isto se ajusta sozinho.
var _PL = _pl.x - _pl.bbox_left;
var _PR = _pl.bbox_right - _pl.x;
var _PT = _pl.y - _pl.bbox_top;
var _base = _pl.bbox_bottom;

var _achou = false;
var _melhor = 1000000000;
var _alvo_cx = 0, _alvo_lado = 0, _alvo_ax = 0, _alvo_topo = 0;

with (oGround) {
    for (var _lado = -1; _lado <= 1; _lado += 2) {

        var _cx = (_lado == -1) ? (bbox_left - _PR - 6) : (bbox_right + _PL + 6);
        if (_cx - _PL < 8 || _cx + _PR > room_width - 8) continue;

        var _pico = bbox_top - other.folga_altura;

        // coluna de subida (inclui esta mesma plataforma: não pode raspar nela)
        if (collision_rectangle(_cx - _PL, _pico - _PT, _cx + _PR, _base, oGround, false, false) != noone) continue;
        if (collision_rectangle(_cx - _PL, _pico - _PT, _cx + _PR, _base, oWall,   false, false) != noone) continue;

        // caminho de entrada por cima (aqui ignora esta plataforma: é onde ele vai pousar)
        var _ax  = (_lado == -1) ? (bbox_left + _PL + 20) : (bbox_right - _PR - 20);
        var _ex1 = min(_cx, _ax) - _PL;
        var _ex2 = max(_cx, _ax) + _PR;
        if (collision_rectangle(_ex1, _pico - _PT, _ex2, bbox_top - 1, oGround, false, true) != noone) continue;
        if (collision_rectangle(_ex1, _pico - _PT, _ex2, bbox_top - 1, oWall,   false, false) != noone) continue;

        var _dist = abs(_cx - _pl.x);
        if (_dist < _melhor) {
            _melhor    = _dist;
            _achou     = true;
            _alvo_cx   = _cx;
            _alvo_lado = _lado;
            _alvo_ax   = _ax;
            _alvo_topo = bbox_top;
        }
    }
}


// ============================================================
//  4. ARREMESSA
// ============================================================
if (_achou) {
    // Força exata pro pé chegar 'folga_altura' acima do topo:
    // altura = vsp² / (2 * grav)  ->  vsp = -sqrt(2 * grav * altura)
    var _subida = _pl.y - (_alvo_topo - folga_altura);
    var _vsp = -sqrt(2 * _pl.grav * max(_subida, 32));

    with (_pl) {
        x   = _alvo_cx;
        vsp = _vsp;
        hsp = 0;
        wall_jump_lock = 2;

        // devolve o pulo duplo e o dash, e cancela um dash em andamento
        // (senão ele anularia o arremesso)
        jump_count = 0;
        can_dash   = true;
        is_dashing = false;
        dash_timer = 0;
    }

    guiando     = true;
    guia_vsp    = _vsp;
    guia_dir    = -_alvo_lado;   // ficou à esquerda -> puxa pra direita, e vice-versa
    guia_alvo_x = _alvo_ax;
    guia_topo   = _alvo_topo;
    guia_t      = 0;

} else {
    // Nenhuma plataforma alcançável: arremesso reto, como era antes.
    with (_pl) {
        vsp = other.forca_reserva;
        jump_count = 0;
        can_dash   = true;
        is_dashing = false;
        dash_timer = 0;
    }
}

// ---- efeito: o jato sai da borda de baixo da tela, onde dá pra ver ----
scr_spawn_jump_burst(_pl.x, room_height - 4, true);

if (instance_exists(oCameraController_boss)) {
    oCameraController_boss.shake_amount = 5;
}

cooldown = 20;
