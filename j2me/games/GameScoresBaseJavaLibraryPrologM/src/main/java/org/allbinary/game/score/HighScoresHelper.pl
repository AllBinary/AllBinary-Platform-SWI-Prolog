% Generated Code Do Not Modify

jclass('JcHighScoresHelper', 'JcHighScoresHelperBase', [], [f_circularIndexUtil = null, f_lastIndex = 0], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresHelper', s, jclinit, [],
    [nop,
        do(scall('JcHighScoresHelperBase', jclinit, []))]).

jmethod('JcHighScoresHelper', s, jnew, [],
    [ret(alloc('JcHighScoresHelper', jinit_JcHighScoresHelper, [], false))]).

jmethod('JcHighScoresHelper', i, jinit_JcHighScoresHelper, [],
    [do(nv(this, 'JcHighScoresHelperBase', jinit_JcHighScoresHelperBase, [])),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstanceAt, [0, 0])),
        set(fld(this, f_lastIndex), neg(i, 1))]).

    
jmethod('JcHighScoresHelper', i, jm_setHighScoresArray, [l_highScoresArrayP],
    [nop,
        do(sup(this, 'JcHighScoresHelperBase', jm_setHighScoresArray, [l_highScoresArrayP])),
        do(send(fld(this, f_circularIndexUtil), jm_setSize, [alen(fld(this, f_highScoresArrayP))]))]).

    
jmethod('JcHighScoresHelper', i, jm_getNextHighScores, [],
    [nop,
        local(l_highScores, idx(fld(this, f_highScoresArrayP), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        local(l_index, 0),
        while(and(or(cmp(lt, send(l_highScores, jm_getTotal, []), 1), eq(fld(this, f_lastIndex), send(fld(this, f_circularIndexUtil), jm_getIndex, []))), cmp(lt, l_index, alen(fld(this, f_highScoresArrayP)))), [
            do(send(fld(this, f_circularIndexUtil), jm_next, [])),
            set(l_highScores, idx(fld(this, f_highScoresArrayP), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
            do(pre(l_index, i, 1))]),
        set(fld(this, f_lastIndex), send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        ret(l_highScores)]).

    
jmethod('JcHighScoresHelper', i, jm_isAnyHighScores, [],
    [nop,
        if(cmp(lt, alen(fld(this, f_highScoresArrayP)), 1), [
            ret(false)], []),
        local(l_anyScores, false),
        local(l_highScores, null),
        for([local(l_index, bin(i, sub, alen(fld(this, f_highScoresArrayP)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_highScores, idx(fld(this, f_highScoresArrayP), l_index)),
            if(cmp(gt, send(l_highScores, jm_getTotal, []), 0), [
                set(l_anyScores, true)], [])]),
        ret(l_anyScores)]).

