% Generated Code Do Not Modify

jclass('JcDisplayInfoSingleton', 'JObject', [], [f_logUtil = null, f_commonLabels = null, f_commonSeps = null, f_commonStrings = null, f_ORIENTATION = null, f_ADJUSTING_FOR_SCALING_IN_PORTRAIT = null, f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE = null, f_last = null, f_lastHalf = null, f_full = null, f_top = 0, f_left = 0, f_xOffset = 0, f_yOffset = 0, f_scaleLargestTo = 0.0, f_WIDTH = 0, f_HEIGHT = 0, f_CUSTOM_WIDTH = 0, f_CUSTOM_HEIGHT = 0, f_scalableListener = null, f_displayRatio = 0.0, f_ratio = 0.0, f_SET_LAST_SIZE_METHOD_NAME = null, f_FULL_WIDTH = null, f_FULL_HEIGHT = null, f_LAST_WIDTH = null, f_LAST_HEIGHT = null, f_PORTRAIT = null, f_LANDSCAPE = null, f_displayChangeEvent = null, f_FIRE_METHOD_NAME = null, f_REASON = null, f_UPDATE_FROM_ORIENTATION_CHANGE = null, f_list = null, f_DISPLAY_INFO = null, f_FULL = null, f_LAST = null, f_LAST_HALF = null], ['SINGLETON' = null], 'org.allbinary.graphics.displayable', class).

jmethod('JcDisplayInfoSingleton', s, jclinit, [],
    [nop,
        set(sf('JcDisplayInfoSingleton', 'SINGLETON'), new('JcDisplayInfoSingleton', []))]).

    
jmethod('JcDisplayInfoSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDisplayInfoSingleton', 'SINGLETON'))]).

    
jmethod('JcDisplayInfoSingleton', s, jnew, [],
    [ret(alloc('JcDisplayInfoSingleton', jinit_JcDisplayInfoSingleton, [], false))]).

