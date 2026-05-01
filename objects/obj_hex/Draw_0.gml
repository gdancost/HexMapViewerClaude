// ── 1. Desenhar o preenchimento do hexágono ─────────────────────
draw_set_color(country_color);
draw_set_alpha(1);

// Montar array de vértices do polígono
var _verts_x = array_create(6);
var _verts_y = array_create(6);

for (var i = 0; i < 6; i++) {
    var _corner = hex_corner_pixel(x, y, hex_size, i);
    _verts_x[i] = _corner.x;
    _verts_y[i] = _corner.y;
}

// Desenhar hexágono preenchido com draw_primitive
draw_primitive_begin(pr_trianglefan);
for (var i = 0; i < 6; i++) {
    draw_vertex(_verts_x[i], _verts_y[i]);
}
draw_primitive_end();

// ── 2. Desenhar bordas (aresta por aresta) ──────────────────────
// Direções das 6 arestas (flat-top): cada aresta i liga vértice i ao i+1
var _dirs = [
    [1,  0], [1, -1], [0, -1],
    [-1, 0], [-1, 1], [0,  1]
];

var _owner_map = obj_controller.owner_map;
var _bthick    = obj_controller.border_thickness;

// ✅ CORRETO: aresta entre vértice i e i+1 separa o vizinho (i+2) mod 6
// Mapeamento aresta i -> índice da direção do vizinho adjacente
//var _edge_to_neighbor = [2, 3, 4, 5, 0, 1]; versão 0
var _edge_to_neighbor = [0, 5, 4, 3, 2, 1]; //versão corrigida pelo claude

for (var i = 0; i < 6; i++) {
    var _dir_idx = _edge_to_neighbor[i];
    var _nq = hex_q + _dirs[_dir_idx][0];
    var _nr = hex_r + _dirs[_dir_idx][1];

    var _is_border = hex_edge_is_border(hex_q, hex_r, _nq, _nr, _owner_map);

    var _c1 = hex_corner_pixel(x, y, hex_size, i);
    var _c2 = hex_corner_pixel(x, y, hex_size, (i + 1) mod 6);

    if (_is_border) {
        draw_set_color(obj_controller.border_color);
        draw_set_alpha(1);
        draw_line_width(_c1.x, _c1.y, _c2.x, _c2.y, obj_controller.border_thickness);
    } else {
        draw_set_color(#000000);
        draw_set_alpha(0.10);
        draw_line(_c1.x, _c1.y, _c2.x, _c2.y);
        draw_set_alpha(1);
    }
}

// DEBUG: desenha o índice da direção em cada aresta

/*
for (var i = 0; i < 6; i++) {
    var _c1 = hex_corner_pixel(x, y, hex_size, i);
    var _c2 = hex_corner_pixel(x, y, hex_size, (i + 1) mod 6);
    var _mx = (_c1.x + _c2.x) / 2;
    var _my = (_c1.y + _c2.y) / 2;
    draw_set_color(c_yellow);
    draw_text(_mx, _my, string(i)); // mostra qual índice está em cada aresta
}
*/



