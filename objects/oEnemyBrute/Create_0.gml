event_inherited();   // pega todas as variáveis do oEnemyParent

// ===== INIMIGO PESADO =====
// Lento e duro. Telegrafa o golpe por mais tempo (dá pra desviar),
// mas tem espinhos: pular na cabeça dele machuca VOCÊ.
hp_max         = 8;
hp             = hp_max;

walk_speed     = 0.7;
chase_speed    = 1.5;

touch_damage   = 2;
attack_damage  = 2;

attack_range   = 60;
attack_reach   = 72;
attack_h       = 56;
attack_windup  = 24;   // preparação longa = dá tempo de fugir
attack_recover = 30;   // e fica bastante vulnerável depois

sight_range    = 320;
lose_range     = 460;

knock_h        = 7;
knock_v        = -5;

stompable      = false;  // <- troque pra true se quiser poder pisar nele
