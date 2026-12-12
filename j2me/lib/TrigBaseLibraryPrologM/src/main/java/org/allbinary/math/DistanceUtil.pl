% Generated Code Do Not Modify

jclass('JcDistanceUtil', 'JObject', [], [f_mathUtil = null], ['instance' = null], 'org.allbinary.math', class).

jmethod('JcDistanceUtil', s, jclinit, [],
    [nop,
        set(sf('JcDistanceUtil', 'instance'), new('JcDistanceUtil', []))]).

jmethod('JcDistanceUtil', s, jnew, [],
    [ret(alloc('JcDistanceUtil', jinit_JcDistanceUtil, [], false))]).

jmethod('JcDistanceUtil', i, jinit_JcDistanceUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_mathUtil), scall('JcMathUtil', jm_getInstance, []))]).

    
jmethod('JcDistanceUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDistanceUtil', 'instance'))]).

    
jmethod('JcDistanceUtil', i, jm_getDistance, [l_x1, l_y1, l_x2, l_y2],
    [nop,
        local(l_dx, bin(i, sub, l_x1, l_x2)),
        local(l_dy, bin(i, sub, l_y1, l_y2)),
        ret(send(fld(this, f_mathUtil), jm_sqrt, [bin(i, add, bin(i, mul, l_dx, l_dx), bin(i, mul, l_dy, l_dy))]))]).

