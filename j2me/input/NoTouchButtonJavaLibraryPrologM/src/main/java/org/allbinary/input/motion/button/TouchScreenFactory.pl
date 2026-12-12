% Generated Code Do Not Modify

jclass('JcTouchScreenFactory', 'JObject', [], [f_multiTouch = false, f_touch = false, f_touchScreenType = null], ['SINGLETON' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchScreenFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchScreenFactory', 'SINGLETON'), new('JcTouchScreenFactory', []))]).

    
jmethod('JcTouchScreenFactory', s, jnew, [],
    [ret(alloc('JcTouchScreenFactory', jinit_JcTouchScreenFactory, [], false))]).

jmethod('JcTouchScreenFactory', i, jinit_JcTouchScreenFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_touchScreenType), fld(scall('JcTouchScreenTypesFactory', jm_getInstance, []), f_NOTOUCH))]).

    
jmethod('JcTouchScreenFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchScreenFactory', 'SINGLETON'))]).

    
jmethod('JcTouchScreenFactory', i, jm_isMultiTouch, [],
    [nop,
        ret(fld(this, f_multiTouch))]).

    
jmethod('JcTouchScreenFactory', i, jm_setTouch, [l_touch],
    [nop]).

    
jmethod('JcTouchScreenFactory', i, jm_isTouch, [],
    [nop,
        ret(fld(this, f_touch))]).

    
jmethod('JcTouchScreenFactory', i, jm_getTouchScreenType, [],
    [nop,
        ret(fld(this, f_touchScreenType))]).

