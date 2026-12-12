% Generated Code Do Not Modify

jclass('JcActivityFractureUtilAPI5', 'JcActivityFractureUtilAPI1', [], [f_FEATURE_TOUCHSCREEN_MULTITOUCH = null, f_FEATURE_TOUCHSCREEN = null, f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = null], ['instance5' = null], 'org.allbinary.android.api5', class).

jmethod('JcActivityFractureUtilAPI5', s, jclinit, [],
    [nop,
        do(scall('JcActivityFractureUtilAPI1', jclinit, [])),
        set(sf('JcActivityFractureUtilAPI5', 'instance5'), new('JcActivityFractureUtilAPI5', []))]).

jmethod('JcActivityFractureUtilAPI5', s, jnew, [],
    [ret(alloc('JcActivityFractureUtilAPI5', jinit_JcActivityFractureUtilAPI5, [], false))]).

jmethod('JcActivityFractureUtilAPI5', i, jinit_JcActivityFractureUtilAPI5, [],
    [do(nv(this, 'JcActivityFractureUtilAPI1', jinit_JcActivityFractureUtilAPI1, [])),
        set(fld(this, f_FEATURE_TOUCHSCREEN_MULTITOUCH), "android.hardware.touchscreen.multitouch"),
        set(fld(this, f_FEATURE_TOUCHSCREEN), "android.hardware.touchscreen"),
        set(fld(this, f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT), "android.hardware.touchscreen.multitouch.distinct")]).

    
jmethod('JcActivityFractureUtilAPI5', s, jm_getInstance, [],
    [nop,
        ret(sf('JcActivityFractureUtilAPI5', 'instance5'))]).

    
jmethod('JcActivityFractureUtilAPI5', i, jm_process, [l_activity],
    [nop,
        local(l_touchScreenFactory, scall('JcTouchScreenFactory', jm_getInstance, [])),
        local(l_touchScreenTypeFactory, scall('JcTouchScreenTypeFactory', jm_getInstance, [])),
        do(send(l_touchScreenFactory, jm_setTouch, [send(this, jm_isTouch, [l_activity])])),
        do(send(l_touchScreenFactory, jm_setMultiTouch, [send(this, jm_isMultiTouch, [l_activity])])),
        do(send(l_touchScreenFactory, jm_setMultiTouchDistinct, [send(this, jm_isMultiTouchDistinct, [l_activity])])),
        do(send(l_touchScreenTypeFactory, jm_update, [l_activity])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(scall('JcPreLogUtil', jm_put, [send(l_touchScreenFactory, jm_toString, []), this, fld(l_commonStrings, f_PROCESS)]))]).

    
jmethod('JcActivityFractureUtilAPI5', i, jm_isTouch, [l_activity],
    [nop,
        ret(send(this, jm_isFeature, [l_activity, fld(this, f_FEATURE_TOUCHSCREEN)]))]).

    
jmethod('JcActivityFractureUtilAPI5', i, jm_isMultiTouch, [l_activity],
    [nop,
        ret(send(this, jm_isFeature, [l_activity, fld(this, f_FEATURE_TOUCHSCREEN_MULTITOUCH)]))]).

    
jmethod('JcActivityFractureUtilAPI5', i, jm_isMultiTouchDistinct, [l_activity],
    [nop,
        ret(send(this, jm_isFeature, [l_activity, fld(this, f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT)]))]).

    
jmethod('JcActivityFractureUtilAPI5', i, jm_isFeature, [l_activity, l_property],
    [nop,
        ret(send(send(l_activity, jm_getPackageManager, []), jm_hasSystemFeature, [l_property]))]).

