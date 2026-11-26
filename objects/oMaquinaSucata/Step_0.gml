if (luz_certa_timer  > 0) luz_certa_timer--;
if (luz_errada_timer > 0) luz_errada_timer--;
if (mensagem_timer   > 0) mensagem_timer--;
if (tremor > 0) tremor = max(tremor - 0.5, 0);

// Fumacinha da chaminé (mais forte depois de resolvido).
fumaca_timer--;
if (fumaca_timer <= 0) {
    fumaca_timer = completo ? 8 : 22;
    var _p = instance_create_depth(x + largura - 34 + random_range(-4, 4), y - 30, depth - 1, oHitParticle);
    _p.dir_x = random_range(-0.3, 0.3);
    _p.dir_y = random_range(-1.4, -0.8);
    _p.color = completo ? make_color_rgb(170, 235, 255) : make_color_rgb(120, 124, 130);
    _p.radius = random_range(6, 11);
    _p.fade_speed = 0.02;
}
