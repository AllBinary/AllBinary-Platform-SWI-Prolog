% Generated Code Do Not Modify

jclass('JcFullScreenUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.canvas', class).

jmethod('JcFullScreenUtil', s, jclinit, [],
    [nop,
        set(sf('JcFullScreenUtil', 'instance'), new('JcFullScreenUtil', []))]).

jmethod('JcFullScreenUtil', s, jnew, [],
    [ret(alloc('JcFullScreenUtil', jinit_JcFullScreenUtil, [], false))]).

jmethod('JcFullScreenUtil', i, jinit_JcFullScreenUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFullScreenUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFullScreenUtil', 'instance'))]).

    
jmethod('JcFullScreenUtil', i, jm_initOnRun, [l_fullScreenInterface, l_commandListener],
    [nop,
        do(send(l_fullScreenInterface, jm_waitOnNotify, [0])),
        if(ne(l_commandListener, null), [
            do(send(this, jm_init, [l_fullScreenInterface]))], [])]).

    
jmethod('JcFullScreenUtil', i, jm_init, [l_fullScreenInterface],
    [nop,
        local(l_mainFeatureFactory, scall('JcMainFeatureFactory', jm_getInstance, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(l_mainFeatureFactory, f_FULL_SCREEN)]), [
            do(send(l_fullScreenInterface, jm_setFullScreenMode, [true]))], [
            do(send(l_fullScreenInterface, jm_setFullScreenMode, [false]))])]).

    
jmethod('JcFullScreenUtil', i, jm_isScreenChange, [l_isFullScreen],
    [nop,
        local(l_mainFeatureFactory, scall('JcMainFeatureFactory', jm_getInstance, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(ne(send(l_features, jm_isFeature, [fld(l_mainFeatureFactory, f_FULL_SCREEN)]), l_isFullScreen), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcFullScreenUtil', i, jm_isScreenChangeCanvas, [l_fullScreenInterface],
    [nop,
        ret(send(this, jm_isScreenChange, [send(l_fullScreenInterface, jm_isFullScreenMode, [])]))]).

