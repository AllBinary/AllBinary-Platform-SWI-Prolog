% Generated Code Do Not Modify

jclass('JcApplicationConfiguration', 'JObject', [], [f_logUtil = null, f_fullscreen = false, f_showTitleBar = false, f_progressBarView = false], ['instance' = null], 'org.allbinary.configuration', class).

jmethod('JcApplicationConfiguration', s, jclinit, [],
    [nop,
        set(sf('JcApplicationConfiguration', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcApplicationConfiguration', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcApplicationConfiguration', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcApplicationConfiguration', 'instance'), new('JcApplicationConfiguration', []))], []),
        ret(sf('JcApplicationConfiguration', 'instance'))]).

    
jmethod('JcApplicationConfiguration', s, jnew, [],
    [ret(alloc('JcApplicationConfiguration', jinit_JcApplicationConfiguration, [], false))]).

jmethod('JcApplicationConfiguration', i, jinit_JcApplicationConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_fullscreen), true),
        set(fld(this, f_showTitleBar), false),
        set(fld(this, f_progressBarView), false),
        try([
            do(send(this, jm_read, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcApplicationConfiguration', i, jm_read, [],
    [nop,
        do(send(this, jm_setFullscreen, [true])),
        do(send(this, jm_setProgressBarView, [false])),
        do(send(this, jm_setShowTitleBar, [false])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Read Configuration: "), str(send(this, jm_toString, []))), this, "read"]))]).

    
jmethod('JcApplicationConfiguration', i, jm_write, [],
    [nop]).

    
jmethod('JcApplicationConfiguration', i, jm_update, [l_gameFeature],
    [nop,
        if(eq(l_gameFeature, fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_FULL_SCREEN)), [
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            if(send(l_features, jm_isFeature, [l_gameFeature]), [
                if(not(send(this, jm_isFullscreen, [])), [
                    do(send(this, jm_setFullscreen, [true])),
                    do(send(this, jm_write, []))], [])], [
                if(send(this, jm_isFullscreen, []), [
                    do(send(this, jm_setFullscreen, [false])),
                    do(send(this, jm_write, []))], [])])], [])]).

    
jmethod('JcApplicationConfiguration', i, jm_setFullscreen, [l_fullscreen],
    [nop,
        set(fld(this, f_fullscreen), l_fullscreen)]).

    
jmethod('JcApplicationConfiguration', i, jm_isFullscreen, [],
    [nop,
        ret(fld(this, f_fullscreen))]).

    
jmethod('JcApplicationConfiguration', i, jm_setShowTitleBar, [l_showTitleBar],
    [nop,
        set(fld(this, f_showTitleBar), l_showTitleBar)]).

    
jmethod('JcApplicationConfiguration', i, jm_isShowTitleBar, [],
    [nop,
        ret(fld(this, f_showTitleBar))]).

    
jmethod('JcApplicationConfiguration', i, jm_setProgressBarView, [l_progressBarView],
    [nop,
        set(fld(this, f_progressBarView), l_progressBarView)]).

    
jmethod('JcApplicationConfiguration', i, jm_isProgressBarView, [],
    [nop,
        ret(fld(this, f_progressBarView))]).

    
jmethod('JcApplicationConfiguration', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["isFullscreen: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isFullscreen, [])])),
        do(send(l_stringBuffer, jm_append, [" isProgressBarView: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isProgressBarView, [])])),
        do(send(l_stringBuffer, jm_append, [" isShowTitleBar: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isShowTitleBar, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

