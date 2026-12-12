% Generated Code Do Not Modify

jclass('JcInGameFeatures', 'JcInit', [], [], [], 'org.allbinary.game.configuration', class).

jmethod('JcInGameFeatures', s, jclinit, [],
    [nop,
        do(scall('JcInit', jclinit, []))]).

jmethod('JcInGameFeatures', s, jnew, [],
    [ret(alloc('JcInGameFeatures', jinit_JcInGameFeatures, [], false))]).

jmethod('JcInGameFeatures', i, jinit_JcInGameFeatures, [],
    [do(nv(this, 'JcInit', jinit_JcInit, []))]).

    
jmethod('JcInGameFeatures', i, jm_init, [],
    [nop,
        local(l_LABEL, "Screen Buttons"),
        local(l_orientationData, scall('JcOrientationData', jm_getInstance, [])),
        local(l_exclusiveOrientationSensorVector, send(send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_get, []), jm_get, [fld(l_orientationData, f_ORIENTATION_SENSOR_INPUT)])),
        local(l_inGameFeatureChoiceGroups, scall('JcInGameFeatureChoiceGroups', jm_getExclusiveInstance, [])),
        if(ne(l_exclusiveOrientationSensorVector, null), [
            local(l_inGameExclusiveOrientationSensorVectorCanBeNull, send(send(l_inGameFeatureChoiceGroups, jm_get, []), jm_get, [fld(l_orientationData, f_ORIENTATION_SENSOR_INPUT)])),
            if(eq(l_inGameExclusiveOrientationSensorVectorCanBeNull, null), [
                do(send(this, jm_addToInGameMenu, []))], [
                local(l_inGameExclusiveOrientationSensorVector, l_inGameExclusiveOrientationSensorVectorCanBeNull),
                if(eq(send(l_inGameExclusiveOrientationSensorVector, jm_size, []), 0), [
                    do(send(this, jm_addToInGameMenu, []))], [])])], []),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(or(or(send(l_features, jm_isFeature, [fld(scall('JcTouchFeatureFactory', jm_getInstance, []), f_SHOW_SCREEN_BUTTONS)]), send(l_features, jm_isFeature, [fld(scall('JcTouchFeatureFactory', jm_getInstance, []), f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)])), send(l_features, jm_isFeature, [fld(scall('JcTouchFeatureFactory', jm_getInstance, []), f_HIDE_SCREEN_BUTTONS)])), [
            local(l_exclusiveScreenButtonsVector, new('JcBasicArrayListD', [])),
            local(l_touchFeatureFactory, scall('JcTouchFeatureFactory', jm_getInstance, [])),
            do(send(l_exclusiveScreenButtonsVector, jm_add, [fld(l_touchFeatureFactory, f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)])),
            do(send(l_exclusiveScreenButtonsVector, jm_add, [fld(l_touchFeatureFactory, f_SHOW_SCREEN_BUTTONS)])),
            do(send(l_exclusiveScreenButtonsVector, jm_add, [fld(l_touchFeatureFactory, f_HIDE_SCREEN_BUTTONS)])),
            do(send(l_inGameFeatureChoiceGroups, jm_add, [l_LABEL, l_exclusiveScreenButtonsVector]))], [])]).

    
jmethod('JcInGameFeatures', i, jm_addToInGameMenu, [],
    [nop,
        local(l_orientationData, scall('JcOrientationData', jm_getInstance, [])),
        local(l_inGameExclusiveOrientationSensorVector, new('JcBasicArrayListD', [])),
        do(send(l_inGameExclusiveOrientationSensorVector, jm_add, [fld(scall('JcSensorFeatureFactory', jm_getInstance, []), f_ORIENTATION_SENSORS)])),
        do(send(l_inGameExclusiveOrientationSensorVector, jm_add, [fld(scall('JcSensorFeatureFactory', jm_getInstance, []), f_NO_ORIENTATION)])),
        do(send(scall('JcInGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_add, [fld(l_orientationData, f_ORIENTATION_SENSOR_INPUT), l_inGameExclusiveOrientationSensorVector]))]).

    
jmethod('JcInGameFeatures', i, jm_isAny, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_touchFeatureFactory, scall('JcTouchFeatureFactory', jm_getInstance, [])),
        if(or(or(send(l_features, jm_isFeature, [fld(l_touchFeatureFactory, f_SHOW_SCREEN_BUTTONS)]), send(l_features, jm_isFeature, [fld(l_touchFeatureFactory, f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)])), send(l_features, jm_isFeature, [fld(l_touchFeatureFactory, f_HIDE_SCREEN_BUTTONS)])), [
            ret(true)], []),
        local(l_exclusiveOrientationSensorVector, send(send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_get, []), jm_get, [fld(scall('JcOrientationData', jm_getInstance, []), f_ORIENTATION_SENSOR_INPUT)])),
        if(ne(l_exclusiveOrientationSensorVector, null), [
            ret(true)], []),
        ret(false)]).

