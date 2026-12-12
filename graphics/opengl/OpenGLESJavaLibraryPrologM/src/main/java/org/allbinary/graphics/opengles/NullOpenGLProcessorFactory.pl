% Generated Code Do Not Modify

jclass('JcNullOpenGLProcessorFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcNullOpenGLProcessorFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullOpenGLProcessorFactory', 'instance'), new('JcOpenGLProcessor', []))]).

jmethod('JcNullOpenGLProcessorFactory', s, jnew, [],
    [ret(alloc('JcNullOpenGLProcessorFactory', jinit_JcNullOpenGLProcessorFactory, [], false))]).

jmethod('JcNullOpenGLProcessorFactory', i, jinit_JcNullOpenGLProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullOpenGLProcessorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullOpenGLProcessorFactory', 'instance'))]).

