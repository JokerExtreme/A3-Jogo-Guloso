// ============================================================
//  scr_plataforma — arte das plataformas que não têm tile.
// ============================================================

/// @desc Chamado no Draw de um oGround. Se não houver tile da camada
///       "Tiles_1" em cima desta plataforma, desenha a ilha do tileset
///       (tiles 21, 22 e 23) encaixada exatamente na caixa de colisão.
///
///       POR QUE: nas salas de boss a arte das plataformas vem dos tiles,
///       mas nem toda plataforma de colisão ganhou tile. Na BossRoom eram
///       3 de 5 sem desenho, na Fase2Boss 2 de 3: o jogador pisava no ar.
///       Assim arte e colisão ficam alinhadas por construção — se a equipe
///       mover a plataforma, o desenho vai junto; se pintar um tile em
///       cima dela, isto para de desenhar sozinho.
function scr_plataforma_ilha_se_faltar_tile() {
    var _l = bbox_left, _r = bbox_right, _t = bbox_top, _b = bbox_bottom;

    // Descobre uma vez só se há tile em cima (-1 = ainda não sei).
    if (tem_tile_por_cima == -1) {
        tem_tile_por_cima = false;
        var _camada = layer_get_id("Tiles_1");
        if (_camada != -1) {
            var _mapa = layer_tilemap_get_id(_camada);
            if (_mapa != -1) {
                var _tile = tilemap_get_at_pixel(_mapa, (_l + _r) * 0.5, (_t + _b) * 0.5);
                tem_tile_por_cima = (_tile != -1) && ((_tile & tile_index_mask) != 0);
            }
        }
    }
    if (tem_tile_por_cima) return;

    // Dentro dos 3 tiles (384x128, que começam em x 0 / y 384 do
    // Tileset_spr), a ilha opaca ocupa x 41..343 e y 54..127 — o resto
    // é transparente. Escala essa caixa pra caber na colisão.
    var _ilha_x = 41, _ilha_y = 54, _ilha_w = 303, _ilha_h = 74;
    var _esc_x = (_r - _l + 1) / _ilha_w;
    var _esc_y = (_b - _t + 1) / _ilha_h;
    draw_sprite_part_ext(Tileset_spr, 0, 0, 384, 384, 128,
        _l - _ilha_x * _esc_x, _t - _ilha_y * _esc_y,
        _esc_x, _esc_y, c_white, 1);
}
