% Generated Code Do Not Modify

jclass('JcLayerUtil', 'JObject', [], [], ['HASHTABLE' = null], 'org.allbinary.game.layer', class).

jmethod('JcLayerUtil', s, jclinit, [],
    [nop,
        set(sf('JcLayerUtil', 'HASHTABLE'), "Hashtable: ")]).

jmethod('JcLayerUtil', s, jnew, [],
    [ret(alloc('JcLayerUtil', jinit_JcLayerUtil, [], false))]).

jmethod('JcLayerUtil', i, jinit_JcLayerUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLayerUtil', s, jm_toString, [l_hashtable, l_x, l_y, l_z],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_positionStrings, scall('JcPositionStrings', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sf('JcLayerUtil', 'HASHTABLE')])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_hashtable])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_X_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_x])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Y_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_y])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Z_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_z])),
        ret(send(l_stringBuffer, jm_toString, []))]).

