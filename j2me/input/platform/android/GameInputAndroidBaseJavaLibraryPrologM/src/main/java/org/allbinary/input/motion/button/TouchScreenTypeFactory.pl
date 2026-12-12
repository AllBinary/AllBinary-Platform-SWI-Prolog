% Generated Code Do Not Modify

jclass('JcTouchScreenTypeFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchScreenTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchScreenTypeFactory', 'instance'), new('JcTouchScreenTypeFactory', []))]).

jmethod('JcTouchScreenTypeFactory', s, jnew, [],
    [ret(alloc('JcTouchScreenTypeFactory', jinit_JcTouchScreenTypeFactory, [], false))]).

jmethod('JcTouchScreenTypeFactory', i, jinit_JcTouchScreenTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTouchScreenTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchScreenTypeFactory', 'instance'))]).

    
jmethod('JcTouchScreenTypeFactory', i, jm_update, [l_activity],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_touchScreenFactory, scall('JcTouchScreenFactory', jm_getInstance, [])),
        local(l_touchScreenTypesFactory, scall('JcTouchScreenTypesFactory', jm_getInstance, [])),
        local(l_configuration, send(send(l_activity, jm_getResources, []), jm_getConfiguration, [])),
        local(l_touchScreen, fld(l_configuration, f_touchscreen)),
        if(eq(l_touchScreen, sf('JcConfiguration', 'TOUCHSCREEN_FINGER')), [
            do(send(l_touchScreenFactory, jm_setTouchScreenType, [fld(l_touchScreenTypesFactory, f_FINGER)])),
            if(not(send(l_touchScreenFactory, jm_isTouch, [])), [
                do(scall('JcPreLogUtil', jm_put, ["Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, fld(l_commonStrings, f_PROCESS)])),
                do(send(l_touchScreenFactory, jm_setTouch, [true]))], [])], [
            if(eq(l_touchScreen, sf('JcConfiguration', 'TOUCHSCREEN_STYLUS')), [
            do(send(l_touchScreenFactory, jm_setTouchScreenType, [fld(l_touchScreenTypesFactory, f_STYLUS)])),
            if(not(send(l_touchScreenFactory, jm_isTouch, [])), [
                do(scall('JcPreLogUtil', jm_put, ["Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, fld(l_commonStrings, f_PROCESS)])),
                do(send(l_touchScreenFactory, jm_setTouch, [true]))], [])], [
            if(eq(l_touchScreen, sf('JcConfiguration', 'TOUCHSCREEN_NOTOUCH')), [
            do(send(l_touchScreenFactory, jm_setTouchScreenType, [fld(l_touchScreenTypesFactory, f_NOTOUCH)]))], [
            if(eq(l_touchScreen, sf('JcConfiguration', 'TOUCHSCREEN_UNDEFINED')), [
            do(send(l_touchScreenFactory, jm_setTouchScreenType, [fld(l_touchScreenTypesFactory, f_UNDEFINED)]))], [])])])])]).

