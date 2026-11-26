var _tx = (tremor > 0) ? random_range(-tremor, tremor) : 0;
var _x1 = x + _tx, _y1 = y;
var _x2 = _x1 + largura, _y2 = y + altura;

var _aco      = make_color_rgb(58, 64, 74);
var _aco_cl   = make_color_rgb(86, 94, 106);
var _aco_esc  = make_color_rgb(32, 36, 42);
var _amarelo  = make_color_rgb(230, 186, 40);


// ============================================================
//  CORPO
// ============================================================
// chaminé
draw_set_colour(_aco_esc);
draw_rectangle(_x2 - 46, _y1 - 34, _x2 - 22, _y1, false);
draw_set_colour(_aco_cl);
draw_rectangle(_x2 - 50, _y1 - 40, _x2 - 18, _y1 - 32, false);

// caixa
draw_set_colour(_aco_esc);
draw_rectangle(_x1 - 3, _y1 - 3, _x2 + 3, _y2, false);
draw_set_colour(_aco);
draw_rectangle(_x1, _y1, _x2, _y2, false);
draw_set_colour(_aco_cl);
draw_rectangle(_x1, _y1, _x2, _y1 + 6, false);

// faixa de aviso amarela e preta
var _fy1 = _y1 + 22, _fy2 = _y1 + 40;
draw_set_colour(_amarelo);
draw_rectangle(_x1, _fy1, _x2, _fy2, false);
draw_set_colour(c_black);
for (var _s = _x1 - 20; _s < _x2; _s += 24) {
    var _a = max(_s, _x1), _b = min(_s + 12, _x2);
    if (_b > _a) draw_triangle(_a, _fy2, _b, _fy1, min(_b + 12, _x2), _fy1, false);
}

// rebites
draw_set_colour(_aco_esc);
for (var _r = _x1 + 10; _r < _x2 - 4; _r += 30) {
    draw_circle(_r, _y1 + 54, 3, false);
    draw_circle(_r, _y2 - 10, 3, false);
}

// lâmpada de status: verde quando acerta, vermelha quando erra
var _lamp = _aco_esc;
if (luz_certa_timer  > 0) _lamp = c_lime;
if (luz_errada_timer > 0) _lamp = ((luz_errada_timer div 5) mod 2 == 0) ? c_red : _aco_esc;
if (completo)             _lamp = make_color_rgb(170, 235, 255);
draw_set_colour(_aco_esc);
draw_circle(_x2 - 30, _y1 + 80, 13, false);
draw_set_colour(_lamp);
draw_circle(_x2 - 30, _y1 + 80, 10, false);
if (_lamp != _aco_esc) {
    draw_set_alpha(0.25);
    draw_circle(_x2 - 30, _y1 + 80, 22, false);
    draw_set_alpha(1);
}


// ============================================================
//  BOCA (onde a esteira entrega a peça)
// ============================================================
var _bx1 = _x1 - 2, _by1 = boca_y1 + 4, _bx2 = _x1 + 60, _by2 = _y2 - 4;
draw_set_colour(c_black);
draw_rectangle(_bx1, _by1, _bx2, _by2, false);
// dentes da trituradora girando
draw_set_colour(_aco_cl);
var _gira = (current_time * 0.02) mod 12;
for (var _d = _by1 + _gira - 12; _d < _by2; _d += 12) {
    if (_d >= _by1) draw_triangle(_bx2 - 2, _d, _bx2 - 2, _d + 8, _bx2 - 12, _d + 4, false);
}
// moldura amarela da boca
draw_set_colour(_amarelo);
draw_rectangle(_bx1, _by1, _bx2, _by1 + 5, false);
draw_rectangle(_bx1, _by1, _bx1 + 5, _by2, false);


// ============================================================
//  PAINEL: a ordem que a máquina quer
// ============================================================
var _slot = 50, _esp = 8;
var _pw = SUCATA_TIPOS * _slot + (SUCATA_TIPOS - 1) * _esp + 20;
var _ph = _slot + 34;
var _px1 = (_x1 + _x2) * 0.5 - _pw * 0.5;
var _py1 = _y1 - 52 - _ph;

// haste que segura o painel
draw_set_colour(_aco_esc);
draw_rectangle((_x1 + _x2) * 0.5 - 4, _py1 + _ph, (_x1 + _x2) * 0.5 + 4, _y1, false);

// tela
draw_set_colour(_aco_esc);
draw_rectangle(_px1 - 3, _py1 - 3, _px1 + _pw + 3, _py1 + _ph + 3, false);
draw_set_colour(make_color_rgb(14, 22, 26));
draw_rectangle(_px1, _py1, _px1 + _pw, _py1 + _ph, false);

draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

for (var _i = 0; _i < SUCATA_TIPOS; _i++) {
    var _sx = _px1 + 10 + _i * (_slot + _esp);
    var _sy = _py1 + 8;
    var _feita  = (_i < proxima);
    var _agora  = (_i == proxima) && !completo;
    var _pisca  = (current_time div 300) mod 2 == 0;

    // moldura do slot
    var _moldura = make_color_rgb(50, 60, 66);
    if (_feita) _moldura = c_lime;
    if (_agora && _pisca) _moldura = _amarelo;
    if (_agora && luz_errada_timer > 0) _moldura = c_red;
    draw_set_colour(_moldura);
    draw_rectangle(_sx, _sy, _sx + _slot, _sy + _slot, false);
    draw_set_colour(_feita ? make_color_rgb(18, 60, 30) : make_color_rgb(24, 32, 38));
    draw_rectangle(_sx + 3, _sy + 3, _sx + _slot - 3, _sy + _slot - 3, false);

    // a peça
    scr_sucata_desenhar(ordem[_i], _sx + _slot * 0.5, _sy + _slot * 0.5, 0.72, (_feita || _agora) ? 1 : 0.55);

    // número embaixo
    draw_set_colour(_feita ? c_lime : (_agora ? _amarelo : c_gray));
    draw_text_transformed(_sx + _slot * 0.5, _sy + _slot + 12, string(_i + 1), 0.4, 0.4, 0);
}


// ============================================================
//  MENSAGEM (CERTO / ORDEM ERRADA / ESCUDO LIBERADO)
// ============================================================
if (mensagem_timer > 0) {
    var _alpha = min(1, mensagem_timer / 20);
    var _sobe  = (90 - min(mensagem_timer, 90)) * 0.2;
    draw_set_alpha(_alpha);
    draw_set_colour(c_black);
    draw_text_transformed((_x1 + _x2) * 0.5 + 2, _py1 - 22 - _sobe + 2, mensagem, 0.6, 0.6, 0);
    draw_set_colour(mensagem_cor);
    draw_text_transformed((_x1 + _x2) * 0.5, _py1 - 22 - _sobe, mensagem, 0.6, 0.6, 0);
    draw_set_alpha(1);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);
