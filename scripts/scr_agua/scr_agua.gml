// ============================================================
//  scr_agua — saber onde está a água.
//
//  POR QUE ISTO EXISTE
//  O oLakeEffect não tem sprite nem máscara de colisão: ele é um
//  objeto que só DESENHA o lago, usando as próprias variáveis
//  lake_width e lake_height. Então não dá pra usar
//  place_meeting(x, y, oLakeEffect) — não há nada pra colidir.
//
//  Estas funções leem aquele retângulo na mão. Vantagem: o lago
//  continua sem colisão (o player não bate nele, ele NADA dentro),
//  e quem quiser outro lago só precisa colocar outro oLakeEffect na
//  sala — isto aqui acha todos.
//
//  A superfície fica em y + 12 porque é ali que o Draw_0 do
//  oLakeEffect começa a desenhar o corpo da água; os 12 pixels de
//  cima são a onda.
// ============================================================

#macro AGUA_BORDA_SUPERFICIE 12


/// @desc Esse ponto está submerso em algum lago?
/// @param {Real} _x
/// @param {Real} _y
/// @return {Bool}
function scr_ponto_na_agua(_x, _y) {
    var _dentro = false;

    with (oLakeEffect) {
        if (_x >= x && _x <= x + lake_width
        &&  _y >= y + AGUA_BORDA_SUPERFICIE && _y <= y + lake_height) {
            _dentro = true;
        }
    }

    return _dentro;
}


/// @desc A altura da superfície do lago que contém esse ponto.
///       Serve pra saber se o jogador está raso (perto de sair) ou fundo.
/// @param {Real} _x
/// @param {Real} _y
/// @return {Real} o y da superfície, ou noone se não há água ali
function scr_superficie_da_agua(_x, _y) {
    var _superficie = noone;

    with (oLakeEffect) {
        if (_x >= x && _x <= x + lake_width
        &&  _y >= y && _y <= y + lake_height) {
            var _s = y + AGUA_BORDA_SUPERFICIE;
            // Se houver lagos sobrepostos, vale o de superfície mais alta.
            if (_superficie == noone || _s < _superficie) _superficie = _s;
        }
    }

    return _superficie;
}


/// @desc Respingo de entrada/saída da água.
/// @param {Real} _x
/// @param {Real} _y
/// @param {Real} _forca  1 = entrada normal, 2 = salto pra fora
function scr_respingo_agua(_x, _y, _forca) {
    repeat (8 + 4 * _forca) {
        var _p = instance_create_depth(_x, _y, -50, oHitParticle);
        var _ang = random_range(200, 340);   // pra cima, em leque
        var _vel = random_range(1, 2.4) * _forca;
        _p.dir_x = lengthdir_x(_vel, _ang);
        _p.dir_y = lengthdir_y(_vel, _ang);
        _p.color = choose(make_color_rgb(145, 167, 103),
                          make_color_rgb(102, 143, 94),
                          make_color_rgb(190, 205, 170));
        _p.radius = random_range(3, 7);
    }
}
