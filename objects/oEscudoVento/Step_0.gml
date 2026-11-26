if (!instance_exists(oPlayer)) exit;

var _pl = instance_find(oPlayer, 0);
x = _pl.x + 8;              // centro do corpo do jogador
y = _pl.y - 30;
depth = _pl.depth - 2;

giro += dissipando ? 9 : 4;
if (flash > 0) flash--;

if (dissipando) {
    alpha_atual -= 0.03;
    raio += 0.8;            // abre e se desfaz
    if (alpha_atual <= 0) instance_destroy();
} else {
    alpha_atual = min(alpha_atual + 0.04, 1);
}
