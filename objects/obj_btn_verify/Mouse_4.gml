if (instance_exists(obj_intro)) exit;

// Ignorar clique se não estiver em modo playing
if (obj_controller.game_state != "playing") exit;

var _result = validate_player_coloring();

if (_result == "incomplete") {
    show_game_message("Pinte todos os países antes de verificar!");
} else if (_result == "fail") {
    show_game_message("Falhou!");
} else if (_result == "success") {
    obj_controller.game_state = "success_wait";

    var _total      = get_total_levels();
    var _is_last    = (obj_controller.current_level_index == _total - 1);

    if (_is_last) {
        show_game_message_chained(
            "Meus parabéns, você venceu o jogo!!!",
            "R = Jogar novamente   ESC = Encerrar"
        );
    } else {
        show_game_message_chained(
            "Perfeito!",
            "R = Repetir a fase   N = Próxima fase   ESC = Encerrar"
        );
    }
}



