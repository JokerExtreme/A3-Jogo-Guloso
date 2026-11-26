// ============================================================
//  scr_sucata — tudo que é comum às peças de sucata da Fase 2.
//
//  O PUZZLE
//  A máquina (oMaquinaSucata) sorteia uma ordem para os 4 tipos de
//  peça e mostra essa ordem no painel dela. O jogador leva cada peça
//  até a esteira, a esteira entrega na máquina, e a máquina confere:
//    - peça certa  -> acende no painel e fica
//    - peça errada -> a máquina cospe ela de volta pro lugar de origem
//  Com as 4 aceitas, o jogador ganha o ESCUDO DE VENTO pra luta
//  contra o Cagliostro (veja scr_escudo_vento).
//
//  O puzzle é OPCIONAL: o caminho pro boss não depende dele.
// ============================================================

#macro SUCATA_ENGRENAGEM 0
#macro SUCATA_CANO       1
#macro SUCATA_PLACA      2
#macro SUCATA_MOLA       3
#macro SUCATA_TIPOS      4


/// @desc Nome pra mostrar na tela (sem acento: a fnt_menu não tem).
function scr_sucata_nome(_tipo) {
    switch (_tipo) {
        case SUCATA_ENGRENAGEM: return "ENGRENAGEM";
        case SUCATA_CANO:       return "CANO";
        case SUCATA_PLACA:      return "PLACA";
        case SUCATA_MOLA:       return "MOLA";
    }
    return "SUCATA";
}


/// @desc Cor principal de cada tipo. Cada peça tem forma E cor
///       diferentes, pra dar pra distinguir mesmo de longe.
function scr_sucata_cor(_tipo) {
    switch (_tipo) {
        case SUCATA_ENGRENAGEM: return make_color_rgb(214, 142, 58);   // bronze
        case SUCATA_CANO:       return make_color_rgb(92, 148, 196);   // azul aço
        case SUCATA_PLACA:      return make_color_rgb(176, 180, 190);  // cinza claro
        case SUCATA_MOLA:       return make_color_rgb(104, 200, 112);  // verde
    }
    return c_gray;
}


