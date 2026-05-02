if (msg_timer > 0) {
    msg_timer--;
    if (msg_timer == 0) {
        if (msg_secondary != "") {
            // Exibir mensagem de instruções indefinidamente (timer = -1)
            msg_text      = msg_secondary;
            msg_secondary = "";
            msg_timer     = -1; // -1 = persistente até próxima ação
        } else {
            msg_text = "";
        }
    }
}