jmethod('JcDisplayInfoSingleton', i, jinit_JcDisplayInfoSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonLabels), scall('JcCommonLabels', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ORIENTATION), "ORIENTATION"),
        set(fld(this, f_ADJUSTING_FOR_SCALING_IN_PORTRAIT), "Adjusting for Scaling in portrait display ratio: "),
        set(fld(this, f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE), "Adjusting for Scaling in landscape display ratio: "),
        set(fld(this, f_last), newarr([4], 0)),
        set(fld(this, f_lastHalf), newarr([4], 0)),
        set(fld(this, f_full), newarr([4], 0)),
        set(fld(this, f_WIDTH), 0),
        set(fld(this, f_HEIGHT), 1),
        set(fld(this, f_CUSTOM_WIDTH), 2),
        set(fld(this, f_CUSTOM_HEIGHT), 3),
        set(fld(this, f_scalableListener), new('JcBaseScalable', [])),
        set(fld(this, f_ratio), 1.0),
        set(fld(this, f_SET_LAST_SIZE_METHOD_NAME), "setLastSize"),
        set(fld(this, f_FULL_WIDTH), " FullWidth: "),
        set(fld(this, f_FULL_HEIGHT), " FullHeight: "),
        set(fld(this, f_LAST_WIDTH), "LastWidth: "),
        set(fld(this, f_LAST_HEIGHT), " LastHeight: "),
        set(fld(this, f_PORTRAIT), "Portrait"),
        set(fld(this, f_LANDSCAPE), "Landscape"),
        set(fld(this, f_displayChangeEvent), new('JcDisplayChangeEvent', [this])),
        set(fld(this, f_FIRE_METHOD_NAME), "fire"),
        set(fld(this, f_REASON), "reason: "),
        set(fld(this, f_UPDATE_FROM_ORIENTATION_CHANGE), "Updating from Orientation Change "),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_DISPLAY_INFO), "Display Info: "),
        set(fld(this, f_FULL), "full"),
        set(fld(this, f_LAST), "last"),
        set(fld(this, f_LAST_HALF), "lastHalf"),
        local(l_size, alen(fld(this, f_last))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_last), l_index), 0),
            set(idx(fld(this, f_lastHalf), l_index), 0),
            set(idx(fld(this, f_full), l_index), 0)]),
        if(scall('JcAndroidUtil', jm_isAndroid, []), [
            set(fld(this, f_scaleLargestTo), 640.0)], [
            set(fld(this, f_scaleLargestTo), 1080.0)])]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getLastHalf, [],
    [nop,
        ret(fld(this, f_lastHalf))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getLast, [],
    [nop,
        ret(fld(this, f_last))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getFull, [],
    [nop,
        ret(fld(this, f_full))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getScaleLargestTo, [],
    [nop,
        ret(fld(this, f_scaleLargestTo))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_setScaleLargestTo, [l_scaleLargestTo],
    [nop,
        set(fld(this, f_scaleLargestTo), conv(d, l_scaleLargestTo))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_setLastSize, [l_aLastWidth, l_aLastHeight, l_reason],
    [nop,
        if(or(ne(idx(fld(this, f_full), fld(this, f_WIDTH)), l_aLastWidth), ne(idx(fld(this, f_full), fld(this, f_HEIGHT)), l_aLastHeight)), [
            do(send(this, jm_setLastSizeForce, [l_aLastWidth, l_aLastHeight, l_reason]))], [])]).

    
jmethod('JcDisplayInfoSingleton', i, jm_setLastSizeForce, [l_aLastWidth, l_aLastHeight, l_reason],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [l_reason]), jm_toString, []), this, fld(this, f_SET_LAST_SIZE_METHOD_NAME)])),
        local(l_aFullWidth, l_aLastWidth),
        local(l_aFullHeight, l_aLastHeight),
        do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(l_stringMaker, jm_append, [fld(this, f_FULL_WIDTH)]), jm_appendint, [l_aFullWidth]), jm_append, [fld(this, f_FULL_HEIGHT)]), jm_appendint, [l_aFullHeight]), jm_append, [send(this, jm_toString, [])]), jm_toString, []), this, fld(this, f_SET_LAST_SIZE_METHOD_NAME)])),
        local(l_operatingSystemInterface, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
        if(send(l_operatingSystemInterface, jm_isOverScan, []), [
            set(l_aLastWidth, bin(i, div, bin(i, mul, l_aLastWidth, send(l_operatingSystemInterface, jm_getOverScanXPercent, [])), 100)),
            set(l_aLastHeight, bin(i, div, bin(i, mul, l_aLastHeight, send(l_operatingSystemInterface, jm_getOverScanYPercent, [])), 100))], []),
        if(send(l_operatingSystemInterface, jm_isScalable, []), [
            if(send(this, jm_isPortraitWH, [l_aLastWidth, l_aLastHeight]), [
                if(cmp(gt, conv(d, l_aLastHeight), fld(this, f_scaleLargestTo)), [
                    set(fld(this, f_displayRatio), bin(d, div, fld(this, f_scaleLargestTo), conv(d, l_aLastHeight))),
                    set(fld(this, f_ratio), bin(d, div, conv(d, l_aLastHeight), fld(this, f_scaleLargestTo))),
                    do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [fld(this, f_ADJUSTING_FOR_SCALING_IN_PORTRAIT)]), jm_appendfloat, [fld(this, f_displayRatio)]), jm_toString, []), this, fld(this, f_SET_LAST_SIZE_METHOD_NAME)])),
                    set(l_aLastWidth, conv(i, bin(d, mul, conv(d, l_aLastWidth), fld(this, f_displayRatio)))),
                    set(l_aLastHeight, conv(i, bin(d, mul, conv(d, l_aLastHeight), fld(this, f_displayRatio)))),
                    do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))], [
                    set(fld(this, f_ratio), 1.0),
                    do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))])], [
                if(cmp(gt, conv(d, l_aLastWidth), fld(this, f_scaleLargestTo)), [
                    set(fld(this, f_displayRatio), bin(d, div, fld(this, f_scaleLargestTo), conv(d, l_aLastWidth))),
                    set(fld(this, f_ratio), bin(d, div, conv(d, l_aLastWidth), fld(this, f_scaleLargestTo))),
                    do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [fld(this, f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE)]), jm_appendfloat, [fld(this, f_displayRatio)]), jm_toString, []), this, fld(this, f_SET_LAST_SIZE_METHOD_NAME)])),
                    set(l_aLastWidth, conv(i, bin(d, mul, conv(d, l_aLastWidth), fld(this, f_displayRatio)))),
                    set(l_aLastHeight, conv(i, bin(d, mul, conv(d, l_aLastHeight), fld(this, f_displayRatio)))),
                    do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))], [
                    set(fld(this, f_ratio), 1.0),
                    do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))])])], []),
        do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(l_stringMaker, jm_append, [fld(this, f_LAST_WIDTH)]), jm_appendint, [l_aLastWidth]), jm_append, [fld(this, f_LAST_HEIGHT)]), jm_appendint, [l_aLastHeight]), jm_toString, []), this, fld(this, f_SET_LAST_SIZE_METHOD_NAME)])),
        set(fld(this, f_xOffset), bin(i, sub, l_aFullWidth, l_aLastWidth)),
        set(fld(this, f_yOffset), bin(i, sub, l_aFullHeight, l_aLastHeight)),
        set(fld(this, f_left), send(fld(this, f_scalableListener), jm_getLeft, [fld(this, f_xOffset)])),
        set(fld(this, f_top), send(fld(this, f_scalableListener), jm_getTop, [fld(this, f_yOffset)])),
        set(idx(fld(this, f_full), fld(this, f_WIDTH)), l_aFullWidth),
        set(idx(fld(this, f_full), fld(this, f_HEIGHT)), l_aFullHeight),
        set(idx(fld(this, f_last), fld(this, f_WIDTH)), l_aLastWidth),
        set(idx(fld(this, f_lastHalf), fld(this, f_WIDTH)), bin(i, shr, idx(fld(this, f_last), fld(this, f_WIDTH)), 1)),
        set(idx(fld(this, f_last), fld(this, f_HEIGHT)), l_aLastHeight),
        set(idx(fld(this, f_lastHalf), fld(this, f_HEIGHT)), bin(i, shr, idx(fld(this, f_last), fld(this, f_HEIGHT)), 1)),
        do(send(scall('JcSWTJOGLProcessor', jm_getInstance, []), jm_setCustom, [l_aLastWidth, l_aLastHeight, fld(this, f_ratio)])),
        do(send(this, jm_add, [fld(this, f_SET_LAST_SIZE_METHOD_NAME)]))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_isPortraitWH, [l_lastWidth, l_lastHeight],
    [nop,
        if(cmp(gt, l_lastHeight, l_lastWidth), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcDisplayInfoSingleton', i, jm_isPortrait, [],
    [nop,
        ret(send(this, jm_isPortraitWH, [idx(fld(this, f_last), fld(this, f_WIDTH)), idx(fld(this, f_last), fld(this, f_HEIGHT))]))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_add, [l_reason],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [fld(this, f_REASON)]), jm_append, [l_reason]), jm_toString, []), this, fld(this, f_FIRE_METHOD_NAME)])),
        do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(this, jm_toStringAppend, [l_stringMaker]), this, fld(this, f_FIRE_METHOD_NAME)])),
        do(send(fld(this, f_list), jm_add, [l_reason]))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_process, [],
    [nop,
        try([
            if(cmp(gt, send(fld(this, f_list), jm_size, []), 0), [
                do(send(this, jm_processForced, []))], []),
            do(send(fld(this, f_list), jm_clear, []))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_FIRE_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcDisplayInfoSingleton', i, jm_processForced, [],
    [nop,
        try([
            local(l_swtJOGLProcessor, scall('JcSWTJOGLProcessor', jm_getInstance, [])),
            do(send(l_swtJOGLProcessor, jm_clear, [])),
            do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_displayChangeEvent)])),
            do(send(scall('JcLastDisplayChangeEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_displayChangeEvent)])),
            do(send(l_swtJOGLProcessor, jm_onSurfaceChanged, []))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_FIRE_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcDisplayInfoSingleton', i, jm_update, [l_displayable, l_reason],
    [nop,
        local(l_aLastWidth, send(l_displayable, jm_getWidth, [])),
        local(l_aLastHeight, send(l_displayable, jm_getHeight, [])),
        local(l_aFullWidth, l_aLastWidth),
        local(l_aFullHeight, l_aLastHeight),
        local(l_stringMaker, new('JcStringMaker', [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(send(send(l_stringMaker, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [l_reason]), jm_append, [fld(this, f_LAST_WIDTH)]), jm_appendint, [l_aLastWidth]), jm_append, [fld(this, f_LAST_HEIGHT)]), jm_appendint, [l_aLastHeight]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [send(this, jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
        if(and(cmp(gt, l_aLastWidth, 0), cmp(gt, l_aLastHeight, 0)), [
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
            if(or(or(not(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL)])), ne(idx(fld(this, f_last), fld(this, f_WIDTH)), l_aLastWidth)), ne(idx(fld(this, f_last), fld(this, f_HEIGHT)), l_aLastHeight)), [
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(l_stringMaker, jm_append, [fld(this, f_UPDATE_FROM_ORIENTATION_CHANGE)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                local(l_operatingSystemInterface, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
                if(send(l_operatingSystemInterface, jm_isOverScan, []), [
                    set(l_aLastWidth, bin(i, div, bin(i, mul, l_aLastWidth, send(l_operatingSystemInterface, jm_getOverScanXPercent, [])), 100)),
                    set(l_aLastHeight, bin(i, div, bin(i, mul, l_aLastHeight, send(l_operatingSystemInterface, jm_getOverScanYPercent, [])), 100))], []),
                if(send(l_operatingSystemInterface, jm_isScalable, []), [
                    if(send(this, jm_isPortraitWH, [l_aLastWidth, l_aLastHeight]), [
                        if(cmp(gt, conv(d, l_aLastHeight), fld(this, f_scaleLargestTo)), [
                            set(fld(this, f_displayRatio), bin(d, div, fld(this, f_scaleLargestTo), conv(d, l_aLastHeight))),
                            set(fld(this, f_ratio), bin(d, div, conv(d, l_aLastHeight), fld(this, f_scaleLargestTo))),
                            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [fld(this, f_ADJUSTING_FOR_SCALING_IN_PORTRAIT)]), jm_appendfloat, [fld(this, f_displayRatio)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                            set(l_aLastWidth, conv(i, bin(d, mul, conv(d, l_aLastWidth), fld(this, f_displayRatio)))),
                            set(l_aLastHeight, conv(i, bin(d, mul, conv(d, l_aLastHeight), fld(this, f_displayRatio)))),
                            do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))], [
                            set(fld(this, f_ratio), 1.0),
                            do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))])], [
                        if(cmp(gt, conv(d, l_aLastWidth), fld(this, f_scaleLargestTo)), [
                            set(fld(this, f_displayRatio), bin(d, div, fld(this, f_scaleLargestTo), conv(d, l_aLastWidth))),
                            set(fld(this, f_ratio), bin(d, div, conv(d, l_aLastWidth), fld(this, f_scaleLargestTo))),
                            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [fld(this, f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE)]), jm_appendfloat, [fld(this, f_displayRatio)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                            set(l_aLastWidth, conv(i, bin(d, mul, conv(d, l_aLastWidth), fld(this, f_displayRatio)))),
                            set(l_aLastHeight, conv(i, bin(d, mul, conv(d, l_aLastHeight), fld(this, f_displayRatio)))),
                            do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))], [
                            set(fld(this, f_ratio), 1.0),
                            do(send(fld(this, f_scalableListener), jm_scale, [fld(this, f_ratio)]))])])], []),
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(l_stringMaker, jm_append, [fld(this, f_UPDATE_FROM_ORIENTATION_CHANGE)]), jm_append, [fld(this, f_LAST_WIDTH)]), jm_appendint, [l_aLastWidth]), jm_append, [fld(this, f_LAST_HEIGHT)]), jm_appendint, [l_aLastHeight]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                set(fld(this, f_xOffset), bin(i, sub, l_aFullWidth, l_aLastWidth)),
                set(fld(this, f_yOffset), bin(i, sub, l_aFullHeight, l_aLastHeight)),
                set(fld(this, f_left), send(fld(this, f_scalableListener), jm_getLeft, [fld(this, f_xOffset)])),
                set(fld(this, f_top), send(fld(this, f_scalableListener), jm_getTop, [fld(this, f_yOffset)])),
                set(idx(fld(this, f_full), fld(this, f_WIDTH)), l_aFullWidth),
                set(idx(fld(this, f_full), fld(this, f_HEIGHT)), l_aFullHeight),
                set(idx(fld(this, f_last), fld(this, f_WIDTH)), l_aLastWidth),
                set(idx(fld(this, f_lastHalf), fld(this, f_WIDTH)), bin(i, shr, idx(fld(this, f_last), fld(this, f_WIDTH)), 1)),
                set(idx(fld(this, f_last), fld(this, f_HEIGHT)), l_aLastHeight),
                set(idx(fld(this, f_lastHalf), fld(this, f_HEIGHT)), bin(i, shr, idx(fld(this, f_last), fld(this, f_HEIGHT)), 1)),
                do(send(scall('JcSWTJOGLProcessor', jm_getInstance, []), jm_setCustom, [l_aLastWidth, l_aLastHeight, fld(this, f_ratio)])),
                do(send(this, jm_add, [fld(fld(this, f_commonStrings), f_UPDATE)]))], [])], [])]).

    
