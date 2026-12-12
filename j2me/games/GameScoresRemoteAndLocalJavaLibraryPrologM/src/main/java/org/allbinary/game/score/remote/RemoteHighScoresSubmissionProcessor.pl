% Generated Code Do Not Modify

jclass('JcRemoteHighScoresSubmissionProcessor', 'JObject', ['JcRemoteHighScoresSubmissionProcessorInterface'], [f_logUtil = null, f_commonStrings = null, f_noCrypt = null], [], 'org.allbinary.game.score.remote', class).

jmethod('JcRemoteHighScoresSubmissionProcessor', s, jclinit, [],
    [nop]).

    
jmethod('JcRemoteHighScoresSubmissionProcessor', s, jnew, [],
    [ret(alloc('JcRemoteHighScoresSubmissionProcessor', jinit_JcRemoteHighScoresSubmissionProcessor, [], false))]).

jmethod('JcRemoteHighScoresSubmissionProcessor', i, jinit_JcRemoteHighScoresSubmissionProcessor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_noCrypt), new('JcNoCrypt', []))]).

    
jmethod('JcRemoteHighScoresSubmissionProcessor', i, jm_process, [l_remoteHighScores, l_abeClientInformation, l_highScore],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Begin Remote HighScores Submission", this, fld(fld(this, f_commonStrings), f_PROCESS)])),
            local(l_gameInfoData, scall('JcGameInfoData', jm_getInstance, [])),
            local(l_hashtable, send(l_abeClientInformation, jm_toHashtable, [])),
            do(send(scall('JcHashtableUtil', jm_getInstance, []), jm_putAll, [send(send(l_highScore, jm_getGameInfo, []), jm_toHashtable, []), l_hashtable])),
            do(send(l_hashtable, jm_put, [fld(scall('JcRemoteHighScoresData', jm_getInstance, []), f_CUSTOMER_USER_NAME), "None"])),
            do(send(l_hashtable, jm_put, [fld(scall('JcRemoteHighScoresData', jm_getInstance, []), f_DISPLAY_NAME), send(l_highScore, jm_getName, [])])),
            do(send(l_hashtable, jm_put, [fld(l_gameInfoData, f_SOFTWARE_INFORMATION), send(send(l_remoteHighScores, jm_getSoftwareInformation, []), jm_toString, [])])),
            do(send(l_hashtable, jm_put, [fld(l_remoteHighScores, f_ASCENDING), send(send(l_remoteHighScores, jm_getAscending, []), jm_toString, [])])),
            local(l_displayInfoSingleton, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
            do(send(l_hashtable, jm_put, [fld(l_displayInfoSingleton, f_ORIENTATION), send(scall('JcBooleanFactory', jm_getInstance, []), jm_toStringb, [send(l_displayInfoSingleton, jm_isPortrait, [])])])),
            do(send(l_hashtable, jm_put, [fld(scall('JcRemoteHighScoresData', jm_getInstance, []), f_GAME_CONFIGURATION), send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_toString, [])])),
            do(send(l_hashtable, jm_put, [fld(scall('JcRemoteHighScoresData', jm_getInstance, []), f_SCORE), str(send(l_highScore, jm_getScore, []))])),
            if(sf('JcXmlRpcAbeClient', 'isOnline'), [
                local(l_resultHashtable, send(new('JcXmlRpcRemoteHighScoresClient', [l_abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process"]), jm_get, [l_hashtable, fld(this, f_noCrypt)])),
                do(send(l_remoteHighScores, jm_update, [l_resultHashtable]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

