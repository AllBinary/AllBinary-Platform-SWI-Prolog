% Generated Code Do Not Modify

jclass('JcGPoint', 'JObject', [], [f_x = 0, f_y = 0, f_z = 0], ['POINT_LABEL' = null], 'org.allbinary.graphics', class).

jmethod('JcGPoint', s, jclinit, [],
    [nop,
        set(sf('JcGPoint', 'POINT_LABEL'), "Point: ")]).

    
jmethod('JcGPoint', s, jm_getInstance, [l_point],
    [nop,
        ret(new('JcGPoint', [send(l_point, jm_getX, []), send(l_point, jm_getY, []), send(l_point, jm_getZ, [])]))]).

    
jmethod('JcGPoint', s, jnew, [l_x, l_y, l_z],
    [ret(alloc('JcGPoint', jinit_JcGPoint, [l_x, l_y, l_z], false))]).

jmethod('JcGPoint', i, jinit_JcGPoint, [l_x, l_y, l_z],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_x), l_x),
        set(fld(this, f_y), l_y),
        set(fld(this, f_z), l_z)]).

    
jmethod('JcGPoint', i, jm_getX, [],
    [nop,
        ret(fld(this, f_x))]).

    
jmethod('JcGPoint', i, jm_getY, [],
    [nop,
        ret(fld(this, f_y))]).

    
jmethod('JcGPoint', i, jm_getZ, [],
    [nop,
        ret(fld(this, f_z))]).

    
jmethod('JcGPoint', i, jm_getRawX, [],
    [nop,
        ret(fld(this, f_x))]).

    
jmethod('JcGPoint', i, jm_getRawY, [],
    [nop,
        ret(fld(this, f_y))]).

    
jmethod('JcGPoint', i, jm_getRawZ, [],
    [nop,
        ret(fld(this, f_z))]).

    
jmethod('JcGPoint', i, jm_toString, [],
    [nop,
        ret(scall('JcGPoint', jm_toStringStatic, [send(this, jm_getX, []), send(this, jm_getY, []), send(this, jm_getZ, [])]))]).

    
jmethod('JcGPoint', s, jm_toStringStatic, [l_x, l_y, l_z],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_positionStrings, scall('JcPositionStrings', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [sf('JcGPoint', 'POINT_LABEL')])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_X_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_x])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Y_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_y])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Z_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_z])),
        ret(send(l_stringBuffer, jm_toString, []))]).

