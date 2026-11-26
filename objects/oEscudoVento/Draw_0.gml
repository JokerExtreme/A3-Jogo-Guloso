if (alpha_atual <= 0) exit;

var _branco = make_color_rgb(235, 250, 255);
var _ciano  = make_color_rgb(150, 225, 255);
var _forca  = cargas / cargas_max;           // fica mais fraco a cada carga gasta
var _brilho = flash / 20;


// ============================================================
//  FAIXAS DE VENTO
//  Três arcos girando em sentidos e velocidades diferentes. Cada arco
//  é grosso no meio e fino nas pontas, que é o que dá a cara de vento.
// ============================================================
var _faixas = 3;
for (var _f = 0; _f < _faixas; _f++) {
    var _r     = raio + _f * 7;
    var _vira  = (_f mod 2 == 0) ? 1 : -1;
    var _ini   = giro * (1 + _f * 0.35) * _vira + _f * 120;
    var _abre  = 150 + _f * 25;                 // tamanho do arco em graus
    var _segs  = 16;
    var _cor   = merge_color(_ciano, _branco, _f / (_faixas - 1));

    var _ax = x + lengthdir_x(_r, _ini);
    var _ay = y + lengthdir_y(_r * 0.92, _ini);
    for (var _s = 1; _s <= _segs; _s++) {
        var _t  = _s / _segs;
        var _an = _ini + _abre * _t;
        var _bx = x + lengthdir_x(_r, _an);
        var _by = y + lengthdir_y(_r * 0.92, _an);
        var _grosso = 1 + sin(_t * pi) * (2.6 + _brilho * 3);
        draw_set_alpha(alpha_atual * (0.25 + sin(_t * pi) * 0.55) * (0.45 + _forca * 0.55));
        draw_set_colour(_cor);
        draw_line_width(_ax, _ay, _bx, _by, _grosso);
        _ax = _bx; _ay = _by;
    }
}


// ============================================================
//  RISCOS DE AR passando
// ============================================================
for (var _k = 0; _k < 6; _k++) {
    var _an2 = giro * 1.8 + _k * 60;
    var _rr  = raio - 6 + sin(current_time * 0.004 + _k) * 8;
    var _x1  = x + lengthdir_x(_rr, _an2);
    var _y1  = y + lengthdir_y(_rr, _an2);
    var _x2  = x + lengthdir_x(_rr, _an2 + 18);
    var _y2  = y + lengthdir_y(_rr, _an2 + 18);
    draw_set_alpha(alpha_atual * 0.5 * _forca);
    draw_set_colour(_branco);
    draw_line_width(_x1, _y1, _x2, _y2, 1.5);
}


// ============================================================
//  CARGAS: uma "folha" de vento por ataque que ainda dá pra bloquear
// ============================================================
for (var _c = 0; _c < cargas; _c++) {
    var _an3 = -giro * 1.2 + _c * (360 / cargas_max);
    var _px  = x + lengthdir_x(raio - 14, _an3);
    var _py  = y + lengthdir_y(raio - 14, _an3);
    draw_set_alpha(alpha_atual * 0.95);
    draw_set_colour(_ciano);
    draw_ellipse(_px - 6, _py - 3, _px + 6, _py + 3, false);
    draw_set_colour(_branco);
    draw_ellipse(_px - 3, _py - 1.5, _px + 3, _py + 1.5, false);
}


// ============================================================
//  BLOQUEIO: anel que explode pra fora
// ============================================================
if (flash > 0) {
    var _anel = raio + (20 - flash) * 3.5;
    draw_set_alpha(_brilho * 0.8);
    draw_set_colour(_branco);
    draw_circle(x, y, _anel, true);
    draw_circle(x, y, _anel - 1, true);
    draw_set_alpha(_brilho * 0.15);
    draw_circle(x, y, _anel, false);
}

draw_set_alpha(1);
draw_set_colour(c_white);
