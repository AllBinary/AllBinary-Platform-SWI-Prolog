% Generated Code Do Not Modify

jclass('JcBaseChangedGameFeatureListener', 'JObject', ['JcGameFeatureListenerInterface'], [f_logUtil = null, f_gameFeatureUtil = null, f_list = null, f_changed = false], [], 'org.allbinary.game.configuration.event', class).

jmethod('JcBaseChangedGameFeatureListener', s, jclinit, [],
    [nop]).

jmethod('JcBaseChangedGameFeatureListener', s, jnew, [],
    [ret(alloc('JcBaseChangedGameFeatureListener', jinit_JcBaseChangedGameFeatureListener, [], false))]).

jmethod('JcBaseChangedGameFeatureListener', i, jinit_JcBaseChangedGameFeatureListener, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameFeatureUtil), scall('JcGameFeatureUtil', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_changed), true)]).

    
jmethod('JcBaseChangedGameFeatureListener', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED), this]))]).

    
jmethod('JcBaseChangedGameFeatureListener', i, jm_onGameFeatureChange, [l_gameFeatureEvent],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameFeatureUtil), f_GAME_FEATURE_CHANGED)]), jm_append, [send(l_gameFeatureEvent, jm_getWhatChanged, [])]), jm_toString, []), this, fld(fld(this, f_gameFeatureUtil), f_ON_GAME_FEATURE_CHANGE)])),
        do(send(fld(this, f_list), jm_add, [send(l_gameFeatureEvent, jm_getGameOption, [])])),
        do(send(this, jm_setChanged, [true]))]).

    
jmethod('JcBaseChangedGameFeatureListener', i, jm_add, [l_gameFeature],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_gameFeature]))]).

    
jmethod('JcBaseChangedGameFeatureListener', i, jm_remove, [l_gameFeature],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_gameFeature]))]).

    
jmethod('JcBaseChangedGameFeatureListener', i, jm_setChanged, [l_initialized],
    [nop,
        set(fld(this, f_changed), l_initialized),
        if(not(send(this, jm_isChanged, [])), [
            do(send(fld(this, f_list), jm_clear, []))], [])]).

    
jmethod('JcBaseChangedGameFeatureListener', i, jm_isChangedFeature, [l_gameFeature],
    [nop,
        local(l_isChanged, send(fld(this, f_list), jm_contains, [l_gameFeature])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["GameFeature: "])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_gameFeature])])),
        do(send(l_stringBuffer, jm_append, [" isFeature: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [l_gameFeature])])),
        do(send(l_stringBuffer, jm_append, [" isChanged: "])),
        do(send(l_stringBuffer, jm_appendboolean, [l_isChanged])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "isChanged"])),
        ret(l_isChanged)]).

    
jmethod('JcBaseChangedGameFeatureListener', i, jm_isChanged, [],
    [nop,
        ret(fld(this, f_changed))]).

