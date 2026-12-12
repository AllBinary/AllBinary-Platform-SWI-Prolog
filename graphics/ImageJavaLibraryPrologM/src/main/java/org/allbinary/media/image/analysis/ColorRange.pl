% Generated Code Do Not Modify

jclass('JcColorRange', 'JObject', ['JcColorRangeInterface'], [f_minRed = 0, f_maxRed = 0, f_minGreen = 0, f_maxGreen = 0, f_minBlue = 0, f_maxBlue = 0], [], 'org.allbinary.media.image.analysis', class).

jmethod('JcColorRange', s, jclinit, [],
    [nop]).

    
jmethod('JcColorRange', s, jnew, [],
    [ret(alloc('JcColorRange', jinit_JcColorRange, [], false))]).

jmethod('JcColorRange', i, jinit_JcColorRange, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_minRed), 0),
        set(fld(this, f_maxRed), 0),
        set(fld(this, f_minGreen), 0),
        set(fld(this, f_maxGreen), 0),
        set(fld(this, f_minBlue), 0),
        set(fld(this, f_maxBlue), 0)]).

    
jmethod('JcColorRange', i, jm_getMinRed, [],
    [nop,
        ret(fld(this, f_minRed))]).

    
jmethod('JcColorRange', i, jm_setMinRed, [l_minRed],
    [nop,
        set(fld(this, f_minRed), l_minRed)]).

    
jmethod('JcColorRange', i, jm_getMaxRed, [],
    [nop,
        ret(fld(this, f_maxRed))]).

    
jmethod('JcColorRange', i, jm_setMaxRed, [l_maxRed],
    [nop,
        set(fld(this, f_maxRed), l_maxRed)]).

    
jmethod('JcColorRange', i, jm_getMinGreen, [],
    [nop,
        ret(fld(this, f_minGreen))]).

    
jmethod('JcColorRange', i, jm_setMinGreen, [l_minGreen],
    [nop,
        set(fld(this, f_minGreen), l_minGreen)]).

    
jmethod('JcColorRange', i, jm_getMaxGreen, [],
    [nop,
        ret(fld(this, f_maxGreen))]).

    
jmethod('JcColorRange', i, jm_setMaxGreen, [l_maxGreen],
    [nop,
        set(fld(this, f_maxGreen), l_maxGreen)]).

    
jmethod('JcColorRange', i, jm_getMinBlue, [],
    [nop,
        ret(fld(this, f_minBlue))]).

    
jmethod('JcColorRange', i, jm_setMinBlue, [l_minBlue],
    [nop,
        set(fld(this, f_minBlue), l_minBlue)]).

    
jmethod('JcColorRange', i, jm_getMaxBlue, [],
    [nop,
        ret(fld(this, f_maxBlue))]).

    
jmethod('JcColorRange', i, jm_setMaxBlue, [l_maxBlue],
    [nop,
        set(fld(this, f_maxBlue), l_maxBlue)]).

    
jmethod('JcColorRange', i, jm_isInRange, [l_color],
    [nop,
        if(and(and(and(and(and(cmp(ge, send(l_color, jm_getRed, []), send(this, jm_getMinRed, [])), cmp(le, send(l_color, jm_getRed, []), send(this, jm_getMaxRed, []))), cmp(ge, send(l_color, jm_getGreen, []), send(this, jm_getMinGreen, []))), cmp(le, send(l_color, jm_getGreen, []), send(this, jm_getMaxGreen, []))), cmp(ge, send(l_color, jm_getBlue, []), send(this, jm_getMinBlue, []))), cmp(le, send(l_color, jm_getBlue, []), send(this, jm_getMaxBlue, []))), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcColorRange', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["getMinRed(): "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMinRed, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["getMaxRed(): "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMaxRed, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["getMinGreen(): "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMinGreen, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["getMaxGreen(): "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMaxGreen, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["getMinBlue(): "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMinGreen, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, ["getMaxBlue(): "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getMaxBlue, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

