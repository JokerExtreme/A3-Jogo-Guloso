// ============================================================
//  INIMIGO — variáveis base. oEnemyWalker e oEnemyBrute herdam
//  tudo isto com event_inherited() e só mudam o que interessa.
// ============================================================

// ===== VIDA / DANO =====
hp_max       = 3;
hp           = hp_max;
iframes_max  = 20;   // frames invencível depois de levar dano
iframes      = 0;
flash_time   = 8;    // frames piscando de branco
flash_timer  = 0;
hitstun_max  = 12;   // frames parado depois de levar dano
hitstun      = 0;

touch_damage = 1;    // dano ao encostar no player
stompable    = true; // pode morrer se o player pular na cabeça
stomp_damage = 1;    // dano que o pisão causa

// ===== MOVIMENTO =====
hsp         = 0;
vsp         = 0;
grav        = 0.35;  // mesma gravidade do oPlayer
max_fall    = 10;
acc         = 0.3;
dec         = 0.4;
walk_speed  = 1.2;   // velocidade patrulhando
chase_speed = 2.6;   // velocidade perseguindo
facing      = choose(-1, 1);

// ===== PERCEPÇÃO =====
sight_range  = 260;  // distância horizontal pra começar a perseguir
sight_height = 90;   // diferença vertical máxima pra "enxergar" o player
lose_range   = 400;  // distância pra desistir e voltar a patrulhar

// ===== ATAQUE CORPO A CORPO =====
attack_range        = 46;  // distância pra iniciar o golpe
attack_damage       = 1;
attack_reach        = 54;  // comprimento da hitbox do golpe
attack_h            = 44;  // altura da hitbox do golpe
attack_windup       = 14;  // frames de preparação (dá pra desviar)
attack_active       = 8;   // frames em que o golpe machuca
attack_recover      = 22;  // frames parado depois do golpe
attack_cooldown_max = 45;  // espera até poder atacar de novo
attack_cooldown     = 0;
attack_timer        = 0;
attack_hit          = false;

// ===== KNOCKBACK QUE ESTE INIMIGO APLICA =====
knock_h = 5;
knock_v = -5;

// ===== PATRULHA =====
patrol_wait_max = 40;  // pausa ao virar na beirada
patrol_wait     = 0;

// ===== ESTADO =====
// "patrol" | "chase" | "attack" | "hurt" | "dead"
state       = "patrol";
death_time  = 24;      // frames da animação de morte
death_timer = 0;