/// @desc Desenha a FORMA de uma peça, centrada em (_cx, _cy).
///       É desenho por código, não sprite: assim a máquina usa a mesma
///       função pra mostrar a peça no painel, em tamanho menor.
/// @param {Real} _tipo
/// @param {Real} _cx
/// @param {Real} _cy
/// @param {Real} _esc    1 = tamanho normal (~44px)
/// @param {Real} _alpha
function scr_sucata_desenhar(_tipo, _cx, _cy, _esc, _alpha) {
    var _cor    = scr_sucata_cor(_tipo);
    var _escura = merge_color(_cor, c_black, 0.55);
    var _clara  = merge_color(_cor, c_white, 0.45);

    draw_set_alpha(_alpha);

    switch (_tipo) {

        case SUCATA_ENGRENAGEM:
            // gira devagar, pra parecer peça de máquina
            var _gira = current_time * 0.05;
            var _r = 15 * _esc;
            for (var _i = 0; _i < 8; _i++) {
                var _a = _gira + _i * 45;
                draw_set_colour(_escura);
                draw_line_width(_cx, _cy, _cx + lengthdir_x(_r + 9 * _esc, _a), _cy + lengthdir_y(_r + 9 * _esc, _a), 10 * _esc);
                draw_set_colour(_cor);
                draw_line_width(_cx, _cy, _cx + lengthdir_x(_r + 7 * _esc, _a), _cy + lengthdir_y(_r + 7 * _esc, _a), 7 * _esc);
            }
            draw_set_colour(_escura); draw_circle(_cx, _cy, _r + 1 * _esc, false);
            draw_set_colour(_cor);    draw_circle(_cx, _cy, _r - 1 * _esc, false);
            draw_set_colour(_clara);  draw_circle(_cx - 4 * _esc, _cy - 4 * _esc, _r * 0.35, false);
            draw_set_colour(_escura); draw_circle(_cx, _cy, _r * 0.38, false);
            break;

        case SUCATA_CANO:
            var _w = 22 * _esc, _h = 8 * _esc;
            draw_set_colour(_escura);
            draw_roundrect_ext(_cx - _w - 1, _cy - _h - 1, _cx + _w + 1, _cy + _h + 1, 6 * _esc, 6 * _esc, false);
            draw_set_colour(_cor);
            draw_roundrect_ext(_cx - _w, _cy - _h, _cx + _w, _cy + _h, 6 * _esc, 6 * _esc, false);
            draw_set_colour(_clara);
            draw_rectangle(_cx - _w + 4 * _esc, _cy - _h + 2 * _esc, _cx + _w - 4 * _esc, _cy - _h + 4 * _esc, false);
            // flanges nas pontas
            for (var _s = -1; _s <= 1; _s += 2) {
                var _fx = _cx + _s * (_w - 3 * _esc);
                draw_set_colour(_escura);
                draw_rectangle(_fx - 4 * _esc, _cy - _h - 5 * _esc, _fx + 4 * _esc, _cy + _h + 5 * _esc, false);
                draw_set_colour(_cor);
                draw_rectangle(_fx - 3 * _esc, _cy - _h - 4 * _esc, _fx + 3 * _esc, _cy + _h + 4 * _esc, false);
            }
            break;

        case SUCATA_PLACA:
            var _lx = 18 * _esc, _ly = 15 * _esc;
            draw_set_colour(_escura);
            draw_rectangle(_cx - _lx - 2, _cy - _ly - 2, _cx + _lx + 2, _cy + _ly + 2, false);
            draw_set_colour(_cor);
            draw_rectangle(_cx - _lx, _cy - _ly, _cx + _lx, _cy + _ly, false);
            draw_set_colour(_clara);
            draw_rectangle(_cx - _lx, _cy - _ly, _cx + _lx, _cy - _ly + 3 * _esc, false);
            // rebites nos cantos
            draw_set_colour(_escura);
            var _rb = 3 * _esc;
            draw_circle(_cx - _lx + 5 * _esc, _cy - _ly + 6 * _esc, _rb, false);
            draw_circle(_cx + _lx - 5 * _esc, _cy - _ly + 6 * _esc, _rb, false);
            draw_circle(_cx - _lx + 5 * _esc, _cy + _ly - 5 * _esc, _rb, false);
            draw_circle(_cx + _lx - 5 * _esc, _cy + _ly - 5 * _esc, _rb, false);
            // risco
            draw_line_width(_cx - 6 * _esc, _cy + 4 * _esc, _cx + 8 * _esc, _cy - 3 * _esc, 2 * _esc);
            break;

        case SUCATA_MOLA:
            var _alt = 17 * _esc, _larg = 13 * _esc, _voltas = 6;
            var _px = _cx - _larg, _py = _cy + _alt;
            for (var _v = 1; _v <= _voltas; _v++) {
                var _nx = (_v mod 2 == 0) ? _cx - _larg : _cx + _larg;
                var _ny = _cy + _alt - (2 * _alt) * (_v / _voltas);
                draw_set_colour(_escura); draw_line_width(_px, _py, _nx, _ny, 7 * _esc);
                draw_set_colour(_cor);    draw_line_width(_px, _py, _nx, _ny, 4 * _esc);
                _px = _nx; _py = _ny;
            }
            // tampas em cima e embaixo
            draw_set_colour(_escura);
            draw_rectangle(_cx - _larg - 3 * _esc, _cy + _alt - 1, _cx + _larg + 3 * _esc, _cy + _alt + 4 * _esc, false);
            draw_rectangle(_cx - _larg - 3 * _esc, _cy - _alt - 4 * _esc, _cx + _larg + 3 * _esc, _cy - _alt + 1, false);
            break;
    }

    draw_set_alpha(1);
    draw_set_colour(c_white);
}


/// @desc Faíscas de metal (reaproveita o oHitParticle do projeto).
function scr_sucata_faiscas(_x, _y, _cor1, _cor2, _quantas) {
    repeat (_quantas) {
        var _p = instance_create_depth(_x, _y, -60, oHitParticle);
        var _ang = random_range(190, 350);
        var _vel = random_range(1.5, 3.5);
        _p.dir_x = lengthdir_x(_vel, _ang);
        _p.dir_y = lengthdir_y(_vel, _ang);
        _p.color = choose(_cor1, _cor2);
        _p.radius = random_range(3, 7);
    }
}


/// @desc Manda uma peça voando de volta pro lugar de origem dela.
///       Usado quando a máquina recusa a peça, quando ela cai fora da
///       esteira certa, e quando uma prensa derruba ela da mão.
/// @return {Id.Instance} a peça nova, já voando
function scr_sucata_mandar_pra_casa(_x, _y, _tipo, _casa_x, _casa_y) {
    var _peca = instance_create_depth(_x, _y, -4, oSucata);
    _peca.tipo   = _tipo;
    _peca.casa_x = _casa_x;
    _peca.casa_y = _casa_y;
    with (_peca) scr_sucata_comecar_volta();
    return _peca;
}


