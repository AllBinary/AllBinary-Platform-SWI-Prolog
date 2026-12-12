% Generated Code Do Not Modify

jclass('JcAllBinaryMidlet', 'JcMIDlet', ['JcCommandListener'], [f_logUtil = null, f_commonStrings = null, f_SET_DISPLAY = null, f_SETTING_ = null, f__DISPLAY_ = null, f_SETTING_NO_TITLE = null, f_hashtable = null, f_midletDestroyed = false], ['NULL_ALLBINARY_MIDLET' = null], 'org.allbinary.midlet', class).

jmethod('JcAllBinaryMidlet', s, jclinit, [],
    [nop,
        do(scall('JcMIDlet', jclinit, [])),
        set(sf('JcAllBinaryMidlet', 'NULL_ALLBINARY_MIDLET'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcAllBinaryMidlet', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcAllBinaryMidlet', 'NULL_ALLBINARY_MIDLET'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcAllBinaryMidlet', 'NULL_ALLBINARY_MIDLET'), new('JcAllBinaryMidlet', []))], []),
        ret(sf('JcAllBinaryMidlet', 'NULL_ALLBINARY_MIDLET'))]).

    
jmethod('JcAllBinaryMidlet', s, jnew, [],
    [ret(alloc('JcAllBinaryMidlet', jinit_JcAllBinaryMidlet, [], false))]).

jmethod('JcAllBinaryMidlet', i, jinit_JcAllBinaryMidlet, [],
    [nop,
        do(nv(this, 'JcMIDlet', jinit_JcMIDlet, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_SET_DISPLAY), "setDisplay"),
        set(fld(this, f_SETTING_), "Setting: "),
        set(fld(this, f__DISPLAY_), " Display: "),
        set(fld(this, f_SETTING_NO_TITLE), "Setting: No Title, Display: "),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, "AllBinaryMidlet::AllBinaryMidlet"]))]).

    
jmethod('JcAllBinaryMidlet', i, jm_setDisplay, [l_newDisplay],
    [nop,
        local(l_title, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(ne(l_newDisplay, sf('JcNullCanvas', 'NULL_CANVAS')), [
            set(l_title, send(l_newDisplay, jm_getTitle, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_SETTING_)]), jm_append, [l_title]), jm_append, [fld(this, f__DISPLAY_)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_newDisplay])]), jm_toString, []), this, fld(this, f_SET_DISPLAY)]))], []),
        local(l_display, send(this, jm_getDisplay, [])),
        do(send(l_display, jm_setCurrent, [l_newDisplay]))]).

    
jmethod('JcAllBinaryMidlet', i, jm_getDisplay, [],
    [nop,
        ret(scall('JcDisplay', jm_getDisplay, [this]))]).

    
jmethod('JcAllBinaryMidlet', i, jm_getCurrentDisplayable, [],
    [nop,
        ret(send(scall('JcDisplay', jm_getDisplay, [this]), jm_getCurrent, []))]).

    
jmethod('JcAllBinaryMidlet', i, jm_setDestroyed, [l_destroyed],
    [nop,
        set(fld(this, f_midletDestroyed), l_destroyed)]).

    
jmethod('JcAllBinaryMidlet', i, jm_isDestroyed, [],
    [nop,
        ret(fld(this, f_midletDestroyed))]).

    
jmethod('JcAllBinaryMidlet', i, jm_startApp, [],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcAllBinaryMidlet', i, jm_pauseApp, [],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcAllBinaryMidlet', i, jm_destroyAppInRunnable, [l_unconditional, l_isProgress],
    [nop]).

    
jmethod('JcAllBinaryMidlet', i, jm_destroyApp, [l_unconditional],
    [nop,
        local(l_METHOD_NAME, "AllBinaryMidlet::destroyApp"),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, l_METHOD_NAME])),
            do(scall('JcPreLogUtil', jm_put, [scall('JcMemory', jm_getInfo, []), this, l_METHOD_NAME])),
            do(send(this, jm_setDestroyed, [true]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, l_METHOD_NAME, l_e]))])], none)]).

    
jmethod('JcAllBinaryMidlet', i, jm_setStartStateHashtable, [l_hashtable],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_hashtable])]), jm_toString, []), this, "setStartStateHashtable"])),
        set(fld(this, f_hashtable), l_hashtable)]).

    
jmethod('JcAllBinaryMidlet', i, jm_getStartStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_hashtable)])]), jm_toString, []), this, "getStartStateHashtable"])),
        ret(fld(this, f_hashtable))]).

    
jmethod('JcAllBinaryMidlet', i, jm_getCurrentStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getStateHashtable"])),
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcAllBinaryMidlet', i, jm_commandAction, [l_command, l_displayable],
    [nop]).

