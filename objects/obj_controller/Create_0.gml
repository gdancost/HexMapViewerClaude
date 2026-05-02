W_VPORT = 1920;
H_VPORT = 1080;

// ── Configurações ──────────────────────────────────────────────
level_index   = 0;
json_filename = "levels_gm.json";
margin        = 120;

country_colors = [
    #E74C3C, #3498DB
];

/*
country_colors = [
    #E74C3C, #3498DB, #2ECC71, #F39C12,
    #9B59B6, #1ABC9C, #E67E22, #34495E
];
*/

border_color     = #111111;
border_thickness = 3;

// ── Carregar JSON ──────────────────────────────────────────────
var _map_data   = load_map_json(json_filename);
var _level_data = get_level_data(_map_data, level_index);

owner_map  = build_cell_owner_map(_level_data);
var _countries = _level_data.countries;

// ── Calcular bounds em coordenadas axiais ──────────────────────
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

// ── Calcular hex_size ideal para caber em 1920x1080 ───────────
// Com size=1, o span do mapa em pixels é:
//   largura:  1.5 * (max_q - min_q) + 1      (+ 1 hex de folga)
//   altura:   sq3 * (max_r - min_r + 0.5 * (max_q - min_q)) + sq3
var _span_q = _max_q - _min_q;
var _span_r = _max_r - _min_r;

var _world_w = 1.5  * _span_q + 1.0;
var _world_h = _sq3 * (_span_r + 0.5 * _span_q) + _sq3;

var _available_w = W_VPORT - margin * 2;
var _available_h = H_VPORT - margin * 2;

var _size_by_w = _available_w / _world_w;
var _size_by_h = _available_h / _world_h;

hex_size = min(_size_by_w, _size_by_h);

// ── Calcular centro do mapa em pixels ─────────────────────────
var _center_q = (_min_q + _max_q) / 2;
var _center_r = (_min_r + _max_r) / 2;

var _center_px = hex_size * 1.5  * _center_q;
var _center_py = hex_size * (_sq3 * 0.5 * _center_q + _sq3 * _center_r);

// ── offset para centralizar o mapa na room ────────────────────
// A câmera será sempre 1920x1080 centrada em (960, 540)
// então o offset move o mapa para esse centro
offset_x = W_VPORT/2  - _center_px;
offset_y = H_VPORT/2 - _center_py;

// ── Câmera fixa cobrindo a room inteira ───────────────────────
var _cam = camera_get_active();
camera_set_view_pos(_cam,  0, 0);
camera_set_view_size(_cam, W_VPORT, H_VPORT);

view_set_visible(0, true);
view_set_wport(0, W_VPORT);
view_set_hport(0, H_VPORT);
view_camera[0] = _cam;

// ── Instanciar obj_hex ────────────────────────────────────────
for (var c = 0; c < array_length(_countries); c++) {
    var _cells  = _countries[c].cells;
    var _color  = country_colors[c mod array_length(country_colors)];

    for (var k = 0; k < array_length(_cells); k++) {
        var _q   = _cells[k].q;
        var _r   = _cells[k].r;
        var _pos = hex_to_pixel(_q, _r, hex_size, offset_x, offset_y);

        var _inst = instance_create_layer(_pos.x, _pos.y, "Instances", obj_hex);
        _inst.hex_q         = _q;
        _inst.hex_r         = _r;
        _inst.country_id    = c;
        _inst.country_color = _color;
        _inst.hex_size      = hex_size;
    }
}