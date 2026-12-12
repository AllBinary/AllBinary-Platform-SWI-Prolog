% Generated Code Do Not Modify

jclass('JcOpenGLESGraphicsFactory', 'JObject', [], [], [], 'org.allbinary.device', class).

jmethod('JcOpenGLESGraphicsFactory', s, jclinit, [],
    [nop]).

jmethod('JcOpenGLESGraphicsFactory', s, jnew, [],
    [ret(alloc('JcOpenGLESGraphicsFactory', jinit_JcOpenGLESGraphicsFactory, [], false))]).

jmethod('JcOpenGLESGraphicsFactory', i, jinit_JcOpenGLESGraphicsFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLESGraphicsFactory', i, jm_getOpenGLESGraphicsInstance, [],
    [nop,
        ret(scall('JcOpenGLESNullGraphicsFactory', jm_getInstance, []))]).

