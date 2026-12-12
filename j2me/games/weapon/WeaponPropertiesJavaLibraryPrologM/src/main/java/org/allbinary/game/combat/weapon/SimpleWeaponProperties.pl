% Generated Code Do Not Modify

jclass('JcSimpleWeaponProperties', 'JObject', [], [f_damage = 0, f_dissipation = 0, f_range = 0], [], 'org.allbinary.game.combat.weapon', class).

jmethod('JcSimpleWeaponProperties', s, jclinit, [],
    [nop]).

jmethod('JcSimpleWeaponProperties', s, jnew, [],
    [ret(alloc('JcSimpleWeaponProperties', jinit_JcSimpleWeaponProperties, [], false))]).

jmethod('JcSimpleWeaponProperties', i, jinit_JcSimpleWeaponProperties, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSimpleWeaponProperties', i, jm_set, [l_simpleWeaponProperties],
    [nop,
        do(send(this, jm_setDamage, [send(l_simpleWeaponProperties, jm_getDamage, [])])),
        do(send(this, jm_setDissipation, [send(l_simpleWeaponProperties, jm_getDissipation, [])])),
        do(send(this, jm_setRange, [send(l_simpleWeaponProperties, jm_getRange, [])]))]).

    
jmethod('JcSimpleWeaponProperties', i, jm_setDamage, [l_damage],
    [nop,
        set(fld(this, f_damage), l_damage)]).

    
jmethod('JcSimpleWeaponProperties', i, jm_getDamage, [],
    [nop,
        ret(fld(this, f_damage))]).

    
jmethod('JcSimpleWeaponProperties', i, jm_setDissipation, [l_dissipation],
    [nop,
        set(fld(this, f_dissipation), l_dissipation)]).

    
jmethod('JcSimpleWeaponProperties', i, jm_getDissipation, [],
    [nop,
        ret(fld(this, f_dissipation))]).

    
jmethod('JcSimpleWeaponProperties', i, jm_getRange, [],
    [nop,
        ret(fld(this, f_range))]).

    
jmethod('JcSimpleWeaponProperties', i, jm_setRange, [l_range],
    [nop,
        set(fld(this, f_range), l_range)]).

