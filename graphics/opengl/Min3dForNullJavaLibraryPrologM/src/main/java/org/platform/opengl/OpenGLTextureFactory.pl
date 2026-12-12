% Generated Code Do Not Modify

jclass('JcOpenGLTextureFactory', 'JcPlatformTextureBaseFactory', [], [f_gluUtils = null], ['instance' = null], 'org.platform.opengl', class).

jmethod('JcOpenGLTextureFactory', s, jclinit, [],
    [nop,
        do(scall('JcPlatformTextureBaseFactory', jclinit, [])),
        set(sf('JcOpenGLTextureFactory', 'instance'), new('JcOpenGLTextureFactory', []))]).

    
jmethod('JcOpenGLTextureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLTextureFactory', 'instance'))]).

    
jmethod('JcOpenGLTextureFactory', s, jnew, [],
    [ret(alloc('JcOpenGLTextureFactory', jinit_JcOpenGLTextureFactory, [], false))]).

jmethod('JcOpenGLTextureFactory', i, jinit_JcOpenGLTextureFactory, [],
    [nop,
        do(nv(this, 'JcPlatformTextureBaseFactory', jinit_JcPlatformTextureBaseFactory, [])),
        set(fld(this, f_gluUtils), scall('JcOpenGLGLUUtils', jm_getInstance, []))]).

    
jmethod('JcOpenGLTextureFactory', i, jm_load, [l_gl, l_target, l_level, l_image, l_border, l_flip],
    [nop,
        if(any([and(ne(l_image, null), not(inst(l_image, 'JcImage')))]), [ret(sup(this, 'JcPlatformTextureBaseFactory', jm_load, [l_gl, l_target, l_level, l_image, l_border, l_flip]))], []),
        throw(new('JcRuntimeException', []))]).

