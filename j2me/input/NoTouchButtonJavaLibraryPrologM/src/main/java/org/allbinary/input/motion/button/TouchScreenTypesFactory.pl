% Generated Code Do Not Modify

jclass('JcTouchScreenTypesFactory', 'JObject', [], [f_FINGER = null, f_NOTOUCH = null, f_STYLUS = null, f_UNDEFINED = null], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchScreenTypesFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchScreenTypesFactory', 'instance'), new('JcTouchScreenTypesFactory', []))]).

jmethod('JcTouchScreenTypesFactory', s, jnew, [],
    [ret(alloc('JcTouchScreenTypesFactory', jinit_JcTouchScreenTypesFactory, [], false))]).

jmethod('JcTouchScreenTypesFactory', i, jinit_JcTouchScreenTypesFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_FINGER), new('JcTouchScreenType', ["Finger"])),
        set(fld(this, f_NOTOUCH), new('JcTouchScreenType', ["No Touch"])),
        set(fld(this, f_STYLUS), new('JcTouchScreenType', ["Stylus"])),
        set(fld(this, f_UNDEFINED), new('JcTouchScreenType', ["Undefined"]))]).

    
jmethod('JcTouchScreenTypesFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchScreenTypesFactory', 'instance'))]).

