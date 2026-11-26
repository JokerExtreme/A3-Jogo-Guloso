// Mesma forma da peça solta, um pouco tremida pela vibração da esteira.
var _treme = sin(current_time * 0.09 + x) * 0.8;
scr_sucata_desenhar(tipo, x + sprite_width * 0.5, y + sprite_height * 0.5 + 8 + _treme, 1, 1);
