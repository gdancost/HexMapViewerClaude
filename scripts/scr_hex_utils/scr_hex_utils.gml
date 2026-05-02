/// @function hex_to_pixel(q, r, size, offset_x, offset_y)
/// @description Converte coordenada axial (flat-top) para pixel
/// @param {real} q       Coordenada q
/// @param {real} r       Coordenada r
/// @param {real} size    Raio do hexágono em pixels
/// @param {real} offset_x  Deslocamento X do mapa no ecrã
/// @param {real} offset_y  Deslocamento Y do mapa no ecrã
function hex_to_pixel(q, r, size, offset_x, offset_y) {
    var _x = size * (3/2 * q);
    var _y = size * (sqrt(3)/2 * q + sqrt(3) * r);
    return { x: _x + offset_x, y: _y + offset_y };
}

/// @function hex_get_neighbors(q, r)
/// @description Retorna array com as 6 coordenadas vizinhas
function hex_get_neighbors(q, r) {
    var _dirs = [
        [1,  0], [1, -1], [0, -1],
        [-1, 0], [-1, 1], [0,  1]
    ];
    var _result = [];
    for (var i = 0; i < 6; i++) {
        array_push(_result, { q: q + _dirs[i][0], r: r + _dirs[i][1] });
    }
    return _result;
}

/// @function hex_corner_pixel(cx, cy, size, i)
/// flat-top: vértices em 0°, 60°, 120°, 180°, 240°, 300°
function hex_corner_pixel(cx, cy, size, i) {
    var _angle_deg = 60 * i;  // flat-top começa em 0°
    var _angle_rad = degtorad(_angle_deg);
    return {
        x: cx + size * cos(_angle_rad),
        y: cy + size * sin(_angle_rad)
    };
}

/// @function build_cell_owner_map(level_data)
/// @description Constrói um DS_Map de "q,r" -> country_id para lookup rápido
function build_cell_owner_map(level_data) {
    var _owner_map = ds_map_create();
    var _countries = level_data.countries;

    for (var c = 0; c < array_length(_countries); c++) {
        var _cells = _countries[c].cells;
        for (var k = 0; k < array_length(_cells); k++) {
            var _q = _cells[k].q;
            var _r = _cells[k].r;
            var _key = string(_q) + "," + string(_r);
            ds_map_add(_owner_map, _key, c);
        }
    }

    return _owner_map;
}

/// @function hex_edge_is_border(q, r, neighbor_q, neighbor_r, owner_map)
/// @description Retorna true se a aresta entre (q,r) e seu vizinho é fronteira
function hex_edge_is_border(q, r, nq, nr, owner_map) {
    var _key_a = string(q)  + "," + string(r);
    var _key_b = string(nq) + "," + string(nr);

    var _owner_a = ds_map_find_value(owner_map, _key_a);
    var _owner_b = ds_map_find_value(owner_map, _key_b);

    // Se o vizinho não existe no mapa (fora do shape), também é borda externa
    if (is_undefined(_owner_b)) return true;

    return (_owner_a != _owner_b);
}

/// @function compute_map_bounds(level_data)
/// Calcula bounds reais em pixels, iterando todos os vértices de todas as células
function compute_map_bounds(level_data) {
    var _min_q =  999999, _max_q = -999999;
    var _min_r =  999999, _max_r = -999999;
    var _countries = level_data.countries;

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

    return { min_q: _min_q, max_q: _max_q, min_r: _min_r, max_r: _max_r };
}


/// @function compute_hex_size(bounds, room_w, room_h, margin)
/// Calcula o tamanho do hex usando as fórmulas exatas do flat-top
function compute_hex_size(bounds, room_w, room_h, margin) {
    // Para flat-top axial, a conversão pixel exata é:
    //   px = size * (3/2 * q)
    //   py = size * (sqrt(3)/2 * q  +  sqrt(3) * r)
    //
    // O span em pixels é proporcional a size=1, então:
    var _sq3 = sqrt(3);

    // Calcular px e py para os 4 cantos do bounding box com size=1
    var _corners_q = [bounds.min_q, bounds.min_q, bounds.max_q, bounds.max_q];
    var _corners_r = [bounds.min_r, bounds.max_r, bounds.min_r, bounds.max_r];

    var _min_px =  999999, _max_px = -999999;
    var _min_py =  999999, _max_py = -999999;

    for (var i = 0; i < 4; i++) {
        var _px = 1.5  * _corners_q[i];
        var _py = _sq3 * 0.5 * _corners_q[i] + _sq3 * _corners_r[i];
        if (_px < _min_px) _min_px = _px;
        if (_px > _max_px) _max_px = _px;
        if (_py < _min_py) _min_py = _py;
        if (_py > _max_py) _max_py = _py;
    }

    // Adiciona 2 raios de folga (1 hex de margem em cada lado)
    var _span_px = (_max_px - _min_px) + 2.0;
    var _span_py = (_max_py - _min_py) + 2.0 * _sq3;

    var _available_w = room_w  - margin * 2;
    var _available_h = room_h - margin * 2;

    var _size_by_w = _available_w  / _span_px;
    var _size_by_h = _available_h / _span_py;

    return min(_size_by_w, _size_by_h);
}