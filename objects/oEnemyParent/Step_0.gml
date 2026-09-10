// ============================================================
//  INIMIGO — comportamento base (herdado por oEnemyWalker/oEnemyBrute)
//  Fluxo dos estados:
//      patrol  -> anda de um lado pro outro sem cair da plataforma
//      chase   -> viu o player, vai atrás dele
//      attack  -> preparação -> golpe -> recuperação
//      hurt    -> levou dano, fica atordoado
//      dead    -> some com fade e se destrói
// ============================================================

// ---------- 1. TIMERS ----------
if (iframes > 0)         iframes--;
if (flash_timer > 0)     flash_timer--;
if (attack_cooldown > 0) attack_cooldown--;
if (hitstun > 0)         hitstun--;

// ---------- 2. MORREU? ----------
if (hp <= 0 && state != "dead") {
    state       = "dead";
    death_timer = death_time;
    hsp         = 0;
    vsp         = -3;   // pulinho ao morrer
}

// ---------- 3. LEVOU DANO? ----------
if (hitstun > 0 && state != "dead" && state != "hurt") {
    state = "hurt";
}

// ---------- 4. ONDE ESTÁ O PLAYER ----------
var _on_ground = place_meeting(x, y + 1, oGround);
var _player    = instance_nearest(x, y, oPlayer);
var _has       = instance_exists(_player);
var _dist_x    = 999999;
var _dist_y    = 999999;
var _to_player = facing;

if (_has) {
    // uso o centro das bounding boxes: funciona com qualquer origem de sprite
    var _mcx = (bbox_left + bbox_right) * 0.5;
    var _mcy = (bbox_top  + bbox_bottom) * 0.5;
    var _pcx = (_player.bbox_left + _player.bbox_right) * 0.5;
    var _pcy = (_player.bbox_top  + _player.bbox_bottom) * 0.5;

    _dist_x    = abs(_pcx - _mcx);
    _dist_y    = abs(_pcy - _mcy);
    _to_player = (_pcx < _mcx) ? -1 : 1;
}

// variáveis usadas dentro do switch (declaradas fora pra evitar dor de cabeça)
var _active_start = attack_windup;
var _active_end   = attack_windup + attack_active;
var _victim       = noone;
var _stomping     = false;

// ---------- 5. MÁQUINA DE ESTADOS ----------
switch (state) {

    case "patrol":
        if (patrol_wait > 0) {
            patrol_wait--;
            hsp = approach(hsp, 0, dec);
        }
        else if (_on_ground && (!enemy_floor_ahead(facing) || enemy_wall_ahead(facing))) {
            // chegou na beirada ou bateu na parede: vira e espera um pouco
            facing      = -facing;
            patrol_wait = patrol_wait_max;
            hsp         = 0;
        }
        else {
            hsp = approach(hsp, facing * walk_speed, acc);
        }

        if (_has && _dist_x < sight_range && _dist_y < sight_height) {
            state = "chase";
        }
        break;

    case "chase":
        if (!_has || _dist_x > lose_range || _dist_y > sight_height * 2) {
            state       = "patrol";
            patrol_wait = patrol_wait_max;
            break;
        }

        facing = _to_player;

        // persegue, mas não se joga da plataforma atrás do player
        if (!_on_ground || (enemy_floor_ahead(facing) && !enemy_wall_ahead(facing))) {
            hsp = approach(hsp, facing * chase_speed, acc);
        } else {
            hsp = approach(hsp, 0, dec);
        }

        if (_dist_x <= attack_range && _dist_y < sight_height && attack_cooldown <= 0) {
            state        = "attack";
            attack_timer = 0;
            attack_hit   = false;
        }
        break;

    case "attack":
        hsp = approach(hsp, 0, dec * 2);
        attack_timer++;

        // janela em que o golpe realmente machuca
        if (attack_timer > _active_start && attack_timer <= _active_end && !attack_hit) {
            _victim = enemy_attack_box(facing);
            if (_victim != noone) {
                if (damage_deal(_victim, attack_damage, x, knock_h, knock_v)) {
                    attack_hit = true;
                }
            }
        }

        if (attack_timer >= _active_end + attack_recover) {
            attack_cooldown = attack_cooldown_max;
            state           = "chase";
        }
        break;

    case "hurt":
        hsp = approach(hsp, 0, dec * 0.5);
        if (hitstun <= 0) {
            state = _has ? "chase" : "patrol";
        }
        break;

    case "dead":
        death_timer--;
        hsp         = approach(hsp, 0, 0.4);
        image_alpha = death_timer / death_time;
        if (death_timer <= 0) {
            instance_destroy();
            exit;
        }
        break;
}

// ---------- 6. ENCOSTOU NO PLAYER: pisão ou dano por contato ----------
if (state != "dead" && _has && place_meeting(x, y, _player)) {

    // o player estava caindo e o pé dele estava acima da minha cabeça no frame anterior?
    _stomping = stompable
             && _player.vsp > 0
             && (_player.bbox_bottom - _player.vsp) <= bbox_top + 10;

    if (_stomping) {
        damage_deal(id, stomp_damage, x, 0, 0);
        _player.vsp        = _player.jump_force * 0.8;  // quica na cabeça
        _player.jump_count = 0;                         // devolve o pulo duplo
        _player.can_dash   = true;
    } else {
        damage_deal(_player, touch_damage, x, knock_h, knock_v);
    }
}

// ---------- 7. GRAVIDADE + COLISÃO ----------
vsp = min(vsp + grav, max_fall);
enemy_move_and_collide();

// ---------- 8. VIRAR O SPRITE ----------
// o sprite tem origem no centro-baixo, então virar não desloca a hitbox
if (state != "dead") image_xscale = facing;
