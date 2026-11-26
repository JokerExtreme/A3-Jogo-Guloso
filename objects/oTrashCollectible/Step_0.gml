if (place_meeting(x, y, oPlayer)) {
    // Guarda separadamente quais fases tiveram todos os coletáveis pegos.
    // Esses bônus persistem durante a execução do jogo e são usados no boss 2.
    if (!variable_global_exists("fase1_collectibles_complete")) {
        global.fase1_collectibles_complete = false;
    }
    if (!variable_global_exists("fase2_collectibles_complete")) {
        global.fase2_collectibles_complete = false;
    }

    // Cura 1 de vida (sem passar do máximo)
    if (oPlayer.hp < oPlayer.max_hp) {
        oPlayer.hp += 1;
    }

    // Feedback visual de coleta
    repeat (6) {
        var _p = instance_create_depth(x, y, depth, oHitParticle);
        var _ang = random(360);
        _p.dir_x = lengthdir_x(1, _ang);
        _p.dir_y = lengthdir_y(1, _ang);
        _p.color = c_lime;
        _p.radius = random_range(4, 8);
    }

    instance_destroy();

    // Se esse era o último da fase, ganha coração permanente
    if (instance_number(oTrashCollectible) == 0) {
        scr_grant_permanent_heart();

        // ---------------------------------------------------------
        //  MARCA A FASE COMO "LIXO TODO COLETADO".
        //
        //  Este flag é o que libera os bônus contra o Cagliostro, lá
        //  no oPlayerWeaponProjectile/Step_0:
        //    - fase1 completa -> o arpão quebra a fumaça dele
        //    - fase2 completa -> a tesoura corta o chapéu dele
        //
        //  Sem esta marcação os dois bônus nunca ligam, porque em
        //  nenhum outro lugar o flag virava true.
        //
        //  O scr_reiniciar_fase() desmarca de novo se o jogador
        //  morrer e refizer a fase — é de propósito: o prêmio é de
        //  quem terminou a fase, não de quem só passou por ela.
        // ---------------------------------------------------------
        if (room == Room1) {
            global.fase1_collectibles_complete = true;
        } else if (room == Fase2) {
            global.fase2_collectibles_complete = true;
        }

        // Efeito mais chamativo pra reforçar a conquista
        repeat (20) {
            var _p2 = instance_create_depth(oPlayer.x, oPlayer.y - 20, oPlayer.depth, oHitParticle);
            var _ang2 = random(360);
            _p2.dir_x = lengthdir_x(1, _ang2) * random_range(1, 2.5);
            _p2.dir_y = lengthdir_y(1, _ang2) * random_range(1, 2.5);
            _p2.color = c_yellow;
            _p2.radius = random_range(8, 16);
            _p2.fade_speed = 0.03;
        }

        if (instance_exists(oCameraController_boss)) {
            oCameraController_boss.shake_amount = 3;
        }
    }
}
