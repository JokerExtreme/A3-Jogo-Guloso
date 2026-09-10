// pisca de branco no frame em que leva dano
draw_self_flash(flash_timer > 0);

// barrinha de vida — só aparece depois que o inimigo é machucado
if (state != "dead" && hp > 0 && hp < hp_max) {
    var _w  = 40;
    var _h  = 5;
    var _bx = x - _w * 0.5;
    var _by = bbox_top - 12;

    draw_set_alpha(0.85);
    draw_rectangle_colour(_bx - 1, _by - 1, _bx + _w + 1, _by + _h + 1,
                          c_black, c_black, c_black, c_black, false);

    var _fill = _w * (hp / hp_max);
    draw_rectangle_colour(_bx, _by, _bx + _fill, _by + _h,
                          c_red, c_red, c_red, c_red, false);
    draw_set_alpha(1);
}
