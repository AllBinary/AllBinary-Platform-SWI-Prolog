% Generated Code Do Not Modify

jclass('JcCreateGameRunnable', 'JObject', ['JcRunnable'], [f_logUtil = null, f_commonStrings = null, f_demoGameMidlet = null, f_hashtable = null, f_startGameMidletEvent = null], [], 'org.allbinary.game.midlet', class).

jmethod('JcCreateGameRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcCreateGameRunnable', s, jnew, [l_demoGameMidlet, l_hashtable],
    [ret(alloc('JcCreateGameRunnable', jinit_JcCreateGameRunnable, [l_demoGameMidlet, l_hashtable], false))]).

jmethod('JcCreateGameRunnable', i, jinit_JcCreateGameRunnable, [l_demoGameMidlet, l_hashtable],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_demoGameMidlet), l_demoGameMidlet),
        set(fld(this, f_hashtable), l_hashtable),
        set(fld(this, f_startGameMidletEvent), new('JcDemoGameMidletEvent', [this, fld(scall('JcDemoGameMidletStateFactory', jm_getInstance, []), f_START_GAME)]))]).

    
jmethod('JcCreateGameRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            do(send(fld(this, f_demoGameMidlet), jm_commandAction, [fld(scall('JcMyCommandsFactory', jm_getInstance, []), f_SET_DISPLAYABLE), l_progressCanvas])),
            do(send(fld(this, f_demoGameMidlet), jm_stopGameCanvasRunnableInterface, [])),
            do(send(fld(this, f_demoGameMidlet), jm_setGameCanvasRunnableInterface, [send(fld(this, f_demoGameMidlet), jm_createGameCanvasRunnableInterface, [])])),
            do(send(send(fld(this, f_demoGameMidlet), jm_getGameCanvasRunnableInterface, []), jm_setLoadStateHashtable, [fld(this, f_hashtable)])),
            do(send(fld(this, f_demoGameMidlet), jm_startGameCanvasRunnableInterface, [])),
            do(send(scall('JcDemoGameMidletEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_startGameMidletEvent)])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

