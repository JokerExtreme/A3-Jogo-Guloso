var _l = bbox_left, _r = bbox_right, _t = bbox_top, _b = bbox_bottom;

var _aco     = make_color_rgb(70, 76, 86);
var _aco_cl  = make_color_rgb(128, 136, 148);
var _aco_esc = make_color_rgb(32, 36, 42);
var _amarelo = make_color_rgb(230, 186, 40);


// ---- trilho: mostra por onde a plataforma anda (só nas móveis) ----
if (distancia > 0) {
    var _w = _r - _l, _h = _b - _t;
    var _ax = inicio_x + (_w * 0.5), _ay = inicio_y + (_h * 0.5);
    var _bx = _ax + desloc_x,        _by = _ay + desloc_y;
    draw_set_alpha(0.45);
    draw_set_colour(_aco_esc);
    draw_line_width(_ax, _ay, _bx, _by, 6);
    draw_set_colour(_amarelo);
    var _n = max(1, floor(point_distance(_ax, _ay, _bx, _by) / 26));
    for (var _k = 0; _k <= _n; _k++) {
        draw_circle(lerp(_ax, _bx, _k / _n), lerp(_ay, _by, _k / _n), 2, false);
    }
    draw_set_alpha(1);
}


// ---- a plataforma ----
draw_set_colour(_aco_esc);
draw_rectangle(_l - 2, _t - 2, _r + 2, _b + 2, false);
draw_set_colour(_aco);
draw_rectangle(_l, _t, _r, _b, false);

// chapa de cima, mais clara (é onde se pisa)
draw_set_colour(_aco_cl);
draw_rectangle(_l, _t, _r, _t + 6, false);

// grade
draw_set_colour(_aco_esc);
for (var _g = _l + 12; _g < _r - 6; _g += 16) {
    draw_line(_g, _t + 9, _g, _b - 8);
}

// faixa de aviso embaixo
var _fy = _b - 7;
draw_set_colour(_amarelo);
draw_rectangle(_l, _fy, _r, _b, false);
draw_set_colour(c_black);
for (var _s = _l - 10; _s < _r; _s += 14) {
    var _a = max(_s, _l), _c = min(_s + 7, _r);
    if (_c > _a) draw_triangle(_a, _b, _c, _fy, min(_c + 7, _r), _fy, false);
}

// luzinhas nas pontas das plataformas móveis (piscam quando vão sair)
if (distancia > 0) {
    var _vai = (espera_timer > 0 && espera_timer < 24 && (espera_timer div 4) mod 2 == 0);
    draw_set_colour(_vai ? c_orange : make_color_rgb(60, 160, 90));
    draw_circle(_l + 6, _t + 14, 3, false);
    draw_circle(_r - 6, _t + 14, 3, false);
}

draw_set_colour(c_white);
