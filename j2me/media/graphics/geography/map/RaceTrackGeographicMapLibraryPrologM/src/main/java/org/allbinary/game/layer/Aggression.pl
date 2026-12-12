% Generated Code Do Not Modify

jclass('JcAggression', 'JObject', [], [f_ram = null, f_projectile = null, f_drops = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAggression', s, jclinit, [],
    [nop]).

    
jmethod('JcAggression', s, jnew, [l_ram, l_projectile, l_drops],
    [ret(alloc('JcAggression', jinit_JcAggression, [l_ram, l_projectile, l_drops], false))]).

jmethod('JcAggression', i, jinit_JcAggression, [l_ram, l_projectile, l_drops],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ram), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0])),
        set(fld(this, f_projectile), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0])),
        set(fld(this, f_drops), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0])),
        do(send(this, jm_setRam, [l_ram])),
        do(send(this, jm_setProjectile, [l_projectile])),
        do(send(this, jm_setDrops, [l_drops]))]).

    
jmethod('JcAggression', i, jm_getRam, [],
    [nop,
        ret(fld(this, f_ram))]).

    
jmethod('JcAggression', i, jm_setRam, [l_ram],
    [nop,
        set(fld(this, f_ram), l_ram)]).

    
jmethod('JcAggression', i, jm_getProjectile, [],
    [nop,
        ret(fld(this, f_projectile))]).

    
jmethod('JcAggression', i, jm_setProjectile, [l_projectile],
    [nop,
        set(fld(this, f_projectile), l_projectile)]).

    
jmethod('JcAggression', i, jm_getDrops, [],
    [nop,
        ret(fld(this, f_drops))]).

    
jmethod('JcAggression', i, jm_setDrops, [l_drops],
    [nop,
        set(fld(this, f_drops), l_drops)]).

