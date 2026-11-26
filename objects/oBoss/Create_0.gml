// --- ESTADO ---
state = "idle";       // idle, attack_windup, transforming, idle2
phase = 1;
material = "plastico";

// --- VIDA / HITS ---
hp = 30;
invuln_timer = 0;
invuln_time = 20;      // frames de invencibilidade após cada hit (evita 1 golpe contar 2x)

// --- VELOCIDADE X POLUIÇÃO ---
// O Step_0 usa boss_speed_multiplier em 8 lugares (cooldown dos ataques,
// image_speed das animações, velocidade dos projéteis), mas ninguém
// criava a variável — o boss caía no primeiro frame.
//
// Mesmo padrão do oCagliostro, que já fazia isto com a fase 2. Aqui é o
// global.fase1_pollution_pct, que o oPollutionManager da Room1 escreve
// conforme você recolhe o lixo e que até agora ninguém lia.
//
// O efeito é esse: limpar a Fase 1 deixa este boss mais lento.
// 100% poluído = 2x de velocidade; 0% = velocidade normal.
if (!variable_global_exists("fase1_pollution_pct")) global.fase1_pollution_pct = 100;
boss_speed_multiplier = scr_get_pollution_speed_bonus(global.fase1_pollution_pct);

// --- ATAQUE ---
attack_cooldown = 0;
attack_cooldown_max = 40;   // ~0.8s entre ataques (60fps)
attack_windup = 0;
attack_windup_time = 10;    // tempo de "preparação" antes de soltar o projétil
hittable = true;
<<<<<<< Updated upstream

boss_speed_mult = 1;
absorb_duration = 90;
absorb_timer = absorb_duration;
pollution_absorbed_pct = 0; // captura de verdade no 1º Step (ver abaixo)
state = "absorbing_pollution"; // <<< TROCA o state inicial de "idle" pra esse
=======
>>>>>>> Stashed changes

// O Step pergunta se o som do ataque anterior ainda está tocando ANTES de
// tocar o próximo (pra não empilhar som). No primeiro ataque não existia
// "anterior", a variável não existia, e o jogo caía. O CleanUp faz a mesma
// pergunta ao sair da sala — por isso nem matar o boss deixava passar.
boss_attack_sound_handle = noone;
transform_timer = 0;
transform_duration = 40;
hit_flash_timer = 0;

sprite_index = boss1_idle_spr;
image_speed = 1;

// --- ATAQUES FASE 2 ---
phase2_attack_cooldown = 90;
phase2_attack_cooldown_max = 150;
water_projectile = noone;

// O idle2 alterna os ataques com "last_phase2_attack = 1 - last_phase2_attack"
// — uma conta que lê a variável pra calcular ela mesma. Sem valor inicial,
// o jogo caía no primeiro ataque da fase 2.
// Começando em 1, a primeira conta dá 0 = jato d'água primeiro, depois o olho.
last_phase2_attack = 1;

// Ponto de onde o jato d'água nasce (ajusta até bater com a boca)
water_spawn_offset_x = 50;
water_spawn_offset_y = 190;
water_spawned = false;

// Ataque de olho caindo
warning_started = false;
eyedrop_warning_time = 60;
eyedrop_warning_timer = 0;

// --- MORTE ---
phase2_max_hp = 60;
death_duration = 90;
<<<<<<< Updated upstream
death_timer = 0;
=======
death_timer = 0;
// Estas tres o Draw_64 ja lia no primeiro frame, mas ninguem criava.
// phase1_max_hp e a vida cheia da fase 1 (o hp = 30 la em cima).
// As outras duas sao a explosao final: o estado "dying" do Step liga
// final_explosion_started quando o death_timer zera, conta o timer ate 0
// e entao vai pra PhaseTransition. Comecam desligadas.
phase1_max_hp           = 30;
final_explosion_started = false;
final_explosion_timer   = 0;
>>>>>>> Stashed changes
