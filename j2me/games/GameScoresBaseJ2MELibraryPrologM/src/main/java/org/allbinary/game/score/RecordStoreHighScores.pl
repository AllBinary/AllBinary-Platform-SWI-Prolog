% Generated Code Do Not Modify

jclass('JcRecordStoreHighScores', 'JcHighScores', [], [f_logUtil = null, f_commonStrings = null, f_platformRecordIdUtil = null, f_tsUtil = null, f_RECORD_ID = null, f_MAXHIGHSCORES = 0, f_gameInfo = null, f_abeClientInformation = null, f_recordComparatorInterface = null], ['hashTable' = null], 'org.allbinary.game.score', class).

jmethod('JcRecordStoreHighScores', s, jclinit, [],
    [nop,
        do(scall('JcHighScores', jclinit, [])),
        set(sf('JcRecordStoreHighScores', 'hashTable'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcRecordStoreHighScores', s, jnew, [l_abeClientInformation, l_gameInfo, l_name, l_heading, l_columnTwoHeading, l_recordComparatorInterface],
    [ret(alloc('JcRecordStoreHighScores', jinit_JcRecordStoreHighScores, [l_abeClientInformation, l_gameInfo, l_name, l_heading, l_columnTwoHeading, l_recordComparatorInterface], false))]).

jmethod('JcRecordStoreHighScores', i, jinit_JcRecordStoreHighScores, [l_abeClientInformation, l_gameInfo, l_name, l_heading, l_columnTwoHeading, l_recordComparatorInterface],
    [nop,
        do(nv(this, 'JcHighScores', jinit_JcHighScores, [l_name, l_heading, l_columnTwoHeading])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_platformRecordIdUtil), scall('JcPlatformRecordIdUtil', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_RECORD_ID), "_HS"),
        set(fld(this, f_MAXHIGHSCORES), 100),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        set(fld(this, f_gameInfo), l_gameInfo),
        set(fld(this, f_recordComparatorInterface), l_recordComparatorInterface),
        do(send(this, jm_load, []))]).

    
jmethod('JcRecordStoreHighScores', s, jm_getInstance, [l_abeClientInformation, l_gameInfo, l_highScoreName, l_heading, l_columnTwoHeading, l_recordComparatorInterface],
    [nop,
        local(l_highScoresCanBeNull, send(sf('JcRecordStoreHighScores', 'hashTable'), jm_get, [l_highScoreName])),
        if(eq(l_highScoresCanBeNull, null), [
            local(l_highScores, new('JcRecordStoreHighScores', [l_abeClientInformation, l_gameInfo, l_highScoreName, l_heading, l_columnTwoHeading, l_recordComparatorInterface])),
            do(send(sf('JcRecordStoreHighScores', 'hashTable'), jm_put, [send(l_highScores, jm_getName, []), l_highScores])),
            ret(l_highScores)], []),
        ret(l_highScoresCanBeNull)]).

    
jmethod('JcRecordStoreHighScores', i, jm_getRecordId, [l_abeClientInformation],
    [nop,
        ret(send(fld(this, f_platformRecordIdUtil), jm_getRecordId, [l_abeClientInformation, send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_UNDERSCORE)]), jm_append, [send(this, jm_getName, [])]), jm_append, [fld(this, f_RECORD_ID)]), jm_toString, [])]))]).

    
