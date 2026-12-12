% Generated Code Do Not Modify

jclass('JcNullOpenGLTextureProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcNullOpenGLTextureProcessor', s, jclinit, [],
    [nop,
        set(sf('JcNullOpenGLTextureProcessor', 'instance'), new('JcOpenGLObject3dProcessor', []))]).

jmethod('JcNullOpenGLTextureProcessor', s, jnew, [],
    [ret(alloc('JcNullOpenGLTextureProcessor', jinit_JcNullOpenGLTextureProcessor, [], false))]).

jmethod('JcNullOpenGLTextureProcessor', i, jinit_JcNullOpenGLTextureProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullOpenGLTextureProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullOpenGLTextureProcessor', 'instance'))]).

