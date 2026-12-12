% Generated Code Do Not Modify

jclass('JcIntegerDimension', 'JObject', [], [f_width = 0, f_height = 0], [], 'org.allbinary.graphics.j2me.workarea.canvas', class).

jmethod('JcIntegerDimension', s, jclinit, [],
    [nop]).

    
jmethod('JcIntegerDimension', s, jnew, [l_width, l_height],
    [ret(alloc('JcIntegerDimension', jinit_JcIntegerDimension, [l_width, l_height], false))]).

jmethod('JcIntegerDimension', i, jinit_JcIntegerDimension, [l_width, l_height],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setWidth, [l_width])),
        do(send(this, jm_setHeight, [l_height]))]).

    
jmethod('JcIntegerDimension', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcIntegerDimension', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcIntegerDimension', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcIntegerDimension', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

