% Generated Code Do Not Modify

jclass('JcDefaultGameInitializationListener', 'JObject', ['JcGameInitializedListenerInterface'], [f_logUtil = null, f_swtJOGLProcessor = null, f_firstTime = false], [], 'org.allbinary.game.init', class).

jmethod('JcDefaultGameInitializationListener', s, jclinit, [],
    [nop]).

    
jmethod('JcDefaultGameInitializationListener', s, jnew, [],
    [ret(alloc('JcDefaultGameInitializationListener', jinit_JcDefaultGameInitializationListener, [], false))]).

jmethod('JcDefaultGameInitializationListener', i, jinit_JcDefaultGameInitializationListener, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_swtJOGLProcessor), scall('JcSWTJOGLProcessor', jm_getInstance, [])),
        set(fld(this, f_firstTime), true),
        local(l_gameInitializedEventHandler, scall('JcGameInitializedEventHandler', jm_getInstance, [])),
        do(send(l_gameInitializedEventHandler, jm_removeAllListeners, [])),
        do(send(l_gameInitializedEventHandler, jm_addListenerInterface, [this]))]).

    
jmethod('JcDefaultGameInitializationListener', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcDefaultGameInitializationListener', i, jm_onGameInitialized, [l_gameInitializedEvent],
    [nop,
        local(l_ON_GAME_INITIALIZED, "onGameInitialized"),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, l_ON_GAME_INITIALIZED])),
            while(not(send(fld(this, f_swtJOGLProcessor), jm_isHolderCreated, [])), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_UPDATE), this, l_ON_GAME_INITIALIZED])),
                do(scall('JcThread', jm_sleep, [20]))]),
            do(send(scall('JcFeatureResourceInitializationUtil', jm_getInstance, []), jm_init, [send(l_gameInitializedEvent, jm_getLevel, [])])),
            if(fld(this, f_firstTime), [
                set(fld(this, f_firstTime), false)], [
                do(send(fld(this, f_swtJOGLProcessor), jm_onSurfaceChanged, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, l_ON_GAME_INITIALIZED, l_e]))])], none)]).

