% Generated Code Do Not Modify

jclass('JcInputMapping', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_hashtable = null, f_mappedList = null], [], 'org.allbinary.game.input.mapping', class).

jmethod('JcInputMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcInputMapping', s, jnew, [],
    [ret(alloc('JcInputMapping', jinit_JcInputMapping, [], false))]).

jmethod('JcInputMapping', i, jinit_JcInputMapping, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        set(fld(this, f_mappedList), new('JcBasicArrayListD', []))]).

    
jmethod('JcInputMapping', i, jm_getTotalMapped, [],
    [nop,
        ret(send(fld(this, f_hashtable), jm_size, []))]).

    
jmethod('JcInputMapping', i, jm_isDefaultNew, [],
    [nop,
        ret(false)]).

    
jmethod('JcInputMapping', i, jm_getDefault, [],
    [nop,
        ret(scall('JcInputToGameKeyMapping', jm_getNullInstance, []))]).

    
jmethod('JcInputMapping', i, jm_removeAll, [],
    [nop,
        do(send(fld(this, f_hashtable), jm_clear, [])),
        do(send(fld(this, f_mappedList), jm_clear, []))]).

    
jmethod('JcInputMapping', i, jm_remove, [l_input, l_mappedToInput],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [l_input])])),
        do(send(l_stringBuffer, jm_append, [" == "])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [l_mappedToInput])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "InputMapping::remove"])),
        local(l_list, send(this, jm_getMappedInput, [l_input])),
        if(send(l_list, jm_contains, [l_mappedToInput]), [
            do(send(l_list, jm_remove, [l_mappedToInput])),
            do(send(fld(this, f_mappedList), jm_remove, [l_mappedToInput])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["Removed: "])),
            do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [l_input])])),
            do(send(l_stringBuffer, jm_append, [" == "])),
            do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [l_mappedToInput])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "InputMapping::remove"]))], [
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["Not Deleted: "])),
            do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [l_input])])),
            do(send(l_stringBuffer, jm_append, [" == "])),
            do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [l_mappedToInput])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "InputMapping::remove"]))])]).

    
jmethod('JcInputMapping', i, jm_addMapping, [l_inputToGameKeyMapping],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcInputMapping', i, jm_add, [l_input, l_mappedToInput],
    [nop,
        local(l_list, send(this, jm_getMappedInput, [l_input])),
        if(not(send(l_list, jm_contains, [l_mappedToInput])), [
            do(send(l_list, jm_add, [l_mappedToInput])),
            do(send(fld(this, f_mappedList), jm_add, [l_mappedToInput]))], [])]).

    
jmethod('JcInputMapping', i, jm_isMapped, [l_input],
    [nop,
        ret(send(fld(this, f_mappedList), jm_contains, [l_input]))]).

    
jmethod('JcInputMapping', i, jm_getMappedInput, [l_id],
    [nop,
        local(l_mappingInputCanBeNullList, send(fld(this, f_hashtable), jm_get, [l_id])),
        if(eq(l_mappingInputCanBeNullList, null), [
            local(l_list, new('JcBasicArrayListD', [])),
            do(send(fld(this, f_hashtable), jm_put, [l_id, l_list])),
            ret(l_list)], []),
        ret(l_mappingInputCanBeNullList)]).

    
jmethod('JcInputMapping', i, jm_getHashtable, [],
    [nop,
        ret(fld(this, f_hashtable))]).

