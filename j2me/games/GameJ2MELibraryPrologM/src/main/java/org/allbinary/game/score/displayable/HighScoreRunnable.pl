% Generated Code Do Not Modify

jclass('JcHighScoreRunnable', 'JcARunnable', [], [f_highScoresCanvas = null], [], 'org.allbinary.game.score.displayable', class).

jmethod('JcHighScoreRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, []))]).

    
jmethod('JcHighScoreRunnable', s, jnew, [l_highScoresCanvas],
    [ret(alloc('JcHighScoreRunnable', jinit_JcHighScoreRunnable, [l_highScoresCanvas], false))]).

jmethod('JcHighScoreRunnable', i, jinit_JcHighScoreRunnable, [l_highScoresCanvas],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, [])),
        set(fld(this, f_highScoresCanvas), l_highScoresCanvas)]).

    
jmethod('JcHighScoreRunnable', i, jm_run, [],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_highScoresCanvas, fld(this, f_highScoresCanvas)),
        try([
            local(l_isHTML, scall('JcJ2MEUtil', jm_isHTML, [])),
            if(not(l_isHTML), [
                while(not(fld(l_highScoresCanvas, f_hasPainted)), []),
                set(fld(l_highScoresCanvas, f_hasPainted), false)], []),
            local(l_stringMaker, new('JcStringMaker', [])),
            local(l_systemWrapper, scall('JcABSystemWrapper', jm_getInstance, [])),
            local(l_currentTimeMillis, send(l_systemWrapper, jm_currentTimeMillis, [])),
            do(send(l_logUtil, jm_putF, [send(send(send(l_stringMaker, jm_append, ["HighScoresCanvas - Request repaint to be sure: "]), jm_appendlong, [l_currentTimeMillis]), jm_toString, []), this, fld(l_commonStrings, f_RUN)])),
            do(send(fld(l_highScoresCanvas, f_repaintBehavior), jm_onChangeRepaint, [l_highScoresCanvas])),
            if(not(l_isHTML), [
                while(not(fld(l_highScoresCanvas, f_hasPainted)), [])], []),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            do(send(l_logUtil, jm_putF, [send(send(send(l_stringMaker, jm_append, ["HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: "]), jm_appendlong, [l_currentTimeMillis]), jm_toString, []), this, fld(l_commonStrings, f_RUN)])),
            do(send(l_highScoresCanvas, jm_executeUpdate, []))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

