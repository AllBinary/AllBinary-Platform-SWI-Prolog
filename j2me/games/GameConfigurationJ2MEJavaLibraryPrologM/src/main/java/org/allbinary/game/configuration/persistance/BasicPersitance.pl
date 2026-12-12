% Generated Code Do Not Modify

jclass('JcBasicPersitance', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_persistanceStrings = null, f_platformRecordIdUtil = null, f_recordId = null, f_valueList = null, f_idList = null], [], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcBasicPersitance', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicPersitance', s, jnew, [l_recordId],
    [ret(alloc('JcBasicPersitance', jinit_JcBasicPersitance, [l_recordId], false))]).

jmethod('JcBasicPersitance', i, jinit_JcBasicPersitance, [l_recordId],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_persistanceStrings), scall('JcPersistanceStrings', jm_getInstance, [])),
        set(fld(this, f_platformRecordIdUtil), scall('JcPlatformRecordIdUtil', jm_getInstance, [])),
        set(fld(this, f_valueList), new('JcBasicArrayListD', [])),
        set(fld(this, f_idList), new('JcBasicArrayListD', [])),
        set(fld(this, f_recordId), l_recordId)]).

    
jmethod('JcBasicPersitance', i, jm_deleteRecoreStore, [l_abeClientInformation],
    [nop,
        do(scall('JcRecordStore', jm_deleteRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation])]))]).

    
jmethod('JcBasicPersitance', i, jm_deleteAll, [l_abeClientInformation],
    [nop,
        local(l_size, send(fld(this, f_idList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_integer, idx(fld(fld(this, f_idList), f_objectArray), l_index)),
            do(send(this, jm_delete, [l_abeClientInformation, send(l_integer, jm_intValue, [])]))]),
        do(send(this, jm_clear, []))]).

    
jmethod('JcBasicPersitance', i, jm_delete, [l_abeClientInformation, l_deleteId],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_persistanceStrings), f_DELETING_WITH_ID)]), jm_appendint, [l_deleteId]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_delete)])),
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
            do(send(l_recordStore, jm_deleteRecord, [l_deleteId]))], [c(['JcException'], l_e, [
            throw(l_e)])], [
            if(ne(l_recordStore, null), [
                do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_persistanceStrings), f_CLOSING_RECORDSTORE), this, fld(fld(this, f_commonStrings), f_delete)])),
                do(send(l_recordStore, jm_closeRecordStore, []))], [])])]).

    
jmethod('JcBasicPersitance', i, jm_getRecordId, [l_abeClientInformation],
    [nop,
        ret(send(fld(this, f_platformRecordIdUtil), jm_getRecordId, [l_abeClientInformation, fld(this, f_recordId)]))]).

    
jmethod('JcBasicPersitance', i, jm_getList, [],
    [nop,
        ret(fld(this, f_valueList))]).

    
jmethod('JcBasicPersitance', i, jm_getIds, [],
    [nop,
        ret(fld(this, f_idList))]).

    
jmethod('JcBasicPersitance', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_valueList), jm_clear, [])),
        do(send(fld(this, f_idList), jm_clear, []))]).