/// @desc Põe ESTA peça (quem chama) no estado de voo de volta pra casa.
function scr_sucata_comecar_volta() {
    carregada   = false;
    voltando    = true;
    volta_t     = 0;
    volta_de_x  = x;
    volta_de_y  = y;
    depth       = -4;
}


/// @desc Se o jogador estiver carregando uma peça, ela cai da mão e
///       volta pro lugar. É o castigo das prensas.
function scr_sucata_derrubar() {
    if (!instance_exists(oPlayer)) return;
    var _peca = oPlayer.carregando_sucata;
    oPlayer.carregando_sucata = noone;
    if (!instance_exists(_peca)) return;

    with (_peca) {
        scr_sucata_faiscas(x + sprite_width * 0.5, y + sprite_height * 0.5, c_white, scr_sucata_cor(tipo), 8);
        scr_sucata_comecar_volta();
    }
}


/// @desc A máquina recebe uma peça pela boca e confere a ordem.
/// @param {Id.Instance} _maq   a oMaquinaSucata
/// @param {Real} _tipo         tipo da peça que chegou
/// @param {Real} _casa_x       de onde a peça veio (pra devolver se errar)
/// @param {Real} _casa_y
function scr_maquina_receber(_maq, _tipo, _casa_x, _casa_y) {
    with (_maq) {
        var _bx = (boca_x1 + boca_x2) * 0.5;
        var _by = (boca_y1 + boca_y2) * 0.5;

        if (!completo && _tipo == ordem[proxima]) {
            // ---- CERTA: acende no painel e fica ----
            proxima++;
            global.fase2_sucata_entregue = proxima;
            luz_certa_timer = 30;
            scr_sucata_faiscas(_bx, _by, c_lime, c_white, 14);

            if (proxima >= SUCATA_TIPOS) {
                completo = true;
                scr_sucata_puzzle_resolvido(_bx, _by);
                mensagem       = "ESCUDO DE VENTO LIBERADO!";
                mensagem_cor   = make_color_rgb(170, 235, 255);
                mensagem_timer = 240;
            } else {
                mensagem       = "CERTO! " + string(proxima) + "/" + string(SUCATA_TIPOS);
                mensagem_cor   = c_lime;
                mensagem_timer = 90;
            }
        } else {
            // ---- ERRADA: cospe de volta pro lugar de origem ----
            luz_errada_timer = 40;
            tremor = 8;
            scr_sucata_faiscas(_bx, _by, c_red, c_orange, 14);
            scr_sucata_mandar_pra_casa(boca_x1, boca_y1 - 70, _tipo, _casa_x, _casa_y);
            mensagem       = "ORDEM ERRADA";
            mensagem_cor   = c_red;
            mensagem_timer = 90;
        }
    }
}


/// @desc As 4 peças entraram na ordem certa: o puzzle foi resolvido.
///       Quem chama é a oMaquinaSucata.
function scr_sucata_puzzle_resolvido(_x, _y) {

    // 1. O prêmio principal: escudo de vento na luta do Cagliostro.
    //    O oGameController da Fase2Boss lê isto e cria o oEscudoVento.
    global.escudo_vento_conquistado = true;

    // 2. Os prêmios que o puzzle já dava antes continuam:
    //    a tesoura passa a cortar o chapéu do Cagliostro...
    global.fase2_collectibles_complete = true;
    //    ...e um coração permanente, igual ao lixo da Fase 1.
    scr_grant_permanent_heart();

    // 3. Efeito grande em cima do jogador.
    var _ax = instance_exists(oPlayer) ? oPlayer.x : _x;
    var _ay = instance_exists(oPlayer) ? oPlayer.y - 30 : _y;
    repeat (28) {
        var _p = instance_create_depth(_ax, _ay, -60, oHitParticle);
        var _ang = random(360);
        var _vel = random_range(1, 3.2);
        _p.dir_x = lengthdir_x(_vel, _ang);
        _p.dir_y = lengthdir_y(_vel, _ang);
        _p.color = choose(c_white, make_color_rgb(170, 235, 255), make_color_rgb(120, 255, 200));
        _p.radius = random_range(8, 15);
        _p.fade_speed = 0.03;
    }
}
