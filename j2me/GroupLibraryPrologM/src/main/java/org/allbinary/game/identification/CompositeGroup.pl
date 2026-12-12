% Generated Code Do Not Modify

jclass('JcCompositeGroup', 'JObject', [], [f_logUtil = null, f_groupInterface = null, f_list = null], [], 'org.allbinary.game.identification', class).

jmethod('JcCompositeGroup', s, jclinit, [],
    [nop]).

    
jmethod('JcCompositeGroup', s, jnew, [l_groupInterface],
    [ret(alloc('JcCompositeGroup', jinit_JcCompositeGroup, [l_groupInterface], false))]).

jmethod('JcCompositeGroup', i, jinit_JcCompositeGroup, [l_groupInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_groupInterface), l_groupInterface)]).

    
jmethod('JcCompositeGroup', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcCompositeGroup', i, jm_add, [l_groupInterface],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_groupCommonFactory, scall('JcGroupCommonFactory', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(l_groupCommonFactory, f_ADDING_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(l_groupInterface, jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_groupCommonFactory, f_TO_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_groupInterface)])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_ADD)])),
        do(send(fld(this, f_list), jm_add, [l_groupInterface]))]).

    
jmethod('JcCompositeGroup', i, jm_isInGroup, [l_groupInterface],
    [nop,
        if(send(fld(this, f_list), jm_contains, [l_groupInterface]), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcCompositeGroup', i, jm_getGroup, [],
    [nop,
        ret(fld(this, f_groupInterface))]).

