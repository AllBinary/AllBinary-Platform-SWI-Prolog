% Generated Code Do Not Modify

jclass('JcOpenGLGLUUtils', 'JObject', [], [], ['instance' = null], 'org.platform.opengl', class).

jmethod('JcOpenGLGLUUtils', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLGLUUtils', 'instance'), new('JcOpenGLGLUUtils', []))]).

jmethod('JcOpenGLGLUUtils', s, jnew, [],
    [ret(alloc('JcOpenGLGLUUtils', jinit_JcOpenGLGLUUtils, [], false))]).

jmethod('JcOpenGLGLUUtils', i, jinit_JcOpenGLGLUUtils, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLGLUUtils', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLGLUUtils', 'instance'))]).

    
jmethod('JcOpenGLGLUUtils', i, jm_makeByteBuffer, [l_bmp, l_flip],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLGLUUtils', i, jm_texImage2D, [l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_openGLESImage, l_border, l_flip],
    [ret(overload(this, [jm_texImage2D__1, jm_texImage2D__2], [['L:JcGL10', 'T', 'I', 'I', 'Z', 'L:JcOpenGLESImage', 'I', 'Z'], ['L:JcGL10', 'T', 'I', 'I', 'Z', 'L:JcOpenGLBitmap', 'I', 'Z']], [l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_openGLESImage, l_border, l_flip]))]).

jmethod('JcOpenGLGLUUtils', i, jm_texImage2D__1, [l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_openGLESImage, l_border, l_flip],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLGLUUtils', i, jm_texImage2D__2, [l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_bitmap, l_border, l_flip],
    [nop,
        throw(new('JcRuntimeException', []))]).