jmethod('JcRecordStoreHighScores', i, jm_addHighScore, [l_newHighScore],
    [nop,
        if(any([and(ne(l_newHighScore, null), not(inst(l_newHighScore, 'JcHighScore')))]), [ret(sup(this, 'JcHighScores', jm_addHighScore, [l_newHighScore]))], []),
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Adding HighScore: "]), jm_appendlong, [send(l_newHighScore, jm_getScore, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_ADD)])),
            if(send(this, jm_isTooManyHighScores, []), [
                do(send(fld(this, f_logUtil), jm_putF, ["Removing Lowest Score", this, fld(fld(this, f_commonStrings), f_ADD)])),
                do(send(this, jm_removeLowestHighScore, []))], []),
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [fld(this, f_abeClientInformation)]), true])),
            local(l_highScoreBytes, send(l_newHighScore, jm_getAsBytes, [])),
            local(l_recordId, send(l_recordStore, jm_addRecord, [l_highScoreBytes, 0, alen(l_highScoreBytes)])),
            do(send(this, jm_load, []))], [c(['JcRecordStoreException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD), l_e]))]), c(['JcIOException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD), l_e]))]), c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD), l_e]))])], [
            try([
                if(ne(l_recordStore, null), [
                    do(scall('JcPreLogUtil', jm_put, ["Closing RecordStore", this, fld(fld(this, f_commonStrings), f_ADD)])),
                    do(send(l_recordStore, jm_closeRecordStore, []))], [])], [c(['JcRecordStoreException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD), l_e]))])], none)])]).

    
jmethod('JcRecordStoreHighScores', i, jm_removeLowestHighScore, [],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [fld(this, f_abeClientInformation)]), true])),
            local(l_recordEnum, send(l_recordStore, jm_enumerateRecords, [sf('JcNullRecordFilter', 'NULL_RECORD_FILTER'), sf('JcNullRecordComparator', 'NULL_RECORD_COMPARATOR'), true])),
            local(l_scoreComparator, fld(this, f_recordComparatorInterface)),
            local(l_bestHighScore, new('JcHighScore', [neg(i, 1), "none", sf('JcGameInfo', 'NONE'), send(l_scoreComparator, jm_getBestScore, [])])),
            local(l_recordAsBytes, null),
            local(l_byteArrayInputStream, null),
            local(l_inputStream, null),
            while(send(l_recordEnum, jm_hasNextElement, []), [
                local(l_id, send(l_recordEnum, jm_nextRecordId, [])),
                set(l_recordAsBytes, send(fld(this, f_tsUtil), jm_getRecord, [l_recordStore, l_id])),
                if(ne(l_recordAsBytes, null), [
                    set(l_byteArrayInputStream, new('JcByteArrayInputStream', [l_recordAsBytes])),
                    set(l_inputStream, new('JcDataInputStream', [l_byteArrayInputStream])),
                    local(l_name, send(l_inputStream, jm_readUTF, [])),
                    local(l_nextScore, send(l_inputStream, jm_readLong, [])),
                    local(l_nextCurrentHighScore, new('JcHighScore', [l_id, l_name, sf('JcGameInfo', 'NONE'), l_nextScore])),
                    if(eq(send(fld(this, f_recordComparatorInterface), jm_compare, [send(l_nextCurrentHighScore, jm_getAsBytes, []), send(l_bestHighScore, jm_getAsBytes, [])]), sf('JcRecordComparator', 'FOLLOWS')), [
                        set(l_bestHighScore, l_nextCurrentHighScore)], [])], [])]),
            if(ne(send(l_bestHighScore, jm_getId, []), neg(i, 1)), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Removing Lowest HighScore: "]), jm_appendlong, [send(l_bestHighScore, jm_getScore, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_LOAD)])),
                do(send(l_recordStore, jm_deleteRecord, [send(l_bestHighScore, jm_getId, [])]))], [])], [c(['JcRecordStoreException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removeLowestHighScore", l_e]))]), c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removeLowestHighScore", l_e]))])], [
            try([
                if(ne(l_recordStore, null), [
                    do(scall('JcPreLogUtil', jm_put, ["Closing RecordStore", this, "removeLowestHighScore"])),
                    do(send(l_recordStore, jm_closeRecordStore, []))], [])], [c(['JcRecordStoreException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removeLowestHighScore", l_e]))])], none)])]).

    
jmethod('JcRecordStoreHighScores', i, jm_load, [],
    [nop,
        local(l_recordStore, sf('JcNullRecordStore', 'NULL_RECORD_STORE')),
        try([
            set(l_recordStore, scall('JcRecordStore', jm_openRecordStore, [send(this, jm_getRecordId, [fld(this, f_abeClientInformation)]), true])),
            do(send(this, jm_setList, [new('JcBasicArrayListD', [])])),
            local(l_recordEnum, send(l_recordStore, jm_enumerateRecords, [sf('JcNullRecordFilter', 'NULL_RECORD_FILTER'), sf('JcNullRecordComparator', 'NULL_RECORD_COMPARATOR'), true])),
            local(l_recordAsBytes, null),
            local(l_byteArrayInputStream, null),
            local(l_inputStream, null),
            while(send(l_recordEnum, jm_hasNextElement, []), [
                local(l_id, send(l_recordEnum, jm_nextRecordId, [])),
                set(l_recordAsBytes, send(fld(this, f_tsUtil), jm_getRecord, [l_recordStore, l_id])),
                if(ne(l_recordAsBytes, null), [
                    set(l_byteArrayInputStream, new('JcByteArrayInputStream', [l_recordAsBytes])),
                    set(l_inputStream, new('JcDataInputStream', [l_byteArrayInputStream])),
                    try([
                        local(l_name, send(l_inputStream, jm_readUTF, [])),
                        local(l_score, send(l_inputStream, jm_readLong, [])),
                        local(l_newHighScore, new('JcHighScore', [l_id, l_name, sf('JcGameInfo', 'NONE'), l_score])),
                        local(l_list, send(this, jm_getList, [])),
                        local(l_size, send(l_list, jm_size, [])),
                        local(l_lastIndex, l_size),
                        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                            local(l_highScore, idx(fld(l_list, f_objectArray), l_index)),
                            if(eq(send(fld(this, f_recordComparatorInterface), jm_compare, [send(l_newHighScore, jm_getAsBytes, []), send(l_highScore, jm_getAsBytes, [])]), sf('JcRecordComparator', 'PRECEDES')), [
                                set(l_lastIndex, l_index),
                                break], [])]),
                        do(send(l_list, jm_addAt, [l_lastIndex, l_newHighScore]))], [c(['JcEOFException'], l_e, [
                        do(send(fld(this, f_logUtil), jm_put, ["EOF", this, fld(fld(this, f_commonStrings), f_LOAD), l_e])),
                        throw(l_e)])], none)], [])])], [c(['JcRecordStoreNotFoundException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["No High Scores", this, fld(fld(this, f_commonStrings), f_LOAD), l_e]))]), c(['JcRecordStoreException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_UNKNOWN), this, fld(fld(this, f_commonStrings), f_LOAD), l_e]))]), c(['JcIOException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_UNKNOWN), this, fld(fld(this, f_commonStrings), f_LOAD), l_e]))]), c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_UNKNOWN), this, fld(fld(this, f_commonStrings), f_LOAD), l_e]))])], [
            try([
                if(ne(l_recordStore, null), [
                    do(scall('JcPreLogUtil', jm_put, ["Closing RecordStore", this, fld(fld(this, f_commonStrings), f_LOAD)])),
                    do(send(l_recordStore, jm_closeRecordStore, []))], [])], [c(['JcRecordStoreException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_LOAD), l_e]))])], none)])]).

    
jmethod('JcRecordStoreHighScores', i, jm_isTooManyHighScores, [],
    [nop,
        if(and(ne(send(this, jm_getList, []), null), cmp(lt, send(send(this, jm_getList, []), jm_size, []), fld(this, f_MAXHIGHSCORES))), [
            ret(false)], [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["HighScores RecordStore Max Reached: "]), jm_appendint, [fld(this, f_MAXHIGHSCORES)]), jm_toString, []), this, "isTooManyHighScores"])),
            ret(true)])]).

    
jmethod('JcRecordStoreHighScores', i, jm_isBestScore, [l_newHighScore],
    [nop,
        if(any([and(ne(l_newHighScore, null), not(inst(l_newHighScore, 'JcHighScore')))]), [ret(sup(this, 'JcHighScores', jm_isBestScore, [l_newHighScore]))], []),
        try([
            if(not(send(this, jm_isTooManyHighScores, [])), [
                do(send(fld(this, f_logUtil), jm_putF, ["Slot Available for a High Score", this, "isBestScore"])),
                ret(true)], [
                local(l_list, send(this, jm_getList, [])),
                local(l_size, send(l_list, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_highScore, idx(fld(l_list, f_objectArray), l_index)),
                    if(eq(send(fld(this, f_recordComparatorInterface), jm_compare, [send(l_newHighScore, jm_getAsBytes, []), send(l_highScore, jm_getAsBytes, [])]), sf('JcRecordComparator', 'FOLLOWS')), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Obtained a High Score", this, "isBestScore"])),
                        ret(true)], [])])]),
            do(send(fld(this, f_logUtil), jm_putF, ["Not a High Score", this, "isBestScore"])),
            ret(false)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD), l_e])),
            throw(l_e)])], none)]).

    
jmethod('JcRecordStoreHighScores', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcHighScores', jm_toString, [])])),
        local(l_list, send(this, jm_getList, [])),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_highScore, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_stringBuffer, jm_append, [send(l_highScore, jm_getScoreString, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

