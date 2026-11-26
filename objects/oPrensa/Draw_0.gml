var _tx = (tremor > 0) ? random_range(-tremor, tremor) : 0;
var _x1 = x + _tx, _x2 = x + largura + _tx;
var _cx = (_x1 + _x2) * 0.5;

var _aco     = make_color_rgb(70, 76, 86);
var _aco_cl  = make_color_rgb(120, 128, 140);
var _aco_esc = make_color_rgb(34, 38, 44);
var _amarelo = make_color_rgb(230, 186, 40);


// ---- sombra no chão: avisa onde ela vai cair ----
var _perto = 1 - clamp((baixo_y - cabeca_y) / max(1, baixo_y - alto_y), 0, 1);
draw_set_alpha(0.18 + _perto * 0.35);
draw_set_colour(c_black);
draw_ellipse(_x1 + 4, chao_y - 6, _x2 - 4, chao_y + 4, false);
draw_set_alpha(1);

// ---- haste do pistão ----
draw_set_colour(_aco_esc);
draw_rectangle(_cx - 11, y + cilindro_alt - 4, _cx + 11, cabeca_y + 2, false);
draw_set_colour(_aco_cl);
draw_rectangle(_cx - 8, y + cilindro_alt - 4, _cx + 8, cabeca_y + 2, false);
draw_set_colour(c_white);
draw_set_alpha(0.35);
draw_rectangle(_cx - 6, y + cilindro_alt - 4, _cx - 3, cabeca_y + 2, false);
draw_set_alpha(1);

// ---- cilindro lá em cima ----
draw_set_colour(_aco_esc);
draw_rectangle(_cx - 26, y - 2, _cx + 26, y + cilindro_alt, false);
draw_set_colour(_aco);
draw_rectangle(_cx - 23, y, _cx + 23, y + cilindro_alt - 3, false);
// luz de aviso: pisca vermelho antes de descer
var _luz = _aco_esc;
if (estado == "aviso")    _luz = ((timer div 5) mod 2 == 0) ? c_red : make_color_rgb(90, 20, 20);
if (estado == "descendo") _luz = c_red;
draw_set_colour(_luz);
draw_circle(_cx, y + 16, 7, false);
if (_luz == c_red) {
    draw_set_alpha(0.3);
    draw_circle(_cx, y + 16, 16, false);
    draw_set_alpha(1);
}

// ---- cabeça ----
var _hy1 = cabeca_y, _hy2 = cabeca_y + cabeca_alt;
draw_set_colour(_aco_esc);
draw_rectangle(_x1 - 3, _hy1 - 3, _x2 + 3, _hy2, false);
draw_set_colour(_aco);
draw_rectangle(_x1, _hy1, _x2, _hy2 - 14, false);
draw_set_colour(_aco_cl);
draw_rectangle(_x1, _hy1, _x2, _hy1 + 5, false);
// faixa amarela e preta na borda de baixo
draw_set_colour(_amarelo);
draw_rectangle(_x1, _hy2 - 14, _x2, _hy2, false);
draw_set_colour(c_black);
for (var _s = _x1 - 14; _s < _x2; _s += 18) {
    var _a = max(_s, _x1), _b = min(_s + 9, _x2);
    if (_b > _a) draw_triangle(_a, _hy2, _b, _hy2 - 14, min(_b + 9, _x2), _hy2 - 14, false);
}
// parafusos
draw_set_colour(_aco_esc);
draw_circle(_x1 + 10, _hy1 + 16, 3, false);
draw_circle(_x2 - 10, _hy1 + 16, 3, false);

draw_set_colour(c_white);
