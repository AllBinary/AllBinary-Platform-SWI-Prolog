% Generated Code Do Not Modify

jclass('JcRemoteHighScores', 'JcHighScores', [], [f_logUtil = null, f_enumerationUtil = null, f_abeClientInformation = null, f_softwareInformation = null, f_ascending = null, f_ASCENDING = null], ['hashTable' = null], 'org.allbinary.game.score.remote', class).

jmethod('JcRemoteHighScores', s, jclinit, [],
    [nop,
        do(scall('JcHighScores', jclinit, [])),
        set(sf('JcRemoteHighScores', 'hashTable'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcRemoteHighScores', s, jnew, [l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_ascending, l_preload],
    [ret(alloc('JcRemoteHighScores', jinit_JcRemoteHighScores, [l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_ascending, l_preload], false))]).

jmethod('JcRemoteHighScores', i, jinit_JcRemoteHighScores, [l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_ascending, l_preload],
    [nop,
        do(nv(this, 'JcHighScores', jinit_JcHighScores, [send(l_gameInfo, jm_toString, []), l_heading, l_columnTwoHeading])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, [])),
        set(fld(this, f_ASCENDING), "ASCENDING"),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        set(fld(this, f_softwareInformation), l_softwareInformation),
        do(send(this, jm_setAscending, [l_ascending])),
        if(l_preload, [
            do(send(scall('JcRemoteHighScoresProcessorFactory', jm_getInstance, []), jm_process, [this, fld(this, f_abeClientInformation), l_gameInfo]))], [])]).

    
jmethod('JcRemoteHighScores', s, jm_getInstance, [l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending],
    [nop,
        ret(scall('JcRemoteHighScores', jm_getInstancePreload, [l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, true]))]).

    
jmethod('JcRemoteHighScores', s, jm_getInstancePreload, [l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_highScores, send(sf('JcRemoteHighScores', 'hashTable'), jm_get, [l_gameInfo])),
            if(eq(l_highScores, null), [
                set(l_highScores, new('JcRemoteHighScores', [l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload])),
                do(send(sf('JcRemoteHighScores', 'hashTable'), jm_put, [l_gameInfo, l_highScores]))], []),
            ret(l_highScores)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), scall('JcRemoteErrorHighScoresSingletonFactory', jm_getInstance, []), fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(scall('JcRemoteErrorHighScoresSingletonFactory', jm_getInstance, []))])], none)]).

    
jmethod('JcRemoteHighScores', i, jm_addHighScore, [l_newHighScore],
    [nop,
        if(any([and(ne(l_newHighScore, null), not(inst(l_newHighScore, 'JcHighScore')))]), [ret(sup(this, 'JcHighScores', jm_addHighScore, [l_newHighScore]))], []),
        do(send(scall('JcRemoteHighScoresSubmissionProcessorFactory', jm_getInstance, []), jm_process, [this, fld(this, f_abeClientInformation), l_newHighScore]))]).

    
jmethod('JcRemoteHighScores', i, jm_update, [l_hashtable],
    [nop,
        do(send(send(this, jm_getList, []), jm_clear, [])),
        local(l_vector, send(l_hashtable, jm_get, [fld(scall('JcRemoteHighScoresData', jm_getInstance, []), f_HIGH_SCORES)])),
        if(ne(l_vector, null), [
            local(l_size, send(l_vector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_highScoreVector, send(l_vector, jm_get, [l_index])),
                local(l_displayName, send(l_highScoreVector, jm_get, [0])),
                local(l_score, send(l_highScoreVector, jm_get, [1])),
                local(l_longScore, scall('JcLong', jm_parseLong, [l_score])),
                local(l_highScore, new('JcHighScore', [neg(i, 1), l_displayName, null, l_longScore])),
                do(send(send(this, jm_getList, []), jm_add, [l_highScore]))])], [
            local(l_NEXT_ELEMENT, send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)]), jm_append, ["Element: "]), jm_toString, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            local(l_enumeration, send(l_hashtable, jm_elements, [])),
            local(l_nextElement, null),
            while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
                set(l_nextElement, send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(l_NEXT_ELEMENT), str(l_nextElement)), this, fld(l_commonStrings, f_PROCESS)]))])])]).

    
jmethod('JcRemoteHighScores', i, jm_setAscending, [l_ascending],
    [nop,
        set(fld(this, f_ascending), l_ascending)]).

    
jmethod('JcRemoteHighScores', i, jm_getAscending, [],
    [nop,
        ret(fld(this, f_ascending))]).

    
jmethod('JcRemoteHighScores', i, jm_getSoftwareInformation, [],
    [nop,
        ret(fld(this, f_softwareInformation))]).

