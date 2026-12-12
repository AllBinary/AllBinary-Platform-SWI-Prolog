% Generated Code Do Not Modify

jclass('JcKeyValuePersistance', 'JcBasicPersitance', [], [f_tsUtil = null], [], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcKeyValuePersistance', s, jclinit, [],
    [nop,
        do(scall('JcBasicPersitance', jclinit, []))]).

    
jmethod('JcKeyValuePersistance', s, jnew, [l_recordId],
    [ret(alloc('JcKeyValuePersistance', jinit_JcKeyValuePersistance, [l_recordId], false))]).

jmethod('JcKeyValuePersistance', i, jinit_JcKeyValuePersistance, [l_recordId],
    [nop,
        do(nv(this, 'JcBasicPersitance', jinit_JcBasicPersitance, [l_recordId])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, []))]).

    
jmethod('JcKeyValuePersistance', i, jm_loadAll, [l_abeClientInformation],
    [nop,
        do(send(this, jm_loadAllSize, [l_abeClientInformation, 1]))]).

    
jmethod('JcKeyValuePersistance', i, jm_loadAllSize, [l_abeClientInformation, l_size],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
            local(l_recordEnum, send(l_recordStore, jm_enumerateRecords, [sf('JcNullRecordFilter', 'NULL_RECORD_FILTER'), sf('JcNullRecordComparator', 'NULL_RECORD_COMPARATOR'), true])),
            local(l_hashtable, null),
            local(l_name, null),
            local(l_value, null),
            local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_recordAsBytes, null),
            local(l_byteArrayInputStream, null),
            local(l_inputStream, null),
            while(send(l_recordEnum, jm_hasNextElement, []), [
                local(l_id, send(l_recordEnum, jm_nextRecordId, [])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_persistanceStrings), f_LOADING_ID)]), jm_appendint, [l_id]), jm_toString, []), this, fld(fld(this, f_persistanceStrings), f_LOAD_ALL)])),
                set(l_recordAsBytes, send(fld(this, f_tsUtil), jm_getRecord, [l_recordStore, l_id])),
                if(ne(l_recordAsBytes, null), [
                    set(l_byteArrayInputStream, new('JcByteArrayInputStream', [l_recordAsBytes])),
                    set(l_inputStream, new('JcDataInputStream', [l_byteArrayInputStream])),
                    set(l_hashtable, new('JcABHashtable', [])),
                    for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                        set(l_name, send(l_inputStream, jm_readUTF, [])),
                        do(send(l_inputStream, jm_readUTF, [])),
                        set(l_value, send(l_inputStream, jm_readUTF, [])),
                        do(send(l_hashtable, jm_put, [l_name, l_value]))]),
                    do(send(fld(this, f_valueList), jm_add, [l_hashtable])),
                    do(send(fld(this, f_idList), jm_add, [send(l_smallIntegerSingletonFactory, jm_getAt, [l_id])]))], [])])], [c(['JcException'], l_e, [
            throw(l_e)])], [
            if(ne(l_recordStore, null), [
                do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_persistanceStrings), f_CLOSING_RECORDSTORE), this, fld(fld(this, f_persistanceStrings), f_LOAD_ALL)])),
                do(send(l_recordStore, jm_closeRecordStore, []))], [])])]).

    
jmethod('JcKeyValuePersistance', i, jm_save, [l_abeClientInformation, l_hashtable],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_persistanceStrings), f_SAVING)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_hashtable])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_SAVE)])),
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
            local(l_byteArrayOutputStream, new('JcByteArrayOutputStream', [])),
            local(l_outputStream, new('JcDataOutputStream', [l_byteArrayOutputStream])),
            local(l_value, null),
            local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
            local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_hashtable])),
            local(l_anyType, null),
            local(l_size, alen(l_objectArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_outputStream, jm_writeUTF, [idx(l_objectArray, l_index)])),
                do(send(l_outputStream, jm_writeUTF, [fld(l_commonSeps, f_EQUALS)])),
                set(l_anyType, idx(l_objectArray, l_index)),
                set(l_value, send(l_hashtable, jm_get, [l_anyType])),
                do(send(l_outputStream, jm_writeUTF, [l_value]))]),
            local(l_tsUtil, scall('JcTsUtil', jm_getInstance, [])),
            local(l_savedGameBytes, send(l_tsUtil, jm_getByteArray, [send(l_byteArrayOutputStream, jm_toString, [])])),
            do(send(l_recordStore, jm_addRecord, [l_savedGameBytes, 0, alen(l_savedGameBytes)]))], [c(['JcException'], l_e, [
            throw(l_e)])], [
            if(ne(l_recordStore, null), [
                do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_persistanceStrings), f_CLOSING_RECORDSTORE), this, fld(fld(this, f_commonStrings), f_SAVE)])),
                do(send(l_recordStore, jm_closeRecordStore, []))], [])])]).

    
jmethod('JcKeyValuePersistance', i, jm_get, [l_index],
    [nop,
        local(l_hashtable, idx(fld(fld(this, f_valueList), f_objectArray), l_index)),
        ret(l_hashtable)]).

