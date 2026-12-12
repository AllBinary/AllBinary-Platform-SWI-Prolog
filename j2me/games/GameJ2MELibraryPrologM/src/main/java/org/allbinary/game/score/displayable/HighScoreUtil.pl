% Generated Code Do Not Modify

jclass('JcHighScoreUtil', 'JObject', ['JcHighScoresResultsListener'], [f_logUtil = null, f_commonStrings = null, f_highScoresFactoryInterface = null, f_highScoresArray = null, f_highScore = null, f_abeClientInformation = null, f_gameInfo = null, f_highScoresHelper = null, f_firstTime = false], ['SUBMIT_TEXTBOX_COMMAND' = null], 'org.allbinary.game.score.displayable', class).

jmethod('JcHighScoreUtil', s, jclinit, [],
    [nop,
        set(sf('JcHighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND'), new('JcCommand', ["Submit", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1]))]).

    
jmethod('JcHighScoreUtil', s, jnew, [l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore],
    [ret(alloc('JcHighScoreUtil', jinit_JcHighScoreUtil, [l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore], false))]).

jmethod('JcHighScoreUtil', i, jinit_JcHighScoreUtil, [l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_firstTime), true),
        set(fld(this, f_highScoresFactoryInterface), l_highScoresFactoryInterface),
        set(fld(this, f_highScoresHelper), l_highScoresHelper),
        set(fld(this, f_highScoresArray), send(fld(this, f_highScoresHelper), jm_getHighScoresArray, [])),
        set(fld(this, f_highScore), l_highScore),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        set(fld(this, f_gameInfo), l_gameInfo)]).

    
jmethod('JcHighScoreUtil', i, jm_setHighScoresArray, [l_highScoresArray],
    [nop,
        set(fld(this, f_highScoresArray), l_highScoresArray),
        set(fld(this, f_firstTime), false),
        do(send(this, jm_saveHighScore, []))]).

    
jmethod('JcHighScoreUtil', i, jm_update, [l_name],
    [nop,
        do(send(scall('JcHighScoreNamePersistanceSingleton', jm_getInstance, []), jm_save, [fld(this, f_abeClientInformation), fld(this, f_gameInfo), l_name])),
        do(send(fld(this, f_highScore), jm_setName, [l_name]))]).

    
jmethod('JcHighScoreUtil', i, jm_saveHighScore, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_highScore)])]), jm_toString, []), this, "saveHighScore"])),
        local(l_size, alen(fld(this, f_highScoresArray))),
        if(and(fld(this, f_firstTime), eq(l_size, 0)), [
            do(send(fld(this, f_logUtil), jm_putF, ["Games canvas did not give us any HighScores", this, "saveHighScore"])),
            do(send(fld(this, f_highScoresFactoryInterface), jm_fetchHighScores, [fld(this, f_gameInfo), this])),
            ret], []),
        local(l_highScores, null),
        local(l_highScoresAsString, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_highScores, idx(fld(this, f_highScoresArray), l_index)),
            do(send(l_highScores, jm_addHighScore, [fld(this, f_highScore)])),
            set(l_highScoresAsString, send(l_highScores, jm_toString, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Added/Adding Score: "]), jm_append, [l_highScoresAsString]), jm_toString, []), this, "saveHighScore"]))]),
        do(send(fld(this, f_highScoresHelper), jm_setHighScoresArray, [fld(this, f_highScoresArray)]))]).

    
jmethod('JcHighScoreUtil', i, jm_submit, [l_myCanvas],
    [nop,
        local(l_commandListener, send(l_myCanvas, jm_getCustomCommandListener, [])),
        do(send(l_commandListener, jm_commandAction, [sf('JcHighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND'), l_myCanvas]))]).

