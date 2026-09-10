// ============================================================
//  scr_combat — funções de dano compartilhadas entre player e inimigos.
//
//  Para usar damage_deal(), a instância alvo precisa ter no Create:
//      hp, hp_max, iframes, iframes_max, flash_timer, flash_time, hsp, vsp
//  (opcionalmente hitstun e hitstun_max, para ficar atordoada ao levar dano)
// ============================================================

/// @desc Tira vida de uma instância, dá invencibilidade, faz piscar e empurra pra longe da fonte.
/// @param {Id.Instance} _target  quem vai levar o dano
/// @param {Real} _amount         quantos pontos de vida tirar
/// @param {Real} _from_x         x de quem causou o dano (define pra que lado empurra)
/// @param {Real} _kb_h           força horizontal do empurrão
/// @param {Real} _kb_v           força vertical do empurrão (negativo = pra cima)
/// @return {Bool}                true se o dano foi realmente aplicado
function damage_deal(_target, _amount, _from_x, _kb_h = 4, _kb_v = -4) {
    if (!instance_exists(_target)) return false;
    if (_target.iframes > 0)       return false;   // ainda está invencível
    if (_target.hp <= 0)           return false;   // já morreu, não bate em defunto

    _target.hp         -= _amount;
    _target.iframes     = _target.iframes_max;
    _target.flash_timer = _target.flash_time;

    // empurra pro lado oposto de quem bateu
    var _dir = sign(_target.x - _from_x);
    if (_dir == 0) _dir = choose(-1, 1);
    _target.hsp = _dir * _kb_h;
    _target.vsp = _kb_v;

    // hitstun é opcional: só quem tem hitstun_max fica atordoado
    if (variable_instance_exists(_target, "hitstun_max")) {
        _target.hitstun = _target.hitstun_max;
    }

    return true;
}

/// @desc Desenha a instância, opcionalmente toda branca. Usar dentro de um evento Draw.
/// @param {Bool} _flash  true = desenha o "flash" branco de dano
function draw_self_flash(_flash) {
    if (_flash) {
        gpu_set_fog(true, c_white, 0, 0);
        draw_self();
        gpu_set_fog(false, c_white, 0, 0);
    } else {
        draw_self();
    }
}
