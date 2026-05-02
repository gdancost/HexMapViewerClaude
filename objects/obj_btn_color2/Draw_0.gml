var _col  = obj_controller.palette[color_index];
var _sel  = obj_controller.selected_color;
var _size = 40;

// Destaque se selecionado
if (_sel == color_index) {
    draw_set_color(#FFFFFF);
    draw_circle(x, y, _size + 6, false);
}

draw_set_color(_col);
draw_circle(x, y, _size, false);





