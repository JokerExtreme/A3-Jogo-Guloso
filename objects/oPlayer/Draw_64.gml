// ===== HUD DE VIDA =====
// Quadradinhos no canto superior esquerdo, um por ponto de vida.
var _pad  = 20;
var _size = 22;
var _gap  = 6;
var _dim  = make_colour_rgb(55, 55, 65);

draw_set_alpha(1);

for (var i = 0; i < hp_max; i++) {
    var _x1 = _pad + i * (_size + _gap);
    var _y1 = _pad;
    var _c  = (i < hp) ? c_red : _dim;

    draw_rectangle_colour(_x1, _y1, _x1 + _size, _y1 + _size,
                          _c, _c, _c, _c, false);
    draw_rectangle_colour(_x1, _y1, _x1 + _size, _y1 + _size,
                          c_black, c_black, c_black, c_black, true);
}
