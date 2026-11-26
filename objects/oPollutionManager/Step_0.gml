// Na Fase 2 o coletável é a SUCATA, não o lixo — e ela só conta como
// resolvida depois de entrar na máquina. Então a barra mede as peças
// que ainda estão soltas pela fase, na mão do jogador ou andando na
// esteira.
//
// Antes esta linha contava oTrashCollectible em qualquer sala. Como a
// Fase 2 não tem nenhum lixo, a barra dela nascia em 0% ("purificada")
// e o Cagliostro já ganhava o bônus de velocidade de graça.
var _remaining;
if (tracked_room == Fase2) {
    _remaining = instance_number(oSucata) + instance_number(oSucataNaEsteira);
} else {
    _remaining = instance_number(oTrashCollectible);
}

if (total_collectibles < 0) total_collectibles = max(1, _remaining);
var _pollution = clamp((_remaining / max(total_collectibles, 1)) * 100, 0, 100);

global.pollution_pct = _pollution;

if (tracked_room == Fase2) {
    global.fase2_pollution_pct = _pollution;
} else {
    global.fase1_pollution_pct = _pollution;
}
