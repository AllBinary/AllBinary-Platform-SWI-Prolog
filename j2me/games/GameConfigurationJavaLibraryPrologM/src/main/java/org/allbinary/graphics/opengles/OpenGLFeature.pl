% Generated Code Do Not Modify

jclass('JcOpenGLFeature', 'JcFeature', [], [], [], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLFeature', s, jclinit, [],
    [nop,
        do(scall('JcFeature', jclinit, []))]).

    
jmethod('JcOpenGLFeature', s, jnew, [l_name],
    [ret(alloc('JcOpenGLFeature', jinit_JcOpenGLFeature, [l_name], false))]).

jmethod('JcOpenGLFeature', i, jinit_JcOpenGLFeature, [l_name],
    [nop,
        do(nv(this, 'JcFeature', jinit_JcFeature, [l_name]))]).

