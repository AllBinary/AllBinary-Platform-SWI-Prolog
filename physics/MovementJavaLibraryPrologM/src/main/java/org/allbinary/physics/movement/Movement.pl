% Generated Code Do Not Modify

jclass('JcMovement', 'JObject', ['JcMovementInterface'], [], [], 'org.allbinary.physics.movement', class).

jmethod('JcMovement', s, jclinit, [],
    [nop]).

    
jmethod('JcMovement', s, jnew, [],
    [ret(alloc('JcMovement', jinit_JcMovement, [], false))]).

jmethod('JcMovement', i, jinit_JcMovement, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMovement', i, jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle],
    [nop]).

    
jmethod('JcMovement', i, jm_process, [l_layer],
    [nop]).

    
jmethod('JcMovement', i, jm_stop, [],
    [nop]).

