% Generated Code Do Not Modify

jclass('JcOpenGLVUtil', 'JcOpenGLVUtilBase', [], [], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLVUtil', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLVUtilBase', jclinit, [])),
        set(sf('JcOpenGLVUtil', 'instance'), new('JcOpenGLVUtil', []))]).

jmethod('JcOpenGLVUtil', s, jnew, [],
    [ret(alloc('JcOpenGLVUtil', jinit_JcOpenGLVUtil, [], false))]).

jmethod('JcOpenGLVUtil', i, jinit_JcOpenGLVUtil, [],
    [do(nv(this, 'JcOpenGLVUtilBase', jinit_JcOpenGLVUtilBase, []))]).

    
jmethod('JcOpenGLVUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLVUtil', 'instance'))]).

