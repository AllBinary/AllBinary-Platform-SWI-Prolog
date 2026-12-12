% Generated Code Do Not Modify

jclass('JcOpenGLFeatureUtil', 'JObject', [], [f_anyThreed = false], ['instance' = null], 'org.allbinary.graphics.opengles', class).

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
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_openGLConfiguration, scall('JcOpenGLConfiguration', jm_getInstance, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_anyThreed), and(send(l_openGLConfiguration, jm_isOpenGL, []), or(send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL_2D_AND_3D)]), send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL_3D)]))))]).

    
jmethod('JcOpenGLFeatureUtil', i, jm_isAnyThreed, [],
    [nop,
        ret(fld(this, f_anyThreed))]).

