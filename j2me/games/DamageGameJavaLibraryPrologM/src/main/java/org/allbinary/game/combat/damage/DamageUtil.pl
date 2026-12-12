% Generated Code Do Not Modify

jclass('JcDamageUtil', 'JObject', [], [f_logUtil = null, f_COLLIDE = null], ['instance' = null], 'org.allbinary.game.combat.damage', class).

jmethod('JcDamageUtil', s, jclinit, [],
    [nop,
        set(sf('JcDamageUtil', 'instance'), new('JcDamageUtil', []))]).

    
jmethod('JcDamageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDamageUtil', 'instance'))]).

    
jmethod('JcDamageUtil', s, jnew, [],
    [ret(alloc('JcDamageUtil', jinit_JcDamageUtil, [], false))]).

jmethod('JcDamageUtil', i, jinit_JcDamageUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_COLLIDE), "collide")]).

    
jmethod('JcDamageUtil', i, jm_process, [l_damageableInterface, l_damageableInterface2],
    [nop,
        do(send(l_damageableInterface, jm_damage, [send(l_damageableInterface2, jm_getDamage, [0]), 0]))]).

    
jmethod('JcDamageUtil', i, jm_debugDamage, [l_collidableInterfaceCompositeInterface1, l_collidableInterfaceCompositeInterface],
    [nop,
        local(l_collidableDestroyableDamageableLayer, l_collidableInterfaceCompositeInterface),
        local(l_damage, send(l_collidableDestroyableDamageableLayer, jm_getDamage, [0])),
        if(cmp(gt, l_damage, 20000), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Collision "])),
            do(send(l_stringBuffer, jm_append, [send(l_collidableInterfaceCompositeInterface1, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [" with: "])),
            do(send(l_stringBuffer, jm_append, [send(l_collidableInterfaceCompositeInterface, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [" damage: "])),
            do(send(l_stringBuffer, jm_appendint, [l_damage])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), l_collidableInterfaceCompositeInterface1, fld(this, f_COLLIDE)]))], [])]).

