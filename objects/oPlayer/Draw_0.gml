if (flash_timer > 0) {
    // frame do impacto: todo branco
    draw_self_flash(true);
}
else if (iframes > 0) {
    // pisca enquanto está invencível
    var _a = ((iframes div 4) % 2 == 0) ? 0.35 : 1;
    draw_sprite_ext(sprite_index, image_index, x, y,
                    image_xscale, image_yscale, image_angle, image_blend, _a);
}
else {
    draw_self();
}
