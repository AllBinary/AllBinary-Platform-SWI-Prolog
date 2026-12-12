% Generated Code Do Not Modify

jclass('JcNoMovementFactory', 'JObject', [], [f_movement = null], ['instance' = null], 'org.allbinary.physics.movement', class).

jmethod('JcNoMovementFactory', s, jclinit, [],
    [nop,
        set(sf('JcNoMovementFactory', 'instance'), new('JcNoMovementFactory', []))]).

jmethod('JcNoMovementFactory', s, jnew, [],
    [ret(alloc('JcNoMovementFactory', jinit_JcNoMovementFactory, [], false))]).

jmethod('JcNoMovementFactory', i, jinit_JcNoMovementFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_movement), new('JcMovement', []))]).

    
jmethod('JcNoMovementFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoMovementFactory', 'instance'))]).

    
jmethod('JcNoMovementFactory', i, jm_getMovmentInstance, [],
    [nop,
        ret(fld(this, f_movement))]).

