% Generated Code Do Not Modify

jclass('JcDirection', 'JObject', [], [f_name = null, f_otherName = null, f_value = 0, f_frameFactor = 0], ['directionArray' = null], 'org.allbinary.direction', class).

jmethod('JcDirection', s, jclinit, [],
    [nop,
        set(sf('JcDirection', 'directionArray'), newarr([13], null))]).

    
jmethod('JcDirection', s, jnew, [l_name, l_otherName, l_value, l_frameFactor],
    [ret(alloc('JcDirection', jinit_JcDirection, [l_name, l_otherName, l_value, l_frameFactor], false))]).

jmethod('JcDirection', i, jinit_JcDirection, [l_name, l_otherName, l_value, l_frameFactor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_otherName), l_otherName),
        set(fld(this, f_value), l_value),
        set(fld(this, f_frameFactor), l_frameFactor),
        set(idx(sf('JcDirection', 'directionArray'), l_value), this)]).

    
jmethod('JcDirection', s, jm_getInstance, [l_direction],
    [nop,
        ret(idx(sf('JcDirection', 'directionArray'), l_direction))]).

    
jmethod('JcDirection', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcDirection', i, jm_getFrameFactor, [],
    [nop,
        ret(fld(this, f_frameFactor))]).

    
jmethod('JcDirection', i, jm_getOtherName, [],
    [nop,
        ret(fld(this, f_otherName))]).

    
jmethod('JcDirection', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcDirection', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Direction: "])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Or: "])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getOtherName, [])])),
        do(send(l_stringBuffer, jm_append, [" Value: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_value)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

