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


/// @function check_map_completion()
/// Chamada após cada pintura — só age quando o mapa estiver todo pintado
function check_map_completion() {
    if (obj_controller.game_state != "playing") exit;

    var _result = validate_player_coloring();

    // Mapa ainda incompleto — aguardar
    if (_result == "incomplete") exit;

    var _total   = get_total_levels();
    var _is_last = (obj_controller.current_level_index == _total - 1);

    if (_result == "success") {
        obj_controller.game_state = "success_wait";

        if (_is_last) {
            show_game_message_chained(
                "Perfeito!",
                "Meus parabéns, você venceu o jogo!!! R = Jogar novamente   ESC = Encerrar"
            );
        } else {
            show_game_message_chained(
                "Perfeito!",
                "R = Jogar novamente   N = Próxima fase   ESC = Encerrar"
            );
        }
    } else if (_result == "fail") {
        show_game_message("Falhou! Continue tentando.");
    }
}

/// @function paint_country(country_id)
/// Pinta todos os hexágonos do país informado com a cor selecionada
/// @function paint_country(country_id)
function paint_country(cid) {  // ← parâmetro renomeado para evitar conflito
    if (obj_controller.game_state != "playing") exit;

    var _sel = obj_controller.selected_color;
    var _cid = cid;  // ← capturar em variável local antes do with

    with (obj_hex) {
        if (country_id == _cid) {  // ← usar _cid ao invés de other.country_id
            painted_color = _sel;
        }
    }

    check_map_completion();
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