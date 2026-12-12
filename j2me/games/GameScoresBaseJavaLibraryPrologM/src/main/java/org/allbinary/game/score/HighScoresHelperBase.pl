% Generated Code Do Not Modify

jclass('JcHighScoresHelperBase', 'JObject', ['JcHighScoresHelperBaseInterface'], [f_logUtil = null, f_highScoresArrayP = null], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresHelperBase', s, jclinit, [],
    [nop]).

jmethod('JcHighScoresHelperBase', s, jnew, [],
    [ret(alloc('JcHighScoresHelperBase', jinit_JcHighScoresHelperBase, [], false))]).

jmethod('JcHighScoresHelperBase', i, jinit_JcHighScoresHelperBase, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_highScoresArrayP), fld(scall('JcLastFetchHighScoresFactory', jm_getInstance, []), f_highScoresArray))]).

    
jmethod('JcHighScoresHelperBase', i, jm_setHighScoresArray, [l_highScoresArrayP],
    [nop,
        if(ne(l_highScoresArrayP, null), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(l_commonStrings, f_START)]), jm_appendint, [alen(l_highScoresArrayP)]), jm_toString, []), this, "setHighScoresArray"]))], [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, "setHighScoresArray"]))]),
        set(fld(this, f_highScoresArrayP), l_highScoresArrayP)]).

    
jmethod('JcHighScoresHelperBase', i, jm_getNextHighScores, [],
    [nop,
        ret(scall('JcNullHighScoresSingletonFactory', jm_getInstance, []))]).

    
jmethod('JcHighScoresHelperBase', i, jm_isAnyHighScores, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcHighScoresHelperBase', i, jm_setSelectedHighScores, [l_selectedHighScores],
    [nop]).

    
jmethod('JcHighScoresHelperBase', i, jm_getSelectedHighScores, [],
    [nop,
        ret(scall('JcNullHighScoresSingletonFactory', jm_getInstance, []))]).

    
jmethod('JcHighScoresHelperBase', i, jm_getHighScoresArray, [],
    [nop,
        ret(fld(this, f_highScoresArrayP))]).

    
jmethod('JcHighScoresHelperBase', i, jm_selectHighScores, [],
    [nop]).

