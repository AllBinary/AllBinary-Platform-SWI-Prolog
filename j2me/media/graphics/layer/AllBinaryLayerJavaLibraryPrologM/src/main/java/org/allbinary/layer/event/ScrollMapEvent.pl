% Generated Code Do Not Modify

jclass('JcScrollMapEvent', 'JcAllBinaryEventObject', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.layer.event', class).

jmethod('JcScrollMapEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcScrollMapEvent', s, jnew, [l_anyType],
    [ret(alloc('JcScrollMapEvent', jinit_JcScrollMapEvent, [l_anyType], false))]).

jmethod('JcScrollMapEvent', i, jinit_JcScrollMapEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType]))]).

    
jmethod('JcScrollMapEvent', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcScrollMapEvent', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcScrollMapEvent', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcScrollMapEvent', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

    
jmethod('JcScrollMapEvent', i, jm_setDxDy, [l_dx, l_dy],
    [nop,
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

