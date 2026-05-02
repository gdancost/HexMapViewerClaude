// Só desenha se houver mensagem
if (msg_text == "") exit;

var _cx = x;
var _cy = y;
var _hw = box_w / 2;
var _hh = box_h / 2;

// Fundo arredondado
draw_set_color(#2C3E50);
draw_set_alpha(0.92);
draw_roundrect_ext(_cx - _hw, _cy - _hh, _cx + _hw, _cy + _hh, 14, 14, false);

// Borda
draw_set_color(#FFFFFF);
draw_set_alpha(0.3);
draw_roundrect_ext(_cx - _hw, _cy - _hh, _cx + _hw, _cy + _hh, 14, 14, true);

// Texto
draw_set_alpha(1);
draw_set_color(#FFFFFF);
draw_set_font(fnt_default);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_cx, _cy, msg_text);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);




