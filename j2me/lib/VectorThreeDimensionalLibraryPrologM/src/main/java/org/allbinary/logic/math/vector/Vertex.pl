% Generated Code Do Not Modify

jclass('JcVertex', 'JObject', [], [f_x = null, f_y = null, f_z = null], [], 'org.allbinary.logic.math.vector', class).

jmethod('JcVertex', s, jclinit, [],
    [nop]).

    
jmethod('JcVertex', s, jnew, [],
    [ret(alloc('JcVertex', jinit_JcVertex, [], false))]).

jmethod('JcVertex', i, jinit_JcVertex, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_x), new('JcBasicDecimal', [0])),
        set(fld(this, f_y), new('JcBasicDecimal', [0])),
        set(fld(this, f_z), new('JcBasicDecimal', [0]))]).

    
jmethod('JcVertex', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_positionStrings, scall('JcPositionStrings', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_X_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_x), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Y_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_y), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Z_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_z), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

