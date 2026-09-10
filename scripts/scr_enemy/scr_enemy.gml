// ============================================================
//  scr_enemy — funções auxiliares usadas pelo oEnemyParent.
//  Todas rodam no contexto de quem chamou (usam hsp, vsp, bbox_* da instância)
//  e tratam oGround como chão/parede, igual o oPlayer faz.
// ============================================================

/// @desc Move usando hsp/vsp e para exatamente encostado no oGround (pixel a pixel).
function enemy_move_and_collide() {
    // --- horizontal ---
    if (place_meeting(x + hsp, y, oGround)) {
        while (!place_meeting(x + sign(hsp), y, oGround)) {
            x += sign(hsp);
        }
        hsp = 0;
    }
    x += hsp;

    // --- vertical ---
    if (place_meeting(x, y + vsp, oGround)) {
        while (!place_meeting(x, y + sign(vsp), oGround)) {
            y += sign(vsp);
        }
        vsp = 0;
    }
    y += vsp;
}

/// @desc Existe chão logo à frente? É isso que impede o inimigo de andar pra fora da plataforma.
/// @param {Real} _dir  -1 (esquerda) ou 1 (direita)
/// @return {Bool}
function enemy_floor_ahead(_dir) {
    var _fx = x + _dir * ((bbox_right - bbox_left) * 0.5 + 4);
    var _fy = bbox_bottom + 6;
    return collision_point(_fx, _fy, oGround, false, true) != noone;
}

/// @desc Existe parede logo à frente? (testa 3px acima do chão pra não detectar o próprio piso)
/// @param {Real} _dir  -1 ou 1
/// @return {Bool}
function enemy_wall_ahead(_dir) {
    return place_meeting(x + _dir * 2, y - 3, oGround);
}

/// @desc Retângulo do golpe corpo a corpo, na frente do inimigo.
/// @param {Real} _dir  -1 ou 1
/// @return {Id.Instance}  o oPlayer atingido, ou noone
function enemy_attack_box(_dir) {
    var _cy = (bbox_top + bbox_bottom) * 0.5;
    var _x1 = (_dir > 0) ? bbox_right                : bbox_left - attack_reach;
    var _x2 = (_dir > 0) ? bbox_right + attack_reach : bbox_left;

    return collision_rectangle(_x1, _cy - attack_h * 0.5,
                               _x2, _cy + attack_h * 0.5,
                               oPlayer, false, true);
}
