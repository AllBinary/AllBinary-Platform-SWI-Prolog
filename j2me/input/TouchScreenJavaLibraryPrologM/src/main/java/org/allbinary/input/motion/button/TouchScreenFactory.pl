% Generated Code Do Not Modify

jclass('JcTouchScreenFactory', 'JObject', [], [f_logUtil = null, f_touch = false, f_multiTouch = false, f_multiTouchDistinct = false, f_touchScreenType = null], ['SINGLETON' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchScreenFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchScreenFactory', 'SINGLETON'), new('JcTouchScreenFactory', []))]).

    
jmethod('JcTouchScreenFactory', s, jnew, [],
    [ret(alloc('JcTouchScreenFactory', jinit_JcTouchScreenFactory, [], false))]).

jmethod('JcTouchScreenFactory', i, jinit_JcTouchScreenFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_touchScreenType), fld(scall('JcTouchScreenTypesFactory', jm_getInstance, []), f_NOTOUCH)),
        try([
            do(send(this, jm_setTouch, [true])),
            do(send(this, jm_setMultiTouch, [false]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), sf('JcTouchScreenFactory', 'SINGLETON'), fld(l_commonStrings, f_GET_INSTANCE), l_e]))])], none)]).

    
jmethod('JcTouchScreenFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchScreenFactory', 'SINGLETON'))]).

    
jmethod('JcTouchScreenFactory', i, jm_setMultiTouch, [l_multiTouch],
    [nop,
        set(fld(this, f_multiTouch), l_multiTouch)]).

    
jmethod('JcTouchScreenFactory', i, jm_isMultiTouch, [],
    [nop,
        ret(fld(this, f_multiTouch))]).

    
jmethod('JcTouchScreenFactory', i, jm_setTouch, [l_touch],
    [nop,
        set(fld(this, f_touch), l_touch)]).

    
jmethod('JcTouchScreenFactory', i, jm_isTouch, [],
    [nop,
        ret(fld(this, f_touch))]).

    
jmethod('JcTouchScreenFactory', i, jm_setMultiTouchDistinct, [l_multiTouchDistinct],
    [nop,
        set(fld(this, f_multiTouchDistinct), l_multiTouchDistinct)]).

    
jmethod('JcTouchScreenFactory', i, jm_isMultiTouchDistinct, [],
    [nop,
        ret(fld(this, f_multiTouchDistinct))]).

    
jmethod('JcTouchScreenFactory', i, jm_setTouchScreenType, [l_touchScreenType],
    [nop,
        set(fld(this, f_touchScreenType), l_touchScreenType)]).

    
jmethod('JcTouchScreenFactory', i, jm_getTouchScreenType, [],
    [nop,
        ret(fld(this, f_touchScreenType))]).

    
jmethod('JcTouchScreenFactory', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["TouchScreen: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isTouch, [])])),
        do(send(l_stringBuffer, jm_append, [" MultiTouch: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isMultiTouch, [])])),
        do(send(l_stringBuffer, jm_append, [" Distinct MultiTouch: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isMultiTouchDistinct, [])])),
        do(send(l_stringBuffer, jm_append, [" TouchScreenType: "])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getTouchScreenType, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