jmethod('JcDisplayInfoSingleton', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        ret(send(this, jm_toStringAppend, [l_stringBuffer]))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_toStringAppend, [l_stringBuffer],
    [nop,
        do(send(l_stringBuffer, jm_append, [fld(this, f_DISPLAY_INFO)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_FULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonLabels), f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [idx(fld(this, f_full), fld(this, f_WIDTH))])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_FULL)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonLabels), f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [idx(fld(this, f_full), fld(this, f_HEIGHT))])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_LAST)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonLabels), f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [idx(fld(this, f_last), fld(this, f_WIDTH))])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_LAST)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonLabels), f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [idx(fld(this, f_last), fld(this, f_HEIGHT))])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_LAST_HALF)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonLabels), f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [idx(fld(this, f_lastHalf), fld(this, f_WIDTH))])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_LAST_HALF)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonLabels), f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [idx(fld(this, f_lastHalf), fld(this, f_HEIGHT))])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [cond(send(this, jm_isPortrait, []), fld(this, f_PORTRAIT), fld(this, f_LANDSCAPE))])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getTop, [],
    [nop,
        ret(fld(this, f_top))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getLeft, [],
    [nop,
        ret(fld(this, f_left))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getLastWidth, [],
    [nop,
        ret(idx(fld(this, f_last), fld(this, f_WIDTH)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getLastHeight, [],
    [nop,
        ret(idx(fld(this, f_last), fld(this, f_HEIGHT)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getLastHalfWidth, [],
    [nop,
        ret(idx(fld(this, f_lastHalf), fld(this, f_WIDTH)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getLastHalfHeight, [],
    [nop,
        ret(idx(fld(this, f_lastHalf), fld(this, f_HEIGHT)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getCustomLastWidth, [],
    [nop,
        ret(idx(fld(this, f_last), fld(this, f_CUSTOM_WIDTH)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getCustomLastHeight, [],
    [nop,
        ret(idx(fld(this, f_last), fld(this, f_CUSTOM_HEIGHT)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getRawLastWidth, [],
    [nop,
        ret(idx(fld(this, f_last), fld(this, f_WIDTH)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getRawLastHeight, [],
    [nop,
        ret(idx(fld(this, f_last), fld(this, f_HEIGHT)))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_setCustom, [l_width, l_height],
    [nop,
        set(idx(fld(this, f_last), fld(this, f_CUSTOM_WIDTH)), l_width),
        set(idx(fld(this, f_lastHalf), fld(this, f_CUSTOM_WIDTH)), bin(i, shr, idx(fld(this, f_last), fld(this, f_CUSTOM_WIDTH)), 1)),
        set(idx(fld(this, f_last), fld(this, f_CUSTOM_HEIGHT)), l_height),
        set(idx(fld(this, f_lastHalf), fld(this, f_CUSTOM_HEIGHT)), bin(i, shr, idx(fld(this, f_last), fld(this, f_CUSTOM_HEIGHT)), 1))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_setScalableListener, [l_scalableListener],
    [nop,
        set(fld(this, f_scalableListener), l_scalableListener)]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getScalableListener, [],
    [nop,
        ret(fld(this, f_scalableListener))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getRatio, [],
    [nop,
        ret(fld(this, f_ratio))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getDisplayRatio, [],
    [nop,
        ret(fld(this, f_displayRatio))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_setOffset, [l_left, l_top],
    [nop,
        set(fld(this, f_left), l_left)]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getxOffset, [],
    [nop,
        ret(fld(this, f_xOffset))]).

    
jmethod('JcDisplayInfoSingleton', i, jm_getyOffset, [],
    [nop,
        ret(fld(this, f_yOffset))]).

