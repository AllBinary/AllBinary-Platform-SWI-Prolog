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
    [nop]).

    
jmethod('JcFullScreenUtil', i, jm_init, [l_fullScreenInterface],
    [nop]).

    
jmethod('JcFullScreenUtil', i, jm_isScreenChange, [l_isFullScreen],
    [nop,
        ret(false)]).

    
jmethod('JcFullScreenUtil', i, jm_isScreenChangeCanvas, [l_fullScreenInterface],
    [nop,
        ret(send(this, jm_isScreenChange, [send(l_fullScreenInterface, jm_isFullScreenMode, [])]))]).

