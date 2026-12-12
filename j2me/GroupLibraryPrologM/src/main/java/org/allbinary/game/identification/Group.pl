% Generated Code Do Not Modify

jclass('JcGroup', 'JObject', ['JcGroupInterface'], [f_name = null, f_teamId = 0, f_string = null], [], 'org.allbinary.game.identification', class).

jmethod('JcGroup', s, jclinit, [],
    [nop]).

    
jmethod('JcGroup', s, jnew, [l_teamName, l_teamId],
    [ret(alloc('JcGroup', jinit_JcGroup, [l_teamName, l_teamId], false))]).

jmethod('JcGroup', i, jinit_JcGroup, [l_teamName, l_teamId],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_string), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_teamId), l_teamId),
        do(send(this, jm_setName, [l_teamName]))]).

    
jmethod('JcGroup', i, jm_getGroupName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGroup', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name),
        local(l_groupCommonFactory, scall('JcGroupCommonFactory', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(l_groupCommonFactory, f_GROUP_NAME_LABEL)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_name)])),
        do(send(l_stringBuffer, jm_append, [fld(l_groupCommonFactory, f_ID_LABEL)])),
        do(send(l_stringBuffer, jm_appendshort, [fld(this, f_teamId)])),
        set(fld(this, f_string), send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcGroup', i, jm_getGroupId, [],
    [nop,
        ret(fld(this, f_teamId))]).

    
jmethod('JcGroup', i, jm_toString, [],
    [nop,
        ret(fld(this, f_string))]).

