var _margin = 20;
var _cx = W_VPORT - _margin - box_w / 2;
var _cy = _margin + box_h / 2;

// Fundo arredondado
draw_set_color(#2C3E50);
draw_set_alpha(0.90);
draw_roundrect_ext(_cx - box_w/2, _cy - box_h/2,
                   _cx + box_w/2, _cy + box_h/2,
                   10, 10, false);

// Borda
draw_set_color(#FFFFFF);
draw_set_alpha(0.25);
draw_roundrect_ext(_cx - box_w/2, _cy - box_h/2,
                   _cx + box_w/2, _cy + box_h/2,
                   10, 10, true);

// Texto
draw_set_alpha(1);
draw_set_color(#FFFFFF);
draw_set_font(fnt_default);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_cx, _cy, "Fase: " + string(obj_controller.current_level_index + 1));

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
draw_set_font(-1);

