% Generated Code Do Not Modify

jclass('JcOpenGLESGraphicsCompositeFactory', 'JObject', [], [f_openGLESGraphicsFactory = null], ['instance' = null], 'org.allbinary.device', class).

jmethod('JcOpenGLESGraphicsCompositeFactory', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLESGraphicsCompositeFactory', 'instance'), new('JcOpenGLESGraphicsCompositeFactory', []))]).

jmethod('JcOpenGLESGraphicsCompositeFactory', s, jnew, [],
    [ret(alloc('JcOpenGLESGraphicsCompositeFactory', jinit_JcOpenGLESGraphicsCompositeFactory, [], false))]).

jmethod('JcOpenGLESGraphicsCompositeFactory', i, jinit_JcOpenGLESGraphicsCompositeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_openGLESGraphicsFactory), new('JcOpenGLESGraphicsFactory', []))]).

    
jmethod('JcOpenGLESGraphicsCompositeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLESGraphicsCompositeFactory', 'instance'))]).

    
jmethod('JcOpenGLESGraphicsCompositeFactory', i, jm_set, [l_openGLESGraphicsFactory],
    [nop,
        set(fld(this, f_openGLESGraphicsFactory), l_openGLESGraphicsFactory)]).

    
jmethod('JcOpenGLESGraphicsCompositeFactory', i, jm_get, [],
    [nop,
        ret(fld(this, f_openGLESGraphicsFactory))]).

