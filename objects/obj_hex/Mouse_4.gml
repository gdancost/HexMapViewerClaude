// Verificar se o clique foi dentro do hexágono
// Usa distância ao centro como aproximação eficiente
var _dist = point_distance(mouse_x, mouse_y, x, y);
if (_dist < hex_size * 0.9) {
    // Pintar todos os hexágonos do mesmo país com a cor selecionada
    var _sel = obj_controller.selected_color;
    with (obj_hex) {
        if (country_id == other.country_id) {
            painted_color = _sel;
        }
    }
}




