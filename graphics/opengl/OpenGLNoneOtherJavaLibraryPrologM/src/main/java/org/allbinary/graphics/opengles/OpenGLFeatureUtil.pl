% Generated Code Do Not Modify

jclass('JcOpenGLFeatureUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLFeatureUtil', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLFeatureUtil', 'instance'), new('JcOpenGLFeatureUtil', []))]).

    
jmethod('JcOpenGLFeatureUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLFeatureUtil', 'instance'))]).

    
jmethod('JcOpenGLFeatureUtil', s, jnew, [],
    [ret(alloc('JcOpenGLFeatureUtil', jinit_JcOpenGLFeatureUtil, [], false))]).

jmethod('JcOpenGLFeatureUtil', i, jinit_JcOpenGLFeatureUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLFeatureUtil', i, jm_isAnyThreed, [],
    [nop,
        ret(false)]).

