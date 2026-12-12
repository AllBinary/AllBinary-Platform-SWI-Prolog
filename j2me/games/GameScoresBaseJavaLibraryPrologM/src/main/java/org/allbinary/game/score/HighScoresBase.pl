% Generated Code Do Not Modify

jclass('JcHighScoresBase', 'JObject', ['JcHighScoresFactoryInterface'], [f_commonStrings = null], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresBase', s, jclinit, [],
    [nop]).

    
jmethod('JcHighScoresBase', s, jnew, [],
    [ret(alloc('JcHighScoresBase', jinit_JcHighScoresBase, [], false))]).

jmethod('JcHighScoresBase', i, jinit_JcHighScoresBase, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcHighScoresBase', i, jm_fetchHighScores, [l_gameInfo, l_highScoresResultsListener],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcHighScoresBase', i, jm_fetchHighScoresPreload, [l_gameInfo, l_highScoresResultsListener, l_preload],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcHighScoresBase', i, jm_createHighScoresHelper, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

