// ── Configurações ──────────────────────────────────────────────
level_index   = 0;          // qual level do JSON carregar
json_filename = "levels_gm.json";
margin        = 80;         // margem mínima em pixels nas bordas da room

// ── Paleta de cores para os países (até 8 países) ──────────────
country_colors = [
    #E74C3C,   // vermelho
    #3498DB,   // azul
    #2ECC71,   // verde
    #F39C12,   // laranja
    #9B59B6,   // roxo
    #1ABC9C,   // turquesa
    #E67E22,   // laranja escuro
    #34495E    // cinza azulado
];

border_color    = #111111;  // cor da borda entre países
border_thickness = 3;       // espessura da borda interna (em pixels)
outer_border_color = #000000;

// ── Carregar e processar JSON ───────────────────────────────────
var _map_data   = load_map_json(json_filename);
var _level_data = get_level_data(_map_data, level_index);

// construir lookup q,r -> country_id
owner_map = build_cell_owner_map(_level_data);

// calcular bounds do mapa
var _bounds = compute_map_bounds(_level_data);

// calcular tamanho ótimo do hex
hex_size = compute_hex_size(_bounds, room_width, room_height, margin);

// calcular offset para centralizar o mapa
// pixel do hex de referência (min_q, min_r) sem offset
var _ref = hex_to_pixel(_bounds.min_q, _bounds.min_r, hex_size, 0, 0);
var _ref_max = hex_to_pixel(_bounds.max_q, _bounds.max_r, hex_size, 0, 0);

var _map_pixel_w = _ref_max.x - _ref.x;
var _map_pixel_h = _ref_max.y - _ref.y;

offset_x = (room_width  / 2) - (_map_pixel_w / 2) - _ref.x;
offset_y = (room_height / 2) - (_map_pixel_h / 2) - _ref.y;

// ── Instanciar obj_hex para cada célula ─────────────────────────
var _countries = _level_data.countries;

for (var c = 0; c < array_length(_countries); c++) {
    var _cells    = _countries[c].cells;
    var _color    = country_colors[c mod array_length(country_colors)];

    for (var k = 0; k < array_length(_cells); k++) {
        var _q   = _cells[k].q;
        var _r   = _cells[k].r;
        var _pos = hex_to_pixel(_q, _r, hex_size, offset_x, offset_y);

        var _inst = instance_create_layer(_pos.x, _pos.y, "Instances", obj_hex);
        _inst.hex_q          = _q;
        _inst.hex_r          = _r;
        _inst.country_id     = c;
        _inst.country_color  = _color;
        _inst.hex_size       = hex_size;
    }
}





