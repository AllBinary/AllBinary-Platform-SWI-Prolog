% Generated Code Do Not Modify

jclass('JcExitRunnable', 'JObject', ['JcRunnable'], [f_logUtil = null, f_commonStrings = null, f_midlet = null, f_processor = null, f_isProgress = false], [], 'org.allbinary.midlet', class).

jmethod('JcExitRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcExitRunnable', s, jnew, [l_midlet, l_processor, l_isProgress],
    [ret(alloc('JcExitRunnable', jinit_JcExitRunnable, [l_midlet, l_processor, l_isProgress], false))]).

jmethod('JcExitRunnable', i, jinit_JcExitRunnable, [l_midlet, l_processor, l_isProgress],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_midlet), l_midlet),
        set(fld(this, f_isProgress), l_isProgress),
        set(fld(this, f_processor), l_processor)]).

    
jmethod('JcExitRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(fld(this, f_midlet), jm_destroyAppInRunnable, [false, fld(this, f_isProgress)])),
            do(send(fld(this, f_midlet), jm_setDisplay, [sf('JcNullCanvas', 'NULL_CANVAS')])),
            do(send(fld(this, f_midlet), jm_notifyDestroyed, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(fld(this, f_processor), jm_process, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e])),
            try([
                do(send(fld(this, f_processor), jm_process, []))], [c(['JcException'], l_e2, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)])], none)]).

