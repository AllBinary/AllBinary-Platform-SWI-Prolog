% Generated Code Do Not Modify

jclass('JcNoHighScoresFactory', 'JcHighScoresBase', [], [f_logUtil = null, f_NO_HIGH_SCORES = null], ['instance' = null], 'org.allbinary.game.score', class).

jmethod('JcNoHighScoresFactory', s, jclinit, [],
    [nop,
        do(scall('JcHighScoresBase', jclinit, [])),
        set(sf('JcNoHighScoresFactory', 'instance'), new('JcNoHighScoresFactory', []))]).

    
jmethod('JcNoHighScoresFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoHighScoresFactory', 'instance'))]).

    
jmethod('JcNoHighScoresFactory', s, jnew, [],
    [ret(alloc('JcNoHighScoresFactory', jinit_JcNoHighScoresFactory, [], false))]).

jmethod('JcNoHighScoresFactory', i, jinit_JcNoHighScoresFactory, [],
    [nop,
        do(nv(this, 'JcHighScoresBase', jinit_JcHighScoresBase, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_NO_HIGH_SCORES), newarr([0], null))]).

    
jmethod('JcNoHighScoresFactory', i, jm_fetchHighScores, [l_gameInfo, l_highScoresResultsListener],
    [nop,
        if(any([and(ne(l_gameInfo, null), not(inst(l_gameInfo, 'JcGameInfo')))]), [ret(sup(this, 'JcHighScoresBase', jm_fetchHighScores, [l_gameInfo, l_highScoresResultsListener]))], []),
        do(send(fld(this, f_logUtil), jm_putF, ["Getting No HighScores", this, "fetchHighScores"])),
        do(send(l_highScoresResultsListener, jm_setHighScoresArray, [fld(this, f_NO_HIGH_SCORES)]))]).

    
jmethod('JcNoHighScoresFactory', i, jm_createHighScoresHelper, [],
    [nop,
        ret(new('JcHighScoresHelperBase', []))]).

