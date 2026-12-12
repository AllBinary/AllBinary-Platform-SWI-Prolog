% Generated Code Do Not Modify

jclass('JcGameCanvasPauseRunnable', 'JcGameRunnable', [], [f_logUtil = null, f_allBinaryGameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameCanvasPauseRunnable', s, jclinit, [],
    [nop,
        do(scall('JcGameRunnable', jclinit, []))]).

    
jmethod('JcGameCanvasPauseRunnable', s, jnew, [l_allBinaryGameCanvas],
    [ret(alloc('JcGameCanvasPauseRunnable', jinit_JcGameCanvasPauseRunnable, [l_allBinaryGameCanvas], false))]).

jmethod('JcGameCanvasPauseRunnable', i, jinit_JcGameCanvasPauseRunnable, [l_allBinaryGameCanvas],
    [nop,
        do(nv(this, 'JcGameRunnable', jinit_JcGameRunnable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_allBinaryGameCanvas), l_allBinaryGameCanvas)]).

    
jmethod('JcGameCanvasPauseRunnable', i, jm_run, [],
    [nop]).

    
jmethod('JcGameCanvasPauseRunnable', i, jm_processLoopSleep, [],
    [nop,
        try([
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_isOpenGL, send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])),
            if(l_isOpenGL, [
                do(send(fld(this, f_allBinaryGameCanvas), jm_processSleep, []))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

