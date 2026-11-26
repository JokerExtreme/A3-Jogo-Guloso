// ============================================================
//  scr_escudo_vento — o escudo de vento bloqueando um ataque.
//
//  Quem chama é o scr_damage_player, antes de tirar vida. Se existe um
//  oEscudoVento com carga, o ataque é anulado e gasta uma carga.
// ============================================================

/// @desc Tem escudo de vento ativo, com carga sobrando?
/// @return {Bool}
function scr_escudo_vento_ativo() {
    if (!instance_exists(oEscudoVento)) return false;
    var _e = instance_find(oEscudoVento, 0);
    return (_e.cargas > 0) && !_e.dissipando;
}


/// @desc O escudo bloqueia um ataque: gasta uma carga e solta a rajada.
/// @param {Real} _origem_x  de onde veio o ataque (a rajada vai pra lá)
function scr_escudo_vento_bloquear(_origem_x) {
    with (oEscudoVento) {
        cargas--;
        flash = 20;

        // Rajada de vento apontada pra quem atacou.
        var _dir = (_origem_x < x) ? 180 : 0;
        repeat (18) {
            var _p = instance_create_depth(x, y, depth - 1, oHitParticle);
            var _a = _dir + random_range(-55, 55);
            var _v = random_range(1.5, 3.2);
            _p.dir_x = lengthdir_x(_v, _a);
            _p.dir_y = lengthdir_y(_v, _a);
            _p.color = choose(c_white, make_color_rgb(150, 225, 255), make_color_rgb(235, 250, 255));
            _p.radius = random_range(4, 9);
            _p.fade_speed = 0.045;
        }

        if (instance_exists(oCameraController_boss)) {
            oCameraController_boss.shake_amount = max(oCameraController_boss.shake_amount, 3);
        }

        if (cargas <= 0) dissipando = true;
    }
}
