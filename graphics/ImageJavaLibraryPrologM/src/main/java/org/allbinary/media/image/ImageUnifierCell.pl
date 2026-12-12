% Generated Code Do Not Modify

jclass('JcImageUnifierCell', 'JObject', [], [f_width = null, f_height = null], [], 'org.allbinary.media.image', class).

jmethod('JcImageUnifierCell', s, jclinit, [],
    [nop]).

    
jmethod('JcImageUnifierCell', s, jnew, [l_width, l_height],
    [ret(alloc('JcImageUnifierCell', jinit_JcImageUnifierCell, [l_width, l_height], false))]).

jmethod('JcImageUnifierCell', i, jinit_JcImageUnifierCell, [l_width, l_height],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setWidth, [l_width])),
        do(send(this, jm_setHeight, [l_height]))]).

    
jmethod('JcImageUnifierCell', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcImageUnifierCell', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcImageUnifierCell', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcImageUnifierCell', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

