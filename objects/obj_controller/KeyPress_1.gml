if (instance_exists(obj_intro)){
	show_debug_message("objeto intro ainda existe");
	exit;
	
}	

// ── Seleção de cor por teclado ─────────────────────────────────
if (keyboard_check_pressed(ord("A"))) {
    selected_color = 0; // azul
}
if (keyboard_check_pressed(ord("V"))) {
    selected_color = 1; // vermelho
}


// ── Navegação entre países ─────────────────────────────────────
if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(vk_up)) {
    keyboard_mode    = true;
    selected_country = (selected_country + 1) mod n_countries;
}

if (keyboard_check_pressed(vk_left) || keyboard_check_pressed(vk_down)) {
    keyboard_mode    = true;
    selected_country = (selected_country - 1 + n_countries) mod n_countries;
}

// ── Pintar país selecionado ────────────────────────────────────
if (keyboard_check_pressed(vk_space)) {
    if (game_state == "playing") {
        keyboard_mode = true;
        paint_country(selected_country);
        // Avançar automaticamente para o próximo país não pintado
        var _next = selected_country;
        var _checked = 0;
        do {
            _next = (_next + 1) mod n_countries;
            _checked++;
            // Verificar se este país ainda não foi pintado
            var _painted = false;
            with (obj_hex) {
                if (country_id == _next && painted_color != -1) {
                    _painted = true;
                    break;
                }
            }
            if (!_painted) break;
        } until (_checked >= n_countries);
        selected_country = _next;
    }
}


// ── Navegação pós-sucesso ──────────────────────────────────────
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




