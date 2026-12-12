% Generated Code Do Not Modify

jclass('JcBufferedImageInfo', 'JObject', [], [f_width = 0, f_height = 0, f_type = 0], [], 'org.allbinary.media.image.cache', class).

jmethod('JcBufferedImageInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcBufferedImageInfo', s, jnew, [l_width, l_height, l_type],
    [ret(alloc('JcBufferedImageInfo', jinit_JcBufferedImageInfo, [l_width, l_height, l_type], false))]).

jmethod('JcBufferedImageInfo', i, jinit_JcBufferedImageInfo, [l_width, l_height, l_type],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_width), l_width),
        set(fld(this, f_height), l_height),
        set(fld(this, f_type), l_type)]).

    
jmethod('JcBufferedImageInfo', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcBufferedImageInfo', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcBufferedImageInfo', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcBufferedImageInfo', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

    
jmethod('JcBufferedImageInfo', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcBufferedImageInfo', i, jm_setType, [l_type],
    [nop,
        set(fld(this, f_type), l_type)]).

    
jmethod('JcBufferedImageInfo', i, jm_toString, [],
    [nop,
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["BufferedImageInfo -"])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getWidth, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getHeight, [])])),
        do(send(l_stringBuffer, jm_append, [" Type: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getType, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

