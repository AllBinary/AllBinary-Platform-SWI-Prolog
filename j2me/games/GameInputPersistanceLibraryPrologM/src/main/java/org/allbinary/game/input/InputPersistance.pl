% Generated Code Do Not Modify

jclass('JcInputPersistance', 'JcBasicPersitance', [], [f_tsUtil = null, f_hashtableUtil = null], [], 'org.allbinary.game.input', class).

jmethod('JcInputPersistance', s, jclinit, [],
    [nop,
        do(scall('JcBasicPersitance', jclinit, []))]).

    
jmethod('JcInputPersistance', s, jnew, [l_name],
    [ret(alloc('JcInputPersistance', jinit_JcInputPersistance, [l_name], false))]).

jmethod('JcInputPersistance', i, jinit_JcInputPersistance, [l_name],
    [nop,
        do(nv(this, 'JcBasicPersitance', jinit_JcBasicPersitance, [l_name])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_hashtableUtil), scall('JcHashtableUtil', jm_getInstance, []))]).

    
jmethod('JcInputPersistance', i, jm_loadAll, [l_abeClientInformation],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
            local(l_recordEnum, send(l_recordStore, jm_enumerateRecords, [sf('JcNullRecordFilter', 'NULL_RECORD_FILTER'), sf('JcNullRecordComparator', 'NULL_RECORD_COMPARATOR'), true])),
            local(l_gameActionInputId, 0),
            local(l_inputId, 0),
            local(l_gameActionInput, null),
            local(l_input, null),
            local(l_hashtable, null),
            local(l_gameKeyFactory, scall('JcGameKeyMappingFactory', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
            local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
            local(l_stdUtil, scall('JcStdUtil', jm_getInstance, [])),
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
                    set(l_hashtable, send(l_stdUtil, jm_createHashtable, [])),
                    local(l_value, 0),
                    while(cmp(gt, send(l_inputStream, jm_available, []), 0), [
                        local(l_gameActionInputIdAsString, send(l_inputStream, jm_readUTF, [])),
                        set(l_value, scall('JcInteger', jm_parseInt, [l_gameActionInputIdAsString])),
                        set(l_gameActionInputId, conv(l, l_value)),
                        do(send(l_inputStream, jm_readUTF, [])),
                        set(l_value, scall('JcInteger', jm_parseInt, [send(l_inputStream, jm_readUTF, [])])),
                        set(l_inputId, conv(l, l_value)),
                        set(l_gameActionInput, send(l_gameKeyFactory, jm_getGameKey, [conv(i, l_gameActionInputId)])),
                        set(l_input, send(l_inputFactory, jm_getInstanceById, [conv(i, l_inputId)])),
                        if(or(eq(l_input, fld(l_inputFactory, f_NO_INPUT)), eq(l_gameActionInput, null)), [
                            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                            if(eq(l_input, fld(l_inputFactory, f_NO_INPUT)), [
                                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_persistanceStrings), f_ERROR_LOADING_ID)])),
                                do(send(l_stringBuffer, jm_appendlong, [l_inputId])),
                                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_persistanceStrings), f_GAME_ACTION_INPUT)])),
                                do(send(l_stringBuffer, jm_appendlong, [l_gameActionInputId])),
                                do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_persistanceStrings), f_LOAD_ALL)]))], []),
                            if(eq(l_gameActionInput, null), [
                                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_persistanceStrings), f_ERROR_LOADING)])),
                                do(send(l_stringBuffer, jm_appendlong, [l_gameActionInputId])),
                                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_persistanceStrings), f_ID)])),
                                do(send(l_stringBuffer, jm_appendlong, [l_inputId])),
                                do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_persistanceStrings), f_LOAD_ALL)]))], [])], []),
                        do(send(l_hashtable, jm_put, [l_input, l_gameActionInput]))]),
                    do(send(fld(this, f_valueList), jm_add, [l_hashtable])),
                    do(send(fld(this, f_idList), jm_add, [send(l_smallIntegerSingletonFactory, jm_getAt, [l_id])]))], [])])], [c(['JcException'], l_e, [
            throw(l_e)])], [
            if(ne(l_recordStore, null), [
                do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_persistanceStrings), f_CLOSING_RECORDSTORE), this, fld(fld(this, f_persistanceStrings), f_LOAD_ALL)])),
                do(send(l_recordStore, jm_closeRecordStore, []))], [])])]).

    
jmethod('JcInputPersistance', i, jm_save, [l_abeClientInformation, l_hashtable],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(l_stringBuffer, jm_append, [fld(fld(this, f_persistanceStrings), f_SAVING)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_hashtable])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_SAVE)])),
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [l_abeClientInformation]), true])),
            local(l_byteArrayOutputStream, new('JcByteArrayOutputStream', [])),
            local(l_outputStream, new('JcDataOutputStream', [l_byteArrayOutputStream])),
            local(l_gameActionInput, null),
            local(l_list, null),
            local(l_input, null),
            local(l_savedGameBytes, null),
            local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
            local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
            local(l_inputObjectArray, send(fld(this, f_hashtableUtil), jm_getKeysAsArray, [l_hashtable])),
            local(l_size, alen(l_inputObjectArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_gameActionInput, idx(l_inputObjectArray, l_index)),
                set(l_list, send(l_hashtable, jm_get, [idx(l_inputObjectArray, l_index)])),
                for([local(l_index2, 0)], cmp(lt, l_index2, send(l_list, jm_size, [])), [do(pre(l_index2, i, 1))], [
                    local(l_gameActionInputIdAsString, send(send(l_smallIntegerSingletonFactory, jm_getAt, [send(l_gameActionInput, jm_getId, [])]), jm_toString, [])),
                    do(send(l_outputStream, jm_writeUTF, [l_gameActionInputIdAsString])),
                    do(send(l_outputStream, jm_writeUTF, [fld(l_commonSeps, f_EQUALS)])),
                    set(l_input, idx(fld(l_list, f_objectArray), l_index2)),
                    local(l_inputIdAsString, send(send(l_smallIntegerSingletonFactory, jm_getAt, [send(l_input, jm_getId, [])]), jm_toString, [])),
                    do(send(l_outputStream, jm_writeUTF, [l_inputIdAsString]))])]),
            set(l_savedGameBytes, send(l_byteArrayOutputStream, jm_toByteArray, [])),
            do(send(l_recordStore, jm_addRecord, [l_savedGameBytes, 0, alen(l_savedGameBytes)]))], [c(['JcException'], l_e, [
            throw(l_e)])], [
            if(ne(l_recordStore, null), [
                do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_persistanceStrings), f_CLOSING_RECORDSTORE), this, fld(fld(this, f_commonStrings), f_SAVE)])),
                do(send(l_recordStore, jm_closeRecordStore, []))], [])])]).

