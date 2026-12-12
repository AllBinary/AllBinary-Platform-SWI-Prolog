% Generated Code Do Not Modify

jclass('JcDemoRunnable', 'JObject', ['JcRunnable'], [f_logUtil = null, f_commonStrings = null, f_demoGameMidlet = null, f_startDemoGameMidletEvent = null], [], 'org.allbinary.game.midlet', class).

jmethod('JcDemoRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcDemoRunnable', s, jnew, [l_demoGameMidlet],
    [ret(alloc('JcDemoRunnable', jinit_JcDemoRunnable, [l_demoGameMidlet], false))]).

jmethod('JcDemoRunnable', i, jinit_JcDemoRunnable, [l_demoGameMidlet],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_demoGameMidlet), l_demoGameMidlet),
        set(fld(this, f_startDemoGameMidletEvent), new('JcDemoGameMidletEvent', [fld(this, f_demoGameMidlet), fld(scall('JcDemoGameMidletStateFactory', jm_getInstance, []), f_START_DEMO)]))]).

    
jmethod('JcDemoRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, ["GameCanvasRunnableInterface"]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(fld(this, f_demoGameMidlet), jm_commandAction, [fld(scall('JcMyCommandsFactory', jm_getInstance, []), f_SET_DISPLAYABLE), scall('JcProgressCanvasFactory', jm_getInstance, [])])),
            do(send(fld(this, f_demoGameMidlet), jm_setGameCanvasRunnableInterface, [send(fld(this, f_demoGameMidlet), jm_createDemoGameCanvasRunnableInterface, [])])),
            do(send(fld(this, f_demoGameMidlet), jm_demoSetup, [])),
            do(send(scall('JcDemoGameMidletEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_startDemoGameMidletEvent)])),
            do(send(fld(this, f_demoGameMidlet), jm_startGameCanvasRunnableInterface, [])),
            do(send(fld(this, f_demoGameMidlet), jm_postDemoSetup, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

