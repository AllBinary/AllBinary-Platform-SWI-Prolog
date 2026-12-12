% Generated Code Do Not Modify

jclass('JcBasicAccelerationProperties', 'JObject', [], [f_forward = 0, f_reverse = 0], [], 'org.allbinary.game.physics.acceleration', class).

jmethod('JcBasicAccelerationProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicAccelerationProperties', s, jnew, [l_forward, l_reverse],
    [ret(alloc('JcBasicAccelerationProperties', jinit_JcBasicAccelerationProperties, [l_forward, l_reverse], false))]).

jmethod('JcBasicAccelerationProperties', i, jinit_JcBasicAccelerationProperties, [l_forward, l_reverse],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setForward, [l_forward])),
        do(send(this, jm_setReverse, [l_reverse]))]).

    
jmethod('JcBasicAccelerationProperties', i, jm_setReverse, [l_reverse],
    [nop,
        set(fld(this, f_reverse), l_reverse)]).

    
jmethod('JcBasicAccelerationProperties', i, jm_getReverse, [],
    [nop,
        ret(fld(this, f_reverse))]).

    
jmethod('JcBasicAccelerationProperties', i, jm_setForward, [l_forward],
    [nop,
        set(fld(this, f_forward), l_forward)]).

    
jmethod('JcBasicAccelerationProperties', i, jm_getForward, [],
    [nop,
        ret(fld(this, f_forward))]).

