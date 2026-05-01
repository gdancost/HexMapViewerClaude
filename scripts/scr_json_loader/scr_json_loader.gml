/// @function load_map_json(filename)
/// @description Lê o JSON da pasta datafiles e retorna struct com os levels
function load_map_json(filename) {
    var _path = working_directory + filename;
    var _buffer = buffer_load(_path);

    if (_buffer == -1) {
        show_error("Arquivo JSON não encontrado: " + filename, true);
        return undefined;
    }

    var _str = buffer_read(_buffer, buffer_string);
    buffer_delete(_buffer);

    return json_parse(_str);
}

/// @function get_level_data(map_data, level_index)
/// @description Retorna os dados de um nível específico (base 0)
function get_level_data(map_data, level_index) {
    return map_data.levels[level_index];
}