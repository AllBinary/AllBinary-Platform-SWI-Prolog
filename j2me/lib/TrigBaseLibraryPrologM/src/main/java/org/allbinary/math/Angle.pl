% Generated Code Do Not Modify

jclass('JcAngle', 'JObject', [], [f_value = 0], [], 'org.allbinary.math', class).

jmethod('JcAngle', s, jclinit, [],
    [nop]).

    
jmethod('JcAngle', s, jnew, [l_angle],
    [ret(alloc('JcAngle', jinit_JcAngle, [l_angle], false))]).

jmethod('JcAngle', i, jinit_JcAngle, [l_angle],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_value), l_angle)]).

    
jmethod('JcAngle', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_value))]).

