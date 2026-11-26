// ============================================================
//  oEscudoVento — o prêmio do puzzle das sucatas (Fase 2).
//
//  Um redemoinho de vento em volta do jogador que BLOQUEIA OS 3
//  PRIMEIROS ATAQUES na luta contra o Cagliostro.
//
//  Quem cria: o oGameController, ao entrar na Fase2Boss, se
//  global.escudo_vento_conquistado for true. Como é criado de novo a
//  cada entrada na sala, ele RECARREGA a cada nova tentativa no boss.
//
//  Quem consome as cargas: o scr_damage_player. Todo ataque do jogo
//  passa por ele, então este escudo cobre tudo (fumaça, chapéu,
//  projéteis...). Veja scr_escudo_vento.
// ============================================================

cargas      = 3;
cargas_max  = 3;

giro        = 0;        // ângulo das faixas de vento
flash       = 0;        // brilho do bloqueio (conta pra baixo)
alpha_atual = 0;        // aparece suavemente
dissipando  = false;    // acabou a última carga: some aos poucos

raio = 46;
