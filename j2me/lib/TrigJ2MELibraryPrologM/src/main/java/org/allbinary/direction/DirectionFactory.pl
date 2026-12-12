% Generated Code Do Not Modify

jclass('JcDirectionFactory', 'JObject', [], [f_NAME = null, f_LEFT = null, f_RIGHT = null, f_DOWN = null, f_UP = null, f_UP_LEFT = null, f_UP_RIGHT = null, f_DOWN_LEFT = null, f_DOWN_RIGHT = null, f_NOT_BORDERED_WITH = null, f_NO_DIRECTION = null, f_TOP = null, f_BOTTOM = null, f_ALL_DIRECTION = null], ['instance' = null], 'org.allbinary.direction', class).

jmethod('JcDirectionFactory', s, jclinit, [],
    [nop,
        set(sf('JcDirectionFactory', 'instance'), new('JcDirectionFactory', []))]).

    
jmethod('JcDirectionFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDirectionFactory', 'instance'))]).

    
jmethod('JcDirectionFactory', s, jnew, [],
    [ret(alloc('JcDirectionFactory', jinit_JcDirectionFactory, [], false))]).

jmethod('JcDirectionFactory', i, jinit_JcDirectionFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "DIRECTION"),
        set(fld(this, f_LEFT), new('JcDirection', [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_LEFT), "WEST", 0, 1])),
        set(fld(this, f_RIGHT), new('JcDirection', [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_RIGHT), "EAST", 1, 0])),
        set(fld(this, f_DOWN), new('JcDirection', [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_DOWN), "SOUTH", 2, 0])),
        set(fld(this, f_UP), new('JcDirection', [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_UP), "NORTH", 3, 0])),
        set(fld(this, f_NOT_BORDERED_WITH), new('JcDirection', ["NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0])),
        set(fld(this, f_NO_DIRECTION), new('JcDirection', ["NO_DIRECTION", "NO_DIRECTION", 9, 0])),
        set(fld(this, f_TOP), new('JcDirection', ["TOP", "TOP", 10, 0])),
        set(fld(this, f_BOTTOM), new('JcDirection', ["BOTTOM", "BOTTOM", 11, 0])),
        set(fld(this, f_ALL_DIRECTION), new('JcDirection', ["ALL_DIRECTION", "ALL_DIRECTION", 12, 0])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_UP_LEFT), new('JcDirection', ["UP LEFT", send(send(send(send(l_stringBuffer, jm_append, [send(fld(this, f_UP), jm_getOtherName, [])]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [send(fld(this, f_LEFT), jm_getOtherName, [])]), jm_toString, []), 4, 0])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        set(fld(this, f_UP_RIGHT), new('JcDirection', ["UP RIGHT", send(send(send(send(l_stringBuffer, jm_append, [send(fld(this, f_UP), jm_getOtherName, [])]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [send(fld(this, f_RIGHT), jm_getOtherName, [])]), jm_toString, []), 5, 0])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        set(fld(this, f_DOWN_LEFT), new('JcDirection', ["DOWN LEFT", send(send(send(send(l_stringBuffer, jm_append, [send(fld(this, f_DOWN), jm_getOtherName, [])]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [send(fld(this, f_LEFT), jm_getOtherName, [])]), jm_toString, []), 6, 0])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        set(fld(this, f_DOWN_RIGHT), new('JcDirection', ["DOWN RIGHT", send(send(send(send(l_stringBuffer, jm_append, [send(fld(this, f_DOWN), jm_getOtherName, [])]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [send(fld(this, f_RIGHT), jm_getOtherName, [])]), jm_toString, []), 7, 0]))]).

