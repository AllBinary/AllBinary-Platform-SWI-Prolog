% Generated Code Do Not Modify

jclass('JcProgressMidlet', 'JcAllBinaryMidlet', [], [f_logUtil_ProgressMidlet = null, f_abeClientInformation = null], [], 'org.allbinary.midlet', class).

jmethod('JcProgressMidlet', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryMidlet', jclinit, []))]).

    
jmethod('JcProgressMidlet', s, jnew, [l_clientInformationFactory],
    [ret(alloc('JcProgressMidlet', jinit_JcProgressMidlet, [l_clientInformationFactory], false))]).

jmethod('JcProgressMidlet', i, jinit_JcProgressMidlet, [l_clientInformationFactory],
    [nop,
        do(nv(this, 'JcAllBinaryMidlet', jinit_JcAllBinaryMidlet, [])),
        set(fld(this, f_logUtil_ProgressMidlet), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_preInit, [])),
        set(fld(this, f_abeClientInformation), send(l_clientInformationFactory, jm_getInstance, []))]).

    
jmethod('JcProgressMidlet', i, jm_preInit, [],
    [nop]).

    
jmethod('JcProgressMidlet', i, jm_exitProgress, [l_isProgress],
    [nop,
        local(l_processor, send(scall('JcMidletExitProcessorFactory', jm_getInstance, []), jm_getExitInstance, [this])),
        try([
            local(l_primaryThreadPool, scall('JcPrimaryThreadPool', jm_getInstance, [])),
            local(l_runnable, new('JcExitRunnable', [this, l_processor, l_isProgress])),
            do(send(l_primaryThreadPool, jm_runTask, [l_runnable]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_ProgressMidlet), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "exit", l_e])),
            try([
                do(send(l_processor, jm_process, []))], [c(['JcException'], l_e2, [
                do(send(fld(this, f_logUtil_ProgressMidlet), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "exit", l_e]))])], none)])], none)]).

