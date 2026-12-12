% Generated Code Do Not Modify

jclass('JcNamedAngle', 'JcAngle', [], [f_name = null], [], 'org.allbinary.math', class).

jmethod('JcNamedAngle', s, jclinit, [],
    [nop,
        do(scall('JcAngle', jclinit, []))]).

    
jmethod('JcNamedAngle', s, jnew, [l_angle, l_name],
    [ret(alloc('JcNamedAngle', jinit_JcNamedAngle, [l_angle, l_name], false))]).

jmethod('JcNamedAngle', i, jinit_JcNamedAngle, [l_angle, l_name],
    [nop,
        do(nv(this, 'JcAngle', jinit_JcAngle, [l_angle])),
        set(fld(this, f_name), l_name)]).

