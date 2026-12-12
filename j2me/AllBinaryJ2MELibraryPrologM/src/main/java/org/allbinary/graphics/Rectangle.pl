% Generated Code Do Not Modify

jclass('JcRectangle', 'JObject', [], [f_point = null, f_width = 0, f_height = 0], [], 'org.allbinary.graphics', class).

jmethod('JcRectangle', s, jclinit, [],
    [nop]).

    
jmethod('JcRectangle', s, jnew, [l_point, l_width, l_height],
    [ret(alloc('JcRectangle', jinit_JcRectangle, [l_point, l_width, l_height], false))]).

jmethod('JcRectangle', i, jinit_JcRectangle, [l_point, l_width, l_height],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_point), l_point),
        set(fld(this, f_width), l_width),
        set(fld(this, f_height), l_height)]).

    
jmethod('JcRectangle', i, jm_getPoint, [],
    [nop,
        ret(fld(this, f_point))]).

    
jmethod('JcRectangle', i, jm_setPoint, [l_point],
    [nop,
        set(fld(this, f_point), l_point)]).

    
jmethod('JcRectangle', i, jm_getMaxX, [],
    [nop,
        ret(bin(i, add, send(fld(this, f_point), jm_getX, []), fld(this, f_width)))]).

    
jmethod('JcRectangle', i, jm_getMaxY, [],
    [nop,
        ret(bin(i, add, send(fld(this, f_point), jm_getY, []), fld(this, f_height)))]).

    
jmethod('JcRectangle', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcRectangle', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcRectangle', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcRectangle', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

    
jmethod('JcRectangle', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getPoint, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getWidth, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getHeight, [])])),
        do(send(l_stringBuffer, jm_append, [" MaxX: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMaxX, [])])),
        do(send(l_stringBuffer, jm_append, [" MaxY: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMaxY, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

