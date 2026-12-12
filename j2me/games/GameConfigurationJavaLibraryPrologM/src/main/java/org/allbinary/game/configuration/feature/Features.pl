% Generated Code Do Not Modify

jclass('JcFeatures', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_list = null, f_defaultList = null], ['SINGLETON' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcFeatures', s, jclinit, [],
    [nop,
        set(sf('JcFeatures', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcFeatures', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcFeatures', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcFeatures', 'SINGLETON'), new('JcFeatures', []))], []),
        ret(sf('JcFeatures', 'SINGLETON'))]).

    
jmethod('JcFeatures', s, jnew, [],
    [ret(alloc('JcFeatures', jinit_JcFeatures, [], false))]).

jmethod('JcFeatures', i, jinit_JcFeatures, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_defaultList), new('JcBasicArrayListD', [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcFeatures', i, jm_addDefault, [l_gameFeature],
    [nop,
        do(send(this, jm_add, [l_gameFeature])),
        if(not(send(fld(this, f_defaultList), jm_contains, [l_gameFeature])), [
            do(send(fld(this, f_defaultList), jm_add, [l_gameFeature]))], [])]).

    
jmethod('JcFeatures', i, jm_add, [l_gameFeature],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_gameFeature])), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [send(l_gameFeature, jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_ADD)])),
            do(send(fld(this, f_list), jm_add, [l_gameFeature])),
            do(send(scall('JcGameFeatureEventHandler', jm_getInstance, []), jm_fireEvent, [new('JcGameFeatureEvent', [l_gameFeature, send(l_gameFeature, jm_toString, [])])]))], [])]).

    
jmethod('JcFeatures', i, jm_removeDefault, [l_gameFeature],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [send(l_gameFeature, jm_toString, [])]), jm_toString, []), this, "removeDefault"])),
        do(send(this, jm_remove, [l_gameFeature])),
        do(send(fld(this, f_defaultList), jm_remove, [l_gameFeature]))]).

    
jmethod('JcFeatures', i, jm_remove, [l_gameFeature],
    [nop,
        if(send(fld(this, f_list), jm_contains, [l_gameFeature]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_REMOVE)])),
            do(send(fld(this, f_list), jm_remove, [l_gameFeature])),
            do(send(scall('JcGameFeatureEventHandler', jm_getInstance, []), jm_fireEvent, [new('JcGameFeatureEvent', [l_gameFeature, send(l_gameFeature, jm_toString, [])])]))], [])]).

    
jmethod('JcFeatures', i, jm_init, [],
    [nop,
        try([
            local(l_gameFeatureFactory, scall('JcGameFeatureFactory', jm_getInstance, [])),
            local(l_inputFeatureFactory, scall('JcInputFeatureFactory', jm_getInstance, [])),
            local(l_sensorFeatureFactory, scall('JcSensorFeatureFactory', jm_getInstance, [])),
            local(l_touchFeatureFactory, scall('JcTouchFeatureFactory', jm_getInstance, [])),
            do(send(this, jm_addDefault, [fld(l_gameFeatureFactory, f_ARTIFICIAL_INTELLEGENCE_PROCESSOR)])),
            do(send(this, jm_addDefault, [fld(l_gameFeatureFactory, f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR)])),
            do(send(this, jm_addDefault, [fld(l_gameFeatureFactory, f_GAME_INPUT_LAYER_PROCESSOR)])),
            do(send(this, jm_addDefault, [fld(l_gameFeatureFactory, f_TICKABLE_LAYER_PROCESSOR)])),
            do(send(this, jm_addDefault, [fld(l_inputFeatureFactory, f_MULTI_KEY_PRESS)])),
            do(send(this, jm_addDefault, [fld(l_inputFeatureFactory, f_REMOVE_DUPLICATE_KEY_PRESSES)])),
            do(send(this, jm_addDefault, [fld(l_gameFeatureFactory, f_SCREEN_SHAKE)])),
            do(send(this, jm_addDefault, [fld(l_gameFeatureFactory, f_POST_IMAGE_LOADING_MODIFICATION)])),
            local(l_operatingSystemInterface, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
            if(send(l_operatingSystemInterface, jm_isOverScan, []), [
                do(send(this, jm_addDefault, [fld(l_sensorFeatureFactory, f_NO_ORIENTATION)])),
                do(send(this, jm_addDefault, [fld(l_touchFeatureFactory, f_HIDE_SCREEN_BUTTONS)]))], [
                do(send(this, jm_addDefault, [fld(l_sensorFeatureFactory, f_ORIENTATION_SENSORS)])),
                do(send(this, jm_addDefault, [fld(l_touchFeatureFactory, f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)]))]),
            do(send(this, jm_addDefault, [fld(l_touchFeatureFactory, f_TOUCH_ENABLED)])),
            do(send(this, jm_addDefault, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_FULL_SCREEN)])),
            do(send(this, jm_addDefault, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ONDEMAND)]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e]))])], none)]).

    
jmethod('JcFeatures', i, jm_isDefault, [l_gameFeature],
    [nop,
        ret(send(fld(this, f_defaultList), jm_contains, [l_gameFeature]))]).

    
jmethod('JcFeatures', i, jm_isFeature, [l_gameFeature],
    [nop,
        ret(send(fld(this, f_list), jm_contains, [l_gameFeature]))]).

    
jmethod('JcFeatures', i, jm_toggle, [l_gameFeature],
    [nop,
        if(send(this, jm_isFeature, [l_gameFeature]), [
            do(send(this, jm_remove, [l_gameFeature]))], [
            do(send(this, jm_add, [l_gameFeature]))])]).

