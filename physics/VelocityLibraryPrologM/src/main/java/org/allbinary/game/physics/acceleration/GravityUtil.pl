% Generated Code Do Not Modify

jclass('JcGravityUtil', 'JObject', [], [f_GAME_GRAVITY_VELOCITY = 0, f_MAX_GAME_VELOCITY = 0], ['instance' = null], 'org.allbinary.game.physics.acceleration', class).

jmethod('JcGravityUtil', s, jclinit, [],
    [nop,
        set(sf('JcGravityUtil', 'instance'), new('JcGravityUtil', []))]).

jmethod('JcGravityUtil', s, jnew, [],
    [ret(alloc('JcGravityUtil', jinit_JcGravityUtil, [], false))]).

jmethod('JcGravityUtil', i, jinit_JcGravityUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_GAME_GRAVITY_VELOCITY), 1800),
        set(fld(this, f_MAX_GAME_VELOCITY), 18000)]).

    
jmethod('JcGravityUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGravityUtil', 'instance'))]).

    
jmethod('JcGravityUtil', i, jm_process, [l_velocityProperties, l_customGravity],
    [nop,
        do(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_addint, [l_customGravity]))]).

