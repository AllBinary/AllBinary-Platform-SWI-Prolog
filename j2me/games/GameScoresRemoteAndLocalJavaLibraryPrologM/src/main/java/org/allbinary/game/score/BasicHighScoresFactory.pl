% Generated Code Do Not Modify

jclass('JcBasicHighScoresFactory', 'JcHighScoresBase', [], [f_logUtil = null, f_abeClientInformation = null, f_softwareInformation = null, f_highScoresArray = null, f_TOP = null, f_SCORES = null, f_PERSONAL_HIGH_SCORES = null, f_WORLD_TOP_SCORES = null, f_FETCH = null], [], 'org.allbinary.game.score', class).

jmethod('JcBasicHighScoresFactory', s, jclinit, [],
    [nop,
        do(scall('JcHighScoresBase', jclinit, []))]).

    
jmethod('JcBasicHighScoresFactory', s, jnew, [l_abeClientInformation, l_softwareInformation],
    [ret(alloc('JcBasicHighScoresFactory', jinit_JcBasicHighScoresFactory, [l_abeClientInformation, l_softwareInformation], false))]).

jmethod('JcBasicHighScoresFactory', i, jinit_JcBasicHighScoresFactory, [l_abeClientInformation, l_softwareInformation],
    [nop,
        do(nv(this, 'JcHighScoresBase', jinit_JcHighScoresBase, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_highScoresArray), newarr([2], null)),
        set(fld(this, f_TOP), "Top"),
        set(fld(this, f_SCORES), "Scores"),
        set(fld(this, f_PERSONAL_HIGH_SCORES), "Personal Top Scores"),
        set(fld(this, f_WORLD_TOP_SCORES), "World Top Scores"),
        set(fld(this, f_FETCH), "fetchHighScores"),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        set(fld(this, f_softwareInformation), l_softwareInformation)]).

    
jmethod('JcBasicHighScoresFactory', i, jm_fetchHighScores, [l_gameInfo, l_highScoresResultsListener],
    [nop,
        if(any([and(ne(l_gameInfo, null), not(inst(l_gameInfo, 'JcGameInfo')))]), [ret(sup(this, 'JcHighScoresBase', jm_fetchHighScores, [l_gameInfo, l_highScoresResultsListener]))], []),
        do(send(fld(this, f_logUtil), jm_putF, ["Getting Remote/Local HighScores", this, fld(this, f_FETCH)])),
        do(send(this, jm_fetchHighScoresPreload, [l_gameInfo, l_highScoresResultsListener, true]))]).

    
jmethod('JcBasicHighScoresFactory', i, jm_fetchHighScoresPreload, [l_gameInfo, l_highScoresResultsListener, l_preload],
    [nop,
        if(any([and(ne(l_gameInfo, null), not(inst(l_gameInfo, 'JcGameInfo')))]), [ret(sup(this, 'JcHighScoresBase', jm_fetchHighScoresPreload, [l_gameInfo, l_highScoresResultsListener, l_preload]))], []),
        do(send(scall('JcSecondaryThreadPool', jm_getInstance, []), jm_runTask, [anon(1, 'JcAnon_org_allbinary_game_score_BasicHighScoresFactory_1', 'JcARunnable', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                try([
                    do(send(l_logUtil, jm_putF, [fld(fld(this, f_commonStrings), f_START), ja(1), fld(this, f_FETCH)])),
                    set(idx(fld(this, f_highScoresArray), 0), scall('JcRecordStoreHighScores', jm_getInstance, [fld(this, f_abeClientInformation), l_gameInfo, fld(this, f_TOP), fld(this, f_PERSONAL_HIGH_SCORES), fld(this, f_SCORES), new('JcScoreComparator', [true])])),
                    local(l_gameType, send(l_gameInfo, jm_getGameType, [])),
                    local(l_gameTypeFactory, scall('JcGameTypeFactory', jm_getInstance, [])),
                    local(l_gameInfo2, l_gameInfo),
                    if(or(eq(l_gameType, fld(l_gameTypeFactory, f_SINGLE_PLAYER)), eq(l_gameType, fld(l_gameTypeFactory, f_BOT))), [
                        set(l_gameInfo2, fld(scall('JcBasicHighScoresGameInfoFactory', jm_getInstance, []), f_SINGLE_PLAYER_SERVER))], [
                        if(eq(l_gameType, fld(l_gameTypeFactory, f_MULTI_PLAYER)), [
                        set(l_gameInfo2, fld(scall('JcBasicHighScoresGameInfoFactory', jm_getInstance, []), f_MULTI_PLAYER_SERVER))], [])]),
                    set(idx(fld(this, f_highScoresArray), 1), scall('JcRemoteHighScores', jm_getInstancePreload, [fld(this, f_abeClientInformation), fld(this, f_softwareInformation), l_gameInfo2, fld(this, f_WORLD_TOP_SCORES), fld(this, f_SCORES), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE), l_preload])),
                    do(send(l_logUtil, jm_putF, [fld(fld(this, f_commonStrings), f_END), ja(1), fld(this, f_FETCH)])),
                    set(fld(scall('JcLastFetchHighScoresFactory', jm_getInstance, []), f_highScoresArray), fld(this, f_highScoresArray)),
                    do(send(l_highScoresResultsListener, jm_setHighScoresArray, [fld(this, f_highScoresArray)]))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(1), fld(this, f_FETCH), l_e]))])], none)])], [])]))]).

    
jmethod('JcBasicHighScoresFactory', i, jm_createHighScoresHelper, [],
    [nop,
        ret(new('JcHighScoresHelper2', []))]).

    
jmethod('JcBasicHighScoresFactory', s, jm_loaded, [l_index2],
    [nop,
        if(cmp(ge, l_index2, 0), [
            ret(true)], []),
        ret(false)]).

jclass('JcAnon_org_allbinary_game_score_BasicHighScoresFactory_1', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.game.score', anonymous).

