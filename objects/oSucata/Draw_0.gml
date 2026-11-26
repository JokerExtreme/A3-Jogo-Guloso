var _cx = x + sprite_width  * 0.5;
var _cy = y + sprite_height * 0.5;

// No chão a peça balança um pouco, pra chamar a atenção. Só no desenho:
// a posição de verdade (x, y) fica parada, senão atrapalha a gravidade.
var _bob = (!carregada && !voltando) ? sin(degtorad(bob_fase)) * 3 : 0;

// Sombra no chão
if (!carregada && !voltando) {
    draw_set_alpha(0.25);
    draw_set_colour(c_black);
    draw_ellipse(_cx - 18, y + sprite_height - 5, _cx + 18, y + sprite_height + 2, false);
    draw_set_alpha(1);
}

scr_sucata_desenhar(tipo, _cx, _cy + 8 + _bob, 1, voltando ? 0.8 : 1);


// ---- dica de controle, só quando dá pra fazer algo ----
if (voltando) exit;
var _player = instance_find(oPlayer, 0);
if (!instance_exists(_player)) exit;

var _texto = "";

if (carregada) {
    var _esteira = instance_nearest(_player.x, _player.y, oFactoryConveyor);
    var _dist = 1000000;
    if (instance_exists(_esteira)) {
        var _px = clamp(_player.x, _esteira.bbox_left, _esteira.bbox_right);
        var _py = clamp(_player.y, _esteira.bbox_top,  _esteira.bbox_bottom);
        _dist = point_distance(_player.x, _player.y, _px, _py);
    }
    _texto = (_dist <= raio_esteira) ? controls_label(Bind.interact) + " - POR NA ESTEIRA" : controls_label(Bind.interact) + " - SOLTAR";

} else if (point_distance(_cx, _cy, _player.x, _player.y) <= raio_pegar
       &&  _player.carregando_sucata == noone) {
    _texto = controls_label(Bind.interact) + " - PEGAR " + scr_sucata_nome(tipo);
}

if (_texto == "") exit;

draw_set_font(fnt_menu);            // sem acento: a fnt_menu não tem
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_colour(c_black);
draw_text_transformed(_cx + 1, y - 7, _texto, 0.45, 0.45, 0);
draw_set_colour(c_white);
draw_text_transformed(_cx, y - 8, _texto, 0.45, 0.45, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
