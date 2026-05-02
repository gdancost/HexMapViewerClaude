if (instance_exists(obj_intro)) exit;

var _dist = point_distance(mouse_x, mouse_y, x, y);
if (_dist < hex_size * 0.9) {
    // Mouse desativa destaque de teclado
    obj_controller.keyboard_mode    = false;
    obj_controller.selected_country = country_id;

    var _sel = obj_controller.selected_color;
    with (obj_hex) {
        if (country_id == other.country_id) {
            painted_color = _sel;
        }
    }

    check_map_completion();
}





