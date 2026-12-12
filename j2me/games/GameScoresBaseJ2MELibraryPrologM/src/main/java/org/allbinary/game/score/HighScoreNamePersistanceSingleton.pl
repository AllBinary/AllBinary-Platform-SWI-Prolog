% Generated Code Do Not Modify

jclass('JcHighScoreNamePersistanceSingleton', 'JObject', [], [f_logUtil = null, f_tsUtil = null, f_commonStrings = null, f_platformRecordIdUtil = null, f_RECORD_ID = null, f_name = null, f_nameBasicArrayList = null], ['SINGLETON' = null], 'org.allbinary.game.score', class).

jmethod('JcHighScoreNamePersistanceSingleton', s, jclinit, [],
    [nop,
        set(sf('JcHighScoreNamePersistanceSingleton', 'SINGLETON'), new('JcHighScoreNamePersistanceSingleton', []))]).

jmethod('JcHighScoreNamePersistanceSingleton', s, jnew, [],
    [ret(alloc('JcHighScoreNamePersistanceSingleton', jinit_JcHighScoreNamePersistanceSingleton, [], false))]).

jmethod('JcHighScoreNamePersistanceSingleton', i, jinit_JcHighScoreNamePersistanceSingleton, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_platformRecordIdUtil), scall('JcPlatformRecordIdUtil', jm_getInstance, [])),
        set(fld(this, f_RECORD_ID), "_SN"),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_nameBasicArrayList), new('JcBasicArrayListD', []))]).

    
jmethod('JcHighScoreNamePersistanceSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHighScoreNamePersistanceSingleton', 'SINGLETON'))]).

    
jmethod('JcHighScoreNamePersistanceSingleton', i, jm_clear, [],
    [nop,
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcHighScoreNamePersistanceSingleton', i, jm_deleteAll, [l_abeClientInformation, l_gameInfo],
    [nop,
        local(l_size, send(fld(this, f_nameBasicArrayList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_integer, idx(fld(fld(this, f_nameBasicArrayList), f_objectArray), l_index)),
            do(send(this, jm_delete, [l_abeClientInformation, l_gameInfo, send(l_integer, jm_intValue, [])]))]),
        do(send(this, jm_clear, []))]).

    
jmethod('JcHighScoreNamePersistanceSingleton', i, jm_getRecordId, [l_abeClientInformation],
    [nop,
        ret(send(fld(this, f_platformRecordIdUtil), jm_getRecordId, [l_abeClientInformation, fld(this, f_RECORD_ID)]))]).

    
jmethod('JcHighScoreNamePersistanceSingleton', i, jm_delete, [l_abeClientInformation, l_gameInfo, l_deleteId],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Deleting: "]), jm_appendint, [l_deleteId]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_delete)])),
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
            do(send(l_recordStore, jm_deleteRecord, [l_deleteId]))], [c(['JcException'], l_e, [
            throw(l_e)])], [
            if(ne(l_recordStore, null), [
                do(scall('JcPreLogUtil', jm_put, ["Closing RecordStore", this, fld(fld(this, f_commonStrings), f_delete)])),
                do(send(l_recordStore, jm_closeRecordStore, []))], [])])]).

    
jmethod('JcHighScoreNamePersistanceSingleton', i, jm_getIds, [],
    [nop,
        ret(fld(this, f_nameBasicArrayList))]).

    
jmethod('JcHighScoreNamePersistanceSingleton', i, jm_load, [l_abeClientInformation, l_gameInfo],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            if(eq(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)), [
                local(l_LOADING_ID, "Loading id: "),
                set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
                local(l_recordEnum, send(l_recordStore, jm_enumerateRecords, [sf('JcNullRecordFilter', 'NULL_RECORD_FILTER'), sf('JcNullRecordComparator', 'NULL_RECORD_COMPARATOR'), true])),
                local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
                local(l_recordAsBytes, null),
                local(l_byteArrayInputStream, null),
                local(l_inputStream, null),
                while(send(l_recordEnum, jm_hasNextElement, []), [
                    local(l_id, send(l_recordEnum, jm_nextRecordId, [])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [l_LOADING_ID]), jm_appendint, [l_id]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_LOAD)])),
                    set(l_recordAsBytes, send(fld(this, f_tsUtil), jm_getRecord, [l_recordStore, l_id])),
                    set(l_byteArrayInputStream, new('JcByteArrayInputStream', [l_recordAsBytes])),
                    set(l_inputStream, new('JcDataInputStream', [l_byteArrayInputStream])),
                    while(cmp(gt, send(l_inputStream, jm_available, []), 0), [
                        set(fld(this, f_name), send(l_inputStream, jm_readUTF, []))]),
                    do(send(fld(this, f_nameBasicArrayList), jm_add, [send(l_smallIntegerSingletonFactory, jm_getAt, [l_id])]))])], [])], [c(['JcException'], l_e, [
            do(send(this, jm_save, [l_abeClientInformation, l_gameInfo, fld(this, f_name)])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)]), jm_append, [send(scall('JcExceptionUtil', jm_getInstance, []), jm_getStackTrace, [l_e])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_LOAD)]))])], [
            try([
                if(ne(l_recordStore, null), [
                    do(scall('JcPreLogUtil', jm_put, ["Closing RecordStore", this, fld(fld(this, f_commonStrings), f_LOAD)])),
                    do(send(l_recordStore, jm_closeRecordStore, []))], [])], [c(['JcRecordStoreException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_LOAD), l_e]))])], none)]),
        ret(fld(this, f_name))]).

    
jmethod('JcHighScoreNamePersistanceSingleton', i, jm_save, [l_abeClientInformation, l_gameInfo, l_name],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Saving: "]), jm_append, [l_name]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_SAVE)])),
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
            local(l_byteArrayOutputStream, new('JcByteArrayOutputStream', [])),
            local(l_outputStream, new('JcDataOutputStream', [l_byteArrayOutputStream])),
            do(send(l_outputStream, jm_writeUTF, [l_name])),
            local(l_savedGameBytes, send(l_byteArrayOutputStream, jm_toByteArray, [])),
            do(send(l_recordStore, jm_addRecord, [l_savedGameBytes, 0, alen(l_savedGameBytes)])),
            set(fld(this, f_name), l_name)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_SAVE), l_e]))])], [
            try([
                if(ne(l_recordStore, null), [
                    do(scall('JcPreLogUtil', jm_put, ["Closing RecordStore", this, fld(fld(this, f_commonStrings), f_SAVE)])),
                    do(send(l_recordStore, jm_closeRecordStore, []))], [])], [c(['JcRecordStoreException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_SAVE), l_e]))])], none)])]).

