% Generated Code Do Not Modify

jclass('JcOpenGLESNullGraphicsFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.device', class).

jmethod('JcOpenGLESNullGraphicsFactory', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLESNullGraphicsFactory', 'instance'), new('JcOpenGLESGraphics', []))]).

jmethod('JcOpenGLESNullGraphicsFactory', s, jnew, [],
    [ret(alloc('JcOpenGLESNullGraphicsFactory', jinit_JcOpenGLESNullGraphicsFactory, [], false))]).

jmethod('JcOpenGLESNullGraphicsFactory', i, jinit_JcOpenGLESNullGraphicsFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLESNullGraphicsFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLESNullGraphicsFactory', 'instance'))]).

