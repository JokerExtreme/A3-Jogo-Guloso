var _has_player = instance_exists(target_player);
var _has_boss   = instance_exists(target_boss);

// Declarado AQUI, fora do if, de propósito.
//
// Antes cada ramo do if fazia o seu próprio "var _goal_x", e as linhas
// de lerp lá embaixo liam a variável depois que o bloco já tinha
// fechado. O GameMaker avisava (GM2043: acessando variável local fora
// do escopo onde foi definida) — funcionava por sorte, mas é um
// comportamento que a linguagem não garante.
//
// Com a declaração aqui em cima existe UMA variável só, viva do começo
// ao fim do evento, e cada ramo apenas atribui valor a ela.
var _goal_x = cam_x;
var _goal_y = cam_y;

if (_has_player && _has_boss) {
    // Ponto médio entre player e boss
    var _goal_x = (target_player.x + target_boss.x) / 2;
    var _goal_y = (target_player.y + target_boss.y) / 2;

<<<<<<< Updated upstream
} else if (_has_player) {
    // Boss morreu/não existe mais: segue só o player
    var _goal_x = target_player.x;
    var _goal_y = target_player.y;

} else {
    // Nenhum dos dois existe (raro) — mantém a posição atual
    var _goal_x = cam_x;
    var _goal_y = cam_y;
=======
    var _content_left = min(target_player.bbox_left, _boss_left);
    var _content_right = max(target_player.bbox_right, _boss_right);
    var _content_top = min(target_player.bbox_top, _boss_top);
    var _content_bottom = max(target_player.bbox_bottom, _boss_bottom);

    _goal_x = (_content_left + _content_right) * 0.5;
    _goal_y = (_content_top + _content_bottom) * 0.5;
} else if (_has_player) {
    _goal_x = target_player.x;
    _goal_y = target_player.y;
>>>>>>> Stashed changes
}
// Sem boss e sem player a câmera fica onde está — é o valor que
// _goal_x e _goal_y já receberam lá em cima.

// Suaviza o movimento até o alvo
cam_x = lerp(cam_x, _goal_x, cam_lerp);
cam_y = lerp(cam_y, _goal_y, cam_lerp);

var _cam_x = cam_x - cam_width * 0.5;
var _cam_y = cam_y - cam_height * 0.5;

_cam_x = clamp(
    _cam_x,
    0,
    max(0, room_width - cam_width)
);

_cam_y = clamp(
    _cam_y,
    0,
    max(0, room_height - cam_height)
);

_cam_x = floor(_cam_x);
_cam_y = floor(_cam_y);

if (shake_amount > 0) {
    _cam_x += random_range(-shake_amount, shake_amount);
    _cam_y += random_range(-shake_amount, shake_amount);
    shake_amount = max(shake_amount - 0.5, 0);
}

camera_set_view_pos(
    camera,
    _cam_x,
    _cam_y
);