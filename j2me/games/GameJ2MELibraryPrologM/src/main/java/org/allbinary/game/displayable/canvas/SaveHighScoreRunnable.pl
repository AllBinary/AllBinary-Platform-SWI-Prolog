% Generated Code Do Not Modify

jclass('JcSaveHighScoreRunnable', 'JObject', ['JcRunnable'], [f_progressCanvas = null, f_isLast = false, f_textBox = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcSaveHighScoreRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcSaveHighScoreRunnable', s, jnew, [l_isLast, l_textBox],
    [ret(alloc('JcSaveHighScoreRunnable', jinit_JcSaveHighScoreRunnable, [l_isLast, l_textBox], false))]).

jmethod('JcSaveHighScoreRunnable', i, jinit_JcSaveHighScoreRunnable, [l_isLast, l_textBox],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_progressCanvas), scall('JcProgressCanvasFactory', jm_getInstance, [])),
        set(fld(this, f_isLast), l_isLast),
        set(fld(this, f_textBox), l_textBox)]).

    
jmethod('JcSaveHighScoreRunnable', i, jm_run, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            if(fld(this, f_isLast), [
                do(send(fld(this, f_textBox), jm_submit, []))], [
                do(send(fld(this, f_textBox), jm_saveHighScore, []))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "run", l_e])),
            do(send(fld(this, f_progressCanvas), jm_end, []))])], none)]).

