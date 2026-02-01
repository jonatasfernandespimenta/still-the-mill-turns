function get_target_in_front(inst, target_obj, dist) {
    // dist = alcance (ex: 16 ou 24)
    var px = inst.x + inst.dir_x * dist;
    var py = inst.y + inst.dir_y * dist;

    // Pega uma instância do objeto-alvo que está nesse ponto
    return instance_position(px, py, target_obj);
}