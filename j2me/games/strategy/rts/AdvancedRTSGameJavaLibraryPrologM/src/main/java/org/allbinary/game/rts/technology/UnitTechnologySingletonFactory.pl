% Generated Code Do Not Modify

jclass('JcUnitTechnologySingletonFactory', 'JObject', [], [f_damage = 0, f_health = 0, f_reload = 0, f_repair = 0, f_speed = 0], ['instance' = null], 'org.allbinary.game.rts.technology', class).

jmethod('JcUnitTechnologySingletonFactory', s, jclinit, [],
    [nop,
        set(sf('JcUnitTechnologySingletonFactory', 'instance'), new('JcUnitTechnologySingletonFactory', []))]).

    
jmethod('JcUnitTechnologySingletonFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUnitTechnologySingletonFactory', 'instance'))]).

    
jmethod('JcUnitTechnologySingletonFactory', s, jnew, [],
    [ret(alloc('JcUnitTechnologySingletonFactory', jinit_JcUnitTechnologySingletonFactory, [], false))]).

jmethod('JcUnitTechnologySingletonFactory', i, jinit_JcUnitTechnologySingletonFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_init, [],
    [nop,
        do(send(this, jm_setDamage, [0])),
        do(send(this, jm_setHealth, [0])),
        do(send(this, jm_setReload, [0])),
        do(send(this, jm_setRepair, [0])),
        do(send(this, jm_setSpeed, [0]))]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_getDamage, [],
    [nop,
        ret(fld(this, f_damage))]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_setDamage, [l_damage],
    [nop,
        set(fld(this, f_damage), l_damage)]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_getHealth, [],
    [nop,
        ret(fld(this, f_health))]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_setHealth, [l_health],
    [nop,
        set(fld(this, f_health), l_health)]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_getReload, [],
    [nop,
        ret(fld(this, f_reload))]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_setReload, [l_reload],
    [nop,
        set(fld(this, f_reload), l_reload)]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_getRepair, [],
    [nop,
        ret(fld(this, f_repair))]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_setRepair, [l_repair],
    [nop,
        set(fld(this, f_repair), l_repair)]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_getSpeed, [],
    [nop,
        ret(fld(this, f_speed))]).

    
jmethod('JcUnitTechnologySingletonFactory', i, jm_setSpeed, [l_speed],
    [nop,
        set(fld(this, f_speed), l_speed)]).

