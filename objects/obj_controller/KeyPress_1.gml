if (game_state != "success_wait") exit;

var _total   = get_total_levels();
var _is_last = (current_level_index == _total - 1);

// ── R: repetir o mesmo mapa (ou voltar ao início se for a última fase)
if (keyboard_check_pressed(ord("R"))) {
    var _next = _is_last ? 0 : current_level_index;
    load_level(_next);
}

// ── N: próxima fase — só disponível se não for a última
if (keyboard_check_pressed(ord("N")) && !_is_last) {
    load_level(current_level_index + 1);
}

// ── ESC: encerrar
if (keyboard_check_pressed(vk_escape)) {
    game_end();
}




