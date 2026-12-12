% Generated Code Do Not Modify

jclass('JcHighScoresHelper2', 'JcHighScoresHelperBase', [], [f_circularIndexUtil = null, f_selectedHighScores = null], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresHelper2', s, jclinit, [],
    [nop,
        do(scall('JcHighScoresHelperBase', jclinit, []))]).

jmethod('JcHighScoresHelper2', s, jnew, [],
    [ret(alloc('JcHighScoresHelper2', jinit_JcHighScoresHelper2, [], false))]).

jmethod('JcHighScoresHelper2', i, jinit_JcHighScoresHelper2, [],
    [do(nv(this, 'JcHighScoresHelperBase', jinit_JcHighScoresHelperBase, [])),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstanceAt, [0, 0])),
        set(fld(this, f_selectedHighScores), scall('JcNullHighScoresSingletonFactory', jm_getInstance, []))]).

    
jmethod('JcHighScoresHelper2', i, jm_setSelectedHighScores, [l_selectedHighScores],
    [nop,
        if(any([and(ne(l_selectedHighScores, null), not(inst(l_selectedHighScores, 'JcHighScores')))]), [ret(sup(this, 'JcHighScoresHelperBase', jm_setSelectedHighScores, [l_selectedHighScores]))], []),
        set(fld(this, f_selectedHighScores), l_selectedHighScores)]).

    
jmethod('JcHighScoresHelper2', i, jm_getSelectedHighScores, [],
    [nop,
        ret(fld(this, f_selectedHighScores))]).

    
jmethod('JcHighScoresHelper2', i, jm_setHighScoresArray, [l_highScoresArrayP],
    [nop,
        do(sup(this, 'JcHighScoresHelperBase', jm_setHighScoresArray, [l_highScoresArrayP])),
        do(send(fld(this, f_circularIndexUtil), jm_setSize, [alen(fld(this, f_highScoresArrayP))])),
        do(send(this, jm_selectHighScores, []))]).

    
jmethod('JcHighScoresHelper2', i, jm_selectHighScores, [],
    [nop,
        if(eq(alen(fld(this, f_highScoresArrayP)), 0), [
            do(send(this, jm_setSelectedHighScores, [scall('JcNullHighScoresSingletonFactory', jm_getInstance, [])])),
            ret], []),
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        local(l_highScores, idx(fld(this, f_highScoresArrayP), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        local(l_index, 0),
        while(and(cmp(lt, send(l_highScores, jm_getTotal, []), 1), cmp(lt, l_index, alen(fld(this, f_highScoresArrayP)))), [
            set(l_highScores, idx(fld(this, f_highScoresArrayP), send(fld(this, f_circularIndexUtil), jm_next, []))),
            do(pre(l_index, i, 1))]),
        do(send(this, jm_setSelectedHighScores, [l_highScores]))]).

