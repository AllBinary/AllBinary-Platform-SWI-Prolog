% Generated Code Do Not Modify

jclass('JcOpenGLImageUtil', 'JcOpenGLImageUtilBase', [], [], ['instance' = null], 'org.platform.graphics', class).

jmethod('JcOpenGLImageUtil', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLImageUtilBase', jclinit, [])),
        set(sf('JcOpenGLImageUtil', 'instance'), new('JcOpenGLImageUtil', []))]).

jmethod('JcOpenGLImageUtil', s, jnew, [],
    [ret(alloc('JcOpenGLImageUtil', jinit_JcOpenGLImageUtil, [], false))]).

jmethod('JcOpenGLImageUtil', i, jinit_JcOpenGLImageUtil, [],
    [do(nv(this, 'JcOpenGLImageUtilBase', jinit_JcOpenGLImageUtilBase, []))]).

    
jmethod('JcOpenGLImageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLImageUtil', 'instance'))]).

