function attack_obj(attacker, target_obj, atkPower, dist) {
    var target = get_target_in_front(attacker, target_obj, dist);

    if (target != noone) {
        // Se o target tiver método take_damage:
        if (is_undefined(target.take_damage)) {
            // fallback: se tiver hp direto
            if (variable_instance_exists(target, "hp")) {
                target.hp -= atkPower;
            }
        } else {
            target.take_damage(atkPower);
        }

        return target; // útil pra efeitos
    }

    return noone;
}
