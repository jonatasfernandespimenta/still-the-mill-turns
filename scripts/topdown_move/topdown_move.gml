function topdown_move(inst, move_speed, solid_obj) {
    var xinput = keyboard_check(vk_right) - keyboard_check(vk_left);
    var yinput = keyboard_check(vk_down)  - keyboard_check(vk_up);

    // Normaliza diagonal
    if (xinput != 0 || yinput != 0) {
        var len = point_distance(0, 0, xinput, yinput);
        xinput /= len;
        yinput /= len;
    }

    var mx = xinput * move_speed;
    var my = yinput * move_speed;

    // Colisão por eixo
    if (place_meeting(inst.x + mx, inst.y, solid_obj)) {
        while (!place_meeting(inst.x + sign(mx), inst.y, solid_obj) && mx != 0) {
            inst.x += sign(mx);
            mx -= sign(mx);
        }
        mx = 0;
    }
    inst.x += mx;

    if (place_meeting(inst.x, inst.y + my, solid_obj)) {
        while (!place_meeting(inst.x, inst.y + sign(my), solid_obj) && my != 0) {
            inst.y += sign(my);
            my -= sign(my);
        }
        my = 0;
    }
    inst.y += my;

    // Guarda direção (se existir no inst)
    if (xinput != 0 || yinput != 0) {
        inst.dir_x = xinput;
        inst.dir_y = yinput;
    }

    // Retorna input (útil pra animação/idle)
    return (xinput != 0 || yinput != 0);
}
