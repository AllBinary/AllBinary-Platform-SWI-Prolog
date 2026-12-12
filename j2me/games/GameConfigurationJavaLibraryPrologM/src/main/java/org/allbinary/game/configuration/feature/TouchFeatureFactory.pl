% Generated Code Do Not Modify

jclass('JcTouchFeatureFactory', 'JObject', [], [f_TOUCH_ENABLED = null, f_SHOW_SCREEN_BUTTONS = null, f_AUTO_HIDE_SHOW_SCREEN_BUTTONS = null, f_HIDE_SCREEN_BUTTONS = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcTouchFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchFeatureFactory', 'instance'), new('JcTouchFeatureFactory', []))]).

    
jmethod('JcTouchFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchFeatureFactory', 'instance'))]).

    
jmethod('JcTouchFeatureFactory', s, jnew, [],
    [ret(alloc('JcTouchFeatureFactory', jinit_JcTouchFeatureFactory, [], false))]).

jmethod('JcTouchFeatureFactory', i, jinit_JcTouchFeatureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TOUCH_ENABLED), new('JcTouchFeature', ["Touch Enabled"])),
        set(fld(this, f_SHOW_SCREEN_BUTTONS), new('JcTouchFeature', ["Show"])),
        set(fld(this, f_AUTO_HIDE_SHOW_SCREEN_BUTTONS), new('JcTouchFeature', ["Auto Hide (One Level)"])),
        set(fld(this, f_HIDE_SCREEN_BUTTONS), new('JcTouchFeature', ["Hide"]))]).

