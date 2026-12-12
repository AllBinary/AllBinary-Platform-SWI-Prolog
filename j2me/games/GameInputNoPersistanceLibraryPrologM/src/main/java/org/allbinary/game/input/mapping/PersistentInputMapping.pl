% Generated Code Do Not Modify

jclass('JcPersistentInputMapping', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_enumerationUtil = null, f_inputMapping = null, f_inputMappingEventListenerInterface = null, f_inputPersistance = null, f_inputMappingEvent = null], ['instance' = null], 'org.allbinary.game.input.mapping', class).

jmethod('JcPersistentInputMapping', s, jclinit, [],
    [nop,
        set(sf('JcPersistentInputMapping', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcPersistentInputMapping', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcPersistentInputMapping', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcPersistentInputMapping', 'instance'), new('JcPersistentInputMapping', [fld(scall('JcGamePersistanceStrings', jm_getInstance, []), f_SAVED_INPUT_CONFIGURATION_RECORD_ID)]))], []),
        ret(sf('JcPersistentInputMapping', 'instance'))]).

    
jmethod('JcPersistentInputMapping', s, jnew, [l_name],
    [ret(alloc('JcPersistentInputMapping', jinit_JcPersistentInputMapping, [l_name], false))]).

jmethod('JcPersistentInputMapping', i, jinit_JcPersistentInputMapping, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, [])),
        set(fld(this, f_inputMapping), new('JcInputToGameKeyMapping', [])),
        set(fld(this, f_inputMappingEventListenerInterface), sf('JcNullInputMappingEventListener', 'NULL_INPUT_MAPPING_EVENT_LISTENER')),
        set(fld(this, f_inputMappingEvent), new('JcInputMappingEvent', [this])),
        set(fld(this, f_inputPersistance), new('JcInputPersistance', [l_name]))]).

    
jmethod('JcPersistentInputMapping', i, jm_getTotalMapped, [],
    [nop,
        ret(send(send(send(this, jm_getInputMapping, []), jm_getHashtable, []), jm_size, []))]).

    
jmethod('JcPersistentInputMapping', i, jm_isDefaultNew, [],
    [nop,
        ret(false)]).

    
jmethod('JcPersistentInputMapping', i, jm_getDefault, [],
    [nop,
        ret(scall('JcInputToGameKeyMapping', jm_getNullInstance, []))]).

    
jmethod('JcPersistentInputMapping', i, jm_setDefault, [l_abeClientInformation],
    [nop,
        do(send(send(this, jm_getInputMapping, []), jm_removeAll, [])),
        do(send(send(this, jm_getInputMapping, []), jm_addMapping, [send(this, jm_getDefault, [])])),
        do(send(this, jm_save, [l_abeClientInformation]))]).

    
jmethod('JcPersistentInputMapping', i, jm_update, [l_abeClientInformation],
    [nop,
        do(send(fld(this, f_inputPersistance), jm_deleteAll, [l_abeClientInformation])),
        do(send(this, jm_save, [l_abeClientInformation]))]).

    
jmethod('JcPersistentInputMapping', i, jm_save, [l_abeClientInformation],
    [nop,
        do(send(fld(this, f_inputPersistance), jm_save, [l_abeClientInformation, send(send(this, jm_getInputMapping, []), jm_getHashtable, [])])),
        do(send(fld(this, f_inputMappingEvent), jm_setInputToGameKeyMapping, [send(this, jm_getInputMapping, [])])),
        if(ne(send(this, jm_getInputMappingEventListenerInterface, []), null), [
            do(send(send(this, jm_getInputMappingEventListenerInterface, []), jm_onInputMappingEvent, [fld(this, f_inputMappingEvent)]))], [])]).

    
jmethod('JcPersistentInputMapping', i, jm_init, [l_abeClientInformation],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_INIT)])),
        try([
            do(send(fld(this, f_inputPersistance), jm_loadAll, [l_abeClientInformation]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e])),
            do(send(fld(this, f_inputPersistance), jm_deleteRecoreStore, [l_abeClientInformation])),
            do(send(this, jm_setDefault, [l_abeClientInformation])),
            do(send(fld(this, f_inputPersistance), jm_loadAll, [l_abeClientInformation]))])], none),
        local(l_list, send(fld(this, f_inputPersistance), jm_getList, [])),
        local(l_totalMappedTo, 0),
        local(l_size, send(l_list, jm_size, [])),
        local(l_hashtable, null),
        local(l_enumeration, null),
        local(l_mappedToInput, null),
        local(l_gameActionInput, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_hashtable, idx(fld(l_list, f_objectArray), l_index)),
            set(l_enumeration, send(l_hashtable, jm_keys, [])),
            while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
                set(l_mappedToInput, send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])),
                set(l_gameActionInput, send(l_hashtable, jm_get, [l_mappedToInput])),
                do(pre(l_totalMappedTo, i, 1)),
                do(send(send(this, jm_getInputMapping, []), jm_add, [l_gameActionInput, l_mappedToInput]))])]),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["End - Total Loaded Keys Mapped: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getTotalMapped, [])])),
        do(send(l_stringBuffer, jm_append, [" to: "])),
        do(send(l_stringBuffer, jm_appendint, [l_totalMappedTo])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_INIT)]))]).

    
jmethod('JcPersistentInputMapping', i, jm_setInputMappingEventListenerInterface, [l_inputMappingEventListenerInterface],
    [nop,
        set(fld(this, f_inputMappingEventListenerInterface), l_inputMappingEventListenerInterface)]).

    
jmethod('JcPersistentInputMapping', i, jm_getInputMappingEventListenerInterface, [],
    [nop,
        ret(fld(this, f_inputMappingEventListenerInterface))]).

    
jmethod('JcPersistentInputMapping', i, jm_getInputMapping, [],
    [nop,
        ret(fld(this, f_inputMapping))]).

    
jmethod('JcPersistentInputMapping', i, jm_isDelete, [l_input],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcPersistentInputMapping', i, jm_isSystemInput, [l_input],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

