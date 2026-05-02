/// @function validate_player_coloring()
/// Verifica se nenhum par de países adjacentes tem a mesma cor.
/// Retorna true se a coloração for válida.
function validate_player_coloring() {
    var _owner_map  = obj_controller.owner_map;
    var _n          = obj_controller.n_countries;
    var _dirs = [[1,0],[1,-1],[0,-1],[-1,0],[-1,1],[0,1]];

    // Coletar cor atribuída a cada país
    var _country_color_id = array_create(_n, -1);
    with (obj_hex) {
        _country_color_id[country_id] = painted_color; // -1 = não pintado
    }

    // Verificar se todos foram pintados
    for (var i = 0; i < _n; i++) {
        if (_country_color_id[i] == -1) return "incomplete";
    }

    // Verificar adjacências
    with (obj_hex) {
        var _my_color = painted_color;
        var _dirs2 = [[1,0],[1,-1],[0,-1],[-1,0],[-1,1],[0,1]];
        for (var d = 0; d < 6; d++) {
            var _nq  = hex_q + _dirs2[d][0];
            var _nr  = hex_r + _dirs2[d][1];
            var _key = string(_nq) + "," + string(_nr);
            var _nid = ds_map_find_value(obj_controller.owner_map, _key);
            if (!is_undefined(_nid) && _nid != country_id) {
                if (_country_color_id[_nid] == _my_color) {
                    return "fail";
                }
            }
        }
    }

    return "success";
}

/// @function show_game_message(text)
/// Envia uma mensagem para obj_msg_area exibir por 2 segundos
/// @function show_game_message(text)
function show_game_message(text) {
    with (obj_msg_area) {
        msg_text      = text;
        msg_secondary = "";
        msg_timer     = msg_duration;
    }
}

/// @function show_game_message_chained(text, secondary_text)
/// Exibe text por 2s e depois exibe secondary_text indefinidamente
function show_game_message_chained(text, secondary_text) {
    with (obj_msg_area) {
        msg_text      = text;
        msg_secondary = secondary_text;
        msg_timer     = msg_duration;
    }
}