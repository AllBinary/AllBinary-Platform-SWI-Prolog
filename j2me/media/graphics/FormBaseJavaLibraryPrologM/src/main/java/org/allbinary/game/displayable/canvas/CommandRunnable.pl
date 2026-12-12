% Generated Code Do Not Modify

jclass('JcCommandRunnable', 'JObject', ['JcRunnable'], [f_logUtil = null, f_commonStrings = null, f_commandFormInputProcessor = null, f_command = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcCommandRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcCommandRunnable', s, jnew, [l_commandFormInputProcessor, l_command],
    [ret(alloc('JcCommandRunnable', jinit_JcCommandRunnable, [l_commandFormInputProcessor, l_command], false))]).

jmethod('JcCommandRunnable', i, jinit_JcCommandRunnable, [l_commandFormInputProcessor, l_command],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commandFormInputProcessor), l_commandFormInputProcessor),
        set(fld(this, f_command), l_command)]).

    
jmethod('JcCommandRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
            local(l_canvas, send(fld(this, f_commandFormInputProcessor), jm_getCanvas, [])),
            local(l_commandListener, send(l_canvas, jm_getCustomCommandListener, [])),
            do(send(l_commandListener, jm_commandAction, [fld(this, f_command), l_canvas])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

