// ── Resolução de referência ────────────────────────────────────
globalvar W_VPORT, H_VPORT;
W_VPORT = 1920;
H_VPORT = 1080;


// ── Controle de fases ──────────────────────────────────────────
current_level_index = 0;
game_state = "playing"; // "playing" | "success_wait"

// ── Configurações ──────────────────────────────────────────────
level_index   = current_level_index;
json_filename = "levels_gm.json";
margin        = 120;

// Cores disponíveis para o player (apenas 2)
palette = [
     #3498DB,
	 #E74C3C
	 ];   // azul, vermelho
	 
selected_color = 0;             // índice da cor atualmente selecionada (0 ou 1)

border_color      = #111111;
border_thickness  = 3;
fill_color_unpainted = #CCCCCC; // cor neutra para países não pintados

selected_country = 0;        // índice do país atualmente focado
keyboard_mode    = false;    // true quando o player usou as setas pela última vez


// ── Carregar JSON ──────────────────────────────────────────────
var _map_data   = load_map_json(json_filename);
var _level_data = get_level_data(_map_data, level_index);

owner_map   = build_cell_owner_map(_level_data);
n_countries = array_length(_level_data.countries);

var _countries = _level_data.countries;

// ── Calcular hex_size e centralização ─────────────────────────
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

// ── Câmera fixa ────────────────────────────────────────────────
var _cam = camera_get_active();
camera_set_view_pos(_cam,  0, 0);
camera_set_view_size(_cam, W_VPORT, H_VPORT);
view_set_visible(0, true);
view_set_wport(0, W_VPORT);
view_set_hport(0, H_VPORT);
view_camera[0] = _cam;

// ── Instanciar obj_hex ─────────────────────────────────────────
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

// ── Tela de introdução ─────────────────────────────────────────
instance_create_layer(0, 0, "UI", obj_intro);

// ── Instanciar botões de cor ───────────────────────────────────
// Posicionados no canto inferior esquerdo
//var _b1 = instance_create_layer(80,  980, "UI", obj_btn_color1);
//var _b2 = instance_create_layer(180, 980, "UI", obj_btn_color2);

var _b1 = instance_create_layer(W_VPORT * 0.04, H_VPORT - (H_VPORT * 0.09), "UI", obj_btn_color1);
var _b2 = instance_create_layer(W_VPORT * 0.09, H_VPORT - (H_VPORT * 0.09), "UI", obj_btn_color2);

// Botão Terminar no canto inferior direito
instance_create_layer(W_VPORT * 0.94, H_VPORT - (H_VPORT * 0.09), "UI", obj_btn_quit);
// Área de mensagem — centralizada horizontalmente, mesma altura dos botões
var _message = instance_create_layer(W_VPORT * 0.50, H_VPORT - (H_VPORT * 0.09), "UI", obj_msg_area);
// Label da fase atual
instance_create_layer(0, 0, "UI", obj_label_phase);