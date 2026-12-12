% Generated Code Do Not Modify

jclass('JcEGLConfig', 'JObject', [], [], [], 'javax.microedition.khronos.egl', class).

jmethod('JcEGLConfig', s, jclinit, [],
    [nop]).

    
jmethod('JcEGLConfig', s, jnew, [],
    [ret(alloc('JcEGLConfig', jinit_JcEGLConfig, [], false))]).

jmethod('JcEGLConfig', i, jinit_JcEGLConfig, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        throw(new('JcRuntimeException', []))]).

