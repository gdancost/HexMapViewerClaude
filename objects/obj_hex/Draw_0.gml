// ── Cor de preenchimento ───────────────────────────────────────
var _ctrl = obj_controller;
var _fill;

if (painted_color == -1) {
    _fill = _ctrl.fill_color_unpainted;
} else {
    _fill = _ctrl.palette[painted_color];
}

// ── Vértices ───────────────────────────────────────────────────
var _vx = array_create(6);
var _vy = array_create(6);
for (var i = 0; i < 6; i++) {
    var _corner = hex_corner_pixel(x, y, hex_size, i);
    _vx[i] = _corner.x;
    _vy[i] = _corner.y;
}


// ── Preenchimento ──────────────────────────────────────────────
draw_set_color(_fill);
draw_set_alpha(1);
draw_primitive_begin(pr_trianglefan);
draw_vertex(x, y);
for (var i = 0; i < 6; i++) {
    draw_vertex(_vx[i], _vy[i]);
}
draw_vertex(_vx[0], _vy[0]);
draw_primitive_end();

// ── Destaque do país selecionado via teclado ───────────────────
if (obj_controller.keyboard_mode
&&  country_id == obj_controller.selected_country) {

    draw_set_color(#FFFFFF);
    draw_set_alpha(0.35);
    draw_primitive_begin(pr_trianglefan);
    draw_vertex(x, y);
    for (var i = 0; i < 6; i++) {
        draw_vertex(_vx[i], _vy[i]);
    }
    draw_vertex(_vx[0], _vy[0]);
    draw_primitive_end();
    draw_set_alpha(1);
}

// ── Bordas aresta por aresta ───────────────────────────────────
var _dirs = [[1,0],[1,-1],[0,-1],[-1,0],[-1,1],[0,1]];
var _edge_to_neighbor = [0, 5, 4, 3, 2, 1];
var _owner_map = _ctrl.owner_map;

for (var i = 0; i < 6; i++) {
    var _dir_idx = _edge_to_neighbor[i];
    var _nq = hex_q + _dirs[_dir_idx][0];
    var _nr = hex_r + _dirs[_dir_idx][1];

    var _is_border = hex_edge_is_border(hex_q, hex_r, _nq, _nr, _owner_map);

    var _c1 = hex_corner_pixel(x, y, hex_size, i);
    var _c2 = hex_corner_pixel(x, y, hex_size, (i + 1) mod 6);

    if (_is_border) {
        draw_set_color(_ctrl.border_color);
        draw_set_alpha(1);
        draw_line_width(_c1.x, _c1.y, _c2.x, _c2.y, _ctrl.border_thickness);
    } else {
        draw_set_color(#000000);
        draw_set_alpha(0.10);
        draw_line(_c1.x, _c1.y, _c2.x, _c2.y);
        draw_set_alpha(1);
    }
}