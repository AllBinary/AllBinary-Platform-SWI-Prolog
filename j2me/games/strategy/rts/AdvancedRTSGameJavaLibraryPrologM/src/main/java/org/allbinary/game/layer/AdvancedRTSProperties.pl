% Generated Code Do Not Modify

jclass('JcAdvancedRTSProperties', 'JObject', [], [f_shakeListener = null, f_vibration = null, f_duration = 0, f_waypointBehaviorBase = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAdvancedRTSProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvancedRTSProperties', s, jm_createPropertiesSimulated, [],
    [nop,
        ret(new('JcAdvancedRTSProperties', [sf('JcNoShakeAnimationListener', 'NO_SHAKE_ANIMATION_LISTENER'), sf('JcAllBinaryNoVibration', 'NO_VIBRATION'), 0, new('JcWaypointBehaviorBase', [])]))]).

    
jmethod('JcAdvancedRTSProperties', s, jm_createProperties, [],
    [nop,
        ret(new('JcAdvancedRTSProperties', [scall('JcShakeAnimationListenerFactory', jm_getInstance, []), scall('JcAllBinaryVibration', jm_getInstance, []), bin(i, mul, send(send(fld(scall('JcGameConfigurationCentral', jm_getInstance, []), f_VIBRATION), jm_getValue, []), jm_intValue, []), 100), new('JcWaypointBehaviorBase', [])]))]).

    
jmethod('JcAdvancedRTSProperties', s, jnew, [l_shakeListener, l_vibration, l_duration, l_waypointBehaviorBase],
    [ret(alloc('JcAdvancedRTSProperties', jinit_JcAdvancedRTSProperties, [l_shakeListener, l_vibration, l_duration, l_waypointBehaviorBase], false))]).

jmethod('JcAdvancedRTSProperties', i, jinit_JcAdvancedRTSProperties, [l_shakeListener, l_vibration, l_duration, l_waypointBehaviorBase],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_shakeListener), l_shakeListener),
        set(fld(this, f_vibration), l_vibration),
        set(fld(this, f_duration), l_duration),
        set(fld(this, f_waypointBehaviorBase), l_waypointBehaviorBase)]).

