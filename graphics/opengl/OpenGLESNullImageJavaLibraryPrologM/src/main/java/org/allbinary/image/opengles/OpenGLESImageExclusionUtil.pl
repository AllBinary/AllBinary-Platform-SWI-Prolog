% Generated Code Do Not Modify

jclass('JcOpenGLESImageExclusionUtil', 'JObject', [], [f_list = null], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESImageExclusionUtil', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLESImageExclusionUtil', 'instance'), new('JcOpenGLESImageExclusionUtil', []))]).

jmethod('JcOpenGLESImageExclusionUtil', s, jnew, [],
    [ret(alloc('JcOpenGLESImageExclusionUtil', jinit_JcOpenGLESImageExclusionUtil, [], false))]).

jmethod('JcOpenGLESImageExclusionUtil', i, jinit_JcOpenGLESImageExclusionUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcOpenGLESImageExclusionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLESImageExclusionUtil', 'instance'))]).

    
jmethod('JcOpenGLESImageExclusionUtil', i, jm_isCustomScaling, [l_image],
    [nop,
        ret(false)]).

