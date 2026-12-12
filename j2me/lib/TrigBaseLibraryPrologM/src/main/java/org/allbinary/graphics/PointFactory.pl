% Generated Code Do Not Modify

jclass('JcPointFactory', 'JObject', [], [f_ZERO_ZERO = null], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcPointFactory', s, jclinit, [],
    [nop,
        set(sf('JcPointFactory', 'instance'), new('JcPointFactory', []))]).

    
jmethod('JcPointFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPointFactory', 'instance'))]).

    
jmethod('JcPointFactory', i, jm_init, [],
    [nop]).

    
jmethod('JcPointFactory', s, jnew, [],
    [ret(alloc('JcPointFactory', jinit_JcPointFactory, [], false))]).

jmethod('JcPointFactory', i, jinit_JcPointFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ZERO_ZERO), send(this, jm_createXYZ, [0, 0, 0]))]).

    
jmethod('JcPointFactory', i, jm_createXY, [l_x, l_y],
    [nop,
        ret(new('JcGPoint', [l_x, l_y, 0]))]).

    
jmethod('JcPointFactory', i, jm_createXYZ, [l_x, l_y, l_z],
    [nop,
        ret(new('JcGPoint', [l_x, l_y, l_z]))]).

