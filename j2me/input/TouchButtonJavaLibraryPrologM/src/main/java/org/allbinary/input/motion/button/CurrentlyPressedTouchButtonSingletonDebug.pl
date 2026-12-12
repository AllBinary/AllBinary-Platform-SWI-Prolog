% Generated Code Do Not Modify

jclass('JcCurrentlyPressedTouchButtonSingletonDebug', 'JcCurrentlyPressedTouchButtonSingleton', [], [f_string = null, f_listString = null, f_appendText = null, f_PRESSED_AND_FIRED = null, f_PRESSED_AND_NOT_FIRED = null, f_ASSOCIATED_RELEASED_AND_FIRED = null, f_RELEASED_AND_FIRED = null, f_RELEASED_AND_FIRED_2 = null, f_RELEASED_AND_NOT_FIRED = null], ['instanceC' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', s, jclinit, [],
    [nop,
        do(scall('JcCurrentlyPressedTouchButtonSingleton', jclinit, [])),
        set(sf('JcCurrentlyPressedTouchButtonSingletonDebug', 'instanceC'), new('JcCurrentlyPressedTouchButtonSingletonDebug', []))]).

jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', s, jnew, [],
    [ret(alloc('JcCurrentlyPressedTouchButtonSingletonDebug', jinit_JcCurrentlyPressedTouchButtonSingletonDebug, [], false))]).

jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jinit_JcCurrentlyPressedTouchButtonSingletonDebug, [],
    [do(nv(this, 'JcCurrentlyPressedTouchButtonSingleton', jinit_JcCurrentlyPressedTouchButtonSingleton, [])),
        set(fld(this, f_string), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_listString), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_appendText), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_PRESSED_AND_FIRED), "pressed & fired"),
        set(fld(this, f_PRESSED_AND_NOT_FIRED), "pressed in button but not fired"),
        set(fld(this, f_ASSOCIATED_RELEASED_AND_FIRED), "assoc. rel & fired"),
        set(fld(this, f_RELEASED_AND_FIRED), "rel & fired 1"),
        set(fld(this, f_RELEASED_AND_FIRED_2), "rel & fired 2"),
        set(fld(this, f_RELEASED_AND_NOT_FIRED), "rel & not fired")]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCurrentlyPressedTouchButtonSingletonDebug', 'instanceC'))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_appendTouchButtonInput, [l_append, l_touchButtonInput],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_touchButtonInput, jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [l_append])),
        set(fld(this, f_appendText), send(l_stringBuffer, jm_toString, [])),
        set(fld(this, f_string), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_listString)]), jm_append, [fld(this, f_appendText)]), jm_toString, []))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_append, [l_append],
    [nop,
        set(fld(this, f_appendText), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_appendText)]), jm_append, [l_append]), jm_toString, [])),
        set(fld(this, f_string), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_listString)]), jm_append, [fld(this, f_appendText)]), jm_toString, []))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_clearLog, [l_x, l_y],
    [nop,
        set(fld(this, f_appendText), send(send(send(new('JcStringMaker', []), jm_append, [scall('JcGPoint', jm_toStringStatic, [l_x, l_y, 0])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_toString, [])),
        set(fld(this, f_string), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_listString)]), jm_append, [fld(this, f_appendText)]), jm_toString, []))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_releaseAndNotFired, [],
    [nop,
        do(send(this, jm_append, [fld(this, f_RELEASED_AND_NOT_FIRED)]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_releaseAndFired, [l_touchButtonInput],
    [nop,
        do(send(this, jm_appendTouchButtonInput, [fld(this, f_RELEASED_AND_FIRED), l_touchButtonInput]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_releaseAndFired2, [l_touchButtonInput],
    [nop,
        do(send(this, jm_appendTouchButtonInput, [fld(this, f_RELEASED_AND_FIRED_2), l_touchButtonInput]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_releaseAndFiredAssociated, [l_touchButtonInput],
    [nop,
        do(send(this, jm_appendTouchButtonInput, [fld(this, f_ASSOCIATED_RELEASED_AND_FIRED), l_touchButtonInput]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_pressedAndFired, [l_touchButtonInput],
    [nop,
        do(send(this, jm_appendTouchButtonInput, [fld(this, f_PRESSED_AND_FIRED), l_touchButtonInput]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_pressedAndNotFired, [l_touchButtonInput],
    [nop,
        do(send(this, jm_appendTouchButtonInput, [fld(this, f_PRESSED_AND_NOT_FIRED), l_touchButtonInput]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_removeAt, [l_index],
    [nop,
        local(l_touchButtonInput, sup(this, 'JcCurrentlyPressedTouchButtonSingleton', jm_removeAt, [l_index])),
        set(fld(this, f_listString), send(fld(this, f_list), jm_toString, [])),
        set(fld(this, f_string), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_listString)]), jm_append, [fld(this, f_appendText)]), jm_toString, [])),
        ret(l_touchButtonInput)]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_remove, [l_touchButtonInput],
    [nop,
        if(any([and(ne(l_touchButtonInput, null), not(inst(l_touchButtonInput, 'JcTouchButtonInput')))]), [ret(sup(this, 'JcCurrentlyPressedTouchButtonSingleton', jm_remove, [l_touchButtonInput]))], []),
        local(l_isRemoved, sup(this, 'JcCurrentlyPressedTouchButtonSingleton', jm_remove, [l_touchButtonInput])),
        set(fld(this, f_listString), send(fld(this, f_list), jm_toString, [])),
        set(fld(this, f_string), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_listString)]), jm_append, [fld(this, f_appendText)]), jm_toString, [])),
        ret(l_isRemoved)]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_add, [l_touchButtonInput],
    [nop,
        if(any([and(ne(l_touchButtonInput, null), not(inst(l_touchButtonInput, 'JcTouchButtonInput')))]), [ret(sup(this, 'JcCurrentlyPressedTouchButtonSingleton', jm_add, [l_touchButtonInput]))], []),
        do(sup(this, 'JcCurrentlyPressedTouchButtonSingleton', jm_add, [l_touchButtonInput])),
        set(fld(this, f_listString), send(fld(this, f_list), jm_toString, [])),
        set(fld(this, f_string), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_listString)]), jm_append, [fld(this, f_appendText)]), jm_toString, []))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingletonDebug', i, jm_toString, [],
    [nop,
        ret(fld(this, f_string))]).

