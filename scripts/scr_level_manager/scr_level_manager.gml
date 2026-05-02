/// @function load_level(level_index)
/// Destrói todos os hex atuais e carrega um novo nível
function load_level(level_index) {
    // Destruir hexágonos existentes
    with (obj_hex) {
        instance_destroy();
    }

    // Destruir botões e msg_area existentes
    with (obj_btn_color1)  instance_destroy();
    with (obj_btn_color2)  instance_destroy();
    with (obj_btn_verify)  instance_destroy();
    with (obj_msg_area)    instance_destroy();

    // Limpar owner_map anterior
    with (obj_controller) {
        ds_map_destroy(owner_map);

        // Atualizar índice
        current_level_index = level_index;

        // ── Carregar JSON ──────────────────────────────────────
        var _map_data   = load_map_json(json_filename);
        var _total      = array_length(_map_data.levels);
        var _level_data = get_level_data(_map_data, current_level_index mod _total);

        owner_map   = build_cell_owner_map(_level_data);
        n_countries = array_length(_level_data.countries);

        var _countries = _level_data.countries;

        // ── Recalcular hex_size e offset ───────────────────────
        var _sq3 = sqrt(3);
        var _min_q =  999999, _max_q = -999999;
        var _min_r =  999999, _max_r = -999999;

        for (var c = 0; c < array_length(_countries); c++) {
            var _cells = _countries[c].cells;
            for (var k = 0; k < array_length(_cells); k++) {
                var _q = _cells[k].q;
                var _r = _cells[k].r;
                if (_q < _min_q) _min_q = _q;
                if (_q > _max_q) _max_q = _q;
                if (_r < _min_r) _min_r = _r;
                if (_r > _max_r) _max_r = _r;
            }
        }

        var _span_q = _max_q - _min_q;
        var _span_r = _max_r - _min_r;

        var _world_w = 1.5  * _span_q + 1.0;
        var _world_h = _sq3 * (_span_r + 0.5 * _span_q) + _sq3;

        var _available_w = W_VPORT - margin * 2;
        var _available_h = H_VPORT - margin * 2;

        hex_size = min(_available_w / _world_w, _available_h / _world_h);

        var _center_q  = (_min_q + _max_q) / 2;
        var _center_r  = (_min_r + _max_r) / 2;
        var _center_px = hex_size * 1.5  * _center_q;
        var _center_py = hex_size * (_sq3 * 0.5 * _center_q + _sq3 * _center_r);

        offset_x = W_VPORT / 2 - _center_px;
        offset_y = H_VPORT / 2 - _center_py;

        // ── Recriar hexágonos ──────────────────────────────────
        for (var c = 0; c < array_length(_countries); c++) {
            var _cells = _countries[c].cells;
            for (var k = 0; k < array_length(_cells); k++) {
                var _q   = _cells[k].q;
                var _r   = _cells[k].r;
                var _pos = hex_to_pixel(_q, _r, hex_size, offset_x, offset_y);

                var _inst = instance_create_layer(_pos.x, _pos.y, "Instances", obj_hex);
                _inst.hex_q      = _q;
                _inst.hex_r      = _r;
                _inst.country_id = c;
                _inst.hex_size   = hex_size;
            }
        }

        // ── Recriar botões e área de mensagem ──────────────────
        instance_create_layer(W_VPORT * 0.04, H_VPORT - (H_VPORT * 0.09), "UI", obj_btn_color1);
        instance_create_layer(W_VPORT * 0.09, H_VPORT - (H_VPORT * 0.09), "UI", obj_btn_color2);
        instance_create_layer(W_VPORT * 0.94, H_VPORT - (H_VPORT * 0.09), "UI", obj_btn_verify);
        instance_create_layer(W_VPORT * 0.50, H_VPORT - (H_VPORT * 0.09), "UI", obj_msg_area);

        // Resetar estado
        game_state = "playing";
        selected_color = 0;
    }
}

/// @function get_total_levels()
/// Retorna o total de níveis disponíveis no JSON
function get_total_levels() {
    var _map_data = load_map_json(obj_controller.json_filename);
    return array_length(_map_data.levels);
}