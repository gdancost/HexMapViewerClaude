var _cx = W_VPORT / 2;
var _cy = H_VPORT / 2;

// ── Fundo escuro semitransparente ──────────────────────────────
draw_set_color(#1a1a2e);
draw_set_alpha(0.85);
draw_rectangle(0, 0, W_VPORT, H_VPORT, false);

// ── Caixa central arredondada ──────────────────────────────────
var _box_w = 780;
var _box_h = 160;

draw_set_color(#2C3E50);
draw_set_alpha(0.95);
draw_roundrect_ext(_cx - _box_w/2, _cy - _box_h/2,
                   _cx + _box_w/2, _cy + _box_h/2,
                   18, 18, false);

// Borda
draw_set_color(#FFFFFF);
draw_set_alpha(0.25);
draw_roundrect_ext(_cx - _box_w/2, _cy - _box_h/2,
                   _cx + _box_w/2, _cy + _box_h/2,
                   18, 18, true);

// ── Textos ─────────────────────────────────────────────────────
draw_set_alpha(1);
draw_set_font(fnt_default);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(#FFFFFF);
draw_text(_cx, _cy - 30, line1);

draw_set_color(#AAD4F5);
draw_text(_cx, _cy + 30, line2);

// Reset alinhamento
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
draw_set_font(-1);




