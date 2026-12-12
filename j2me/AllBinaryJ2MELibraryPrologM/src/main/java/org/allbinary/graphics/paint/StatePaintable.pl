% Generated Code Do Not Modify

jclass('JcStatePaintable', 'JcPaintable', ['JcStateControlledInterface'], [], [], 'org.allbinary.graphics.paint', class).

jmethod('JcStatePaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcStatePaintable', s, jnew, [],
    [ret(alloc('JcStatePaintable', jinit_JcStatePaintable, [], false))]).

jmethod('JcStatePaintable', i, jinit_JcStatePaintable, [],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, []))]).

    
jmethod('JcStatePaintable', i, jm_setState, [l_state],
    [nop]).

