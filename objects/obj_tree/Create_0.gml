broken = false;

take_damage = function(amount) {
    if (broken) return;

    hp -= amount;

    if (hp <= 0) {
        broken = true;
        sprite_index = spr_tree_cut;
        solid = false;
		
    }
}
