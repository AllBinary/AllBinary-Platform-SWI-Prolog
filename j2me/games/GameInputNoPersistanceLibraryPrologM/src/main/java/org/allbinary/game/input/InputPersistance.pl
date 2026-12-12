% Generated Code Do Not Modify

jclass('JcInputPersistance', 'JcBasicPersitance', [], [f_hashtableUtil = null], [], 'org.allbinary.game.input', class).

jmethod('JcInputPersistance', s, jclinit, [],
    [nop,
        do(scall('JcBasicPersitance', jclinit, []))]).

    
jmethod('JcInputPersistance', s, jnew, [l_name],
    [ret(alloc('JcInputPersistance', jinit_JcInputPersistance, [l_name], false))]).

jmethod('JcInputPersistance', i, jinit_JcInputPersistance, [l_name],
    [nop,
        do(nv(this, 'JcBasicPersitance', jinit_JcBasicPersitance, [l_name])),
        set(fld(this, f_hashtableUtil), scall('JcHashtableUtil', jm_getInstance, []))]).

    
jmethod('JcInputPersistance', i, jm_loadAll, [l_abeClientInformation],
    [nop,
        local(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
        local(l_recordEnum, send(l_recordStore, jm_enumerateRecords, [sf('JcNullRecordFilter', 'NULL_RECORD_FILTER'), sf('JcNullRecordComparator', 'NULL_RECORD_COMPARATOR'), true])),
        local(l_hashtable, null),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_id, 0),
        while(send(l_recordEnum, jm_hasNextElement, []), [
            set(l_id, send(l_recordEnum, jm_nextRecordId, [])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_persistanceStrings), f_LOADING_ID)]), jm_appendint, [l_id]), jm_toString, []), this, fld(fld(this, f_persistanceStrings), f_LOAD_ALL)])),
            set(l_hashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
            do(send(fld(this, f_valueList), jm_add, [l_hashtable])),
            do(send(fld(this, f_idList), jm_add, [send(l_smallIntegerSingletonFactory, jm_getAt, [l_id])]))]),
        do(send(l_recordStore, jm_closeRecordStore, []))]).

    
jmethod('JcInputPersistance', i, jm_save, [l_abeClientInformation, l_hashtable],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_persistanceStrings), f_NOT_SAVING)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_hashtable])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_SAVE)])),
        local(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
        local(l_gameActionInput, null),
        local(l_list, null),
        local(l_input, null),
        local(l_inputObjectArray, send(fld(this, f_hashtableUtil), jm_getKeysAsArray, [l_hashtable])),
        local(l_size, alen(l_inputObjectArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_gameActionInput, idx(l_inputObjectArray, l_index)),
            set(l_list, send(l_hashtable, jm_get, [idx(l_inputObjectArray, l_index)])),
            for([local(l_index2, 0)], cmp(lt, l_index2, send(l_list, jm_size, [])), [do(pre(l_index2, i, 1))], [
                set(l_input, send(l_list, jm_get, [l_index2]))])]),
        do(send(l_recordStore, jm_closeRecordStore, []))]).

