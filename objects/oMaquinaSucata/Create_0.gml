// ============================================================
//  oMaquinaSucata — a máquina no fim da esteira, com o painel.
//
//  Sorteia a ordem dos 4 tipos de peça e mostra no painel em cima
//  dela. Recebe as peças pela BOCA (do lado esquerdo, na altura da
//  esteira) e confere: certa acende, errada é cuspida de volta.
//  Quem faz a conferência é o scr_maquina_receber (scr_sucata).
//
//  Não é sólida: o jogador passa na frente dela.
//  Posição da instância = canto de cima à esquerda do corpo da máquina.
// ============================================================

largura = 170;
altura  = 200;

// Boca: a peça que chega pela esteira entra aqui. Começa um pouco antes
// do corpo, pra pegar a peça ainda em cima da ponta da esteira.
boca_x1 = x - 18;
boca_y1 = y + altura - 96;
boca_x2 = x + 64;
boca_y2 = y + altura;

// ---- sorteia a ordem ----
// randomise(): sem isto o GameMaker sorteia sempre a mesma coisa ao
// rodar a sala direto pela IDE (o menu chama, mas a IDE pula o menu).
randomise();
ordem = [SUCATA_ENGRENAGEM, SUCATA_CANO, SUCATA_PLACA, SUCATA_MOLA];
for (var _i = SUCATA_TIPOS - 1; _i > 0; _i--) {     // embaralha (Fisher-Yates)
    var _j = irandom(_i);
    var _tmp = ordem[_i];
    ordem[_i] = ordem[_j];
    ordem[_j] = _tmp;
}

proxima  = 0;        // índice, em "ordem", da próxima peça esperada
completo = false;

global.fase2_sucata_entregue = 0;

// ---- efeitos ----
luz_certa_timer  = 0;
luz_errada_timer = 0;
tremor           = 0;
mensagem         = "";
mensagem_cor     = c_white;
mensagem_timer   = 0;
fumaca_timer     = 0;

depth = 5;           // atrás do jogador e das peças
