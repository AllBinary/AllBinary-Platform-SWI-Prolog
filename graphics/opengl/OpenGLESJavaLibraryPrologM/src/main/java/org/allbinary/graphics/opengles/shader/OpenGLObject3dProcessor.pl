% Generated Code Do Not Modify

jclass('JcOpenGLObject3dProcessor', 'JObject', [], [f_commonStrings = null], [], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcOpenGLObject3dProcessor', s, jclinit, [],
    [nop]).

jmethod('JcOpenGLObject3dProcessor', s, jnew, [],
    [ret(alloc('JcOpenGLObject3dProcessor', jinit_JcOpenGLObject3dProcessor, [], false))]).

jmethod('JcOpenGLObject3dProcessor', i, jinit_JcOpenGLObject3dProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcOpenGLObject3dProcessor', i, jm_process, [l_gl, l_object3d],
    [nop]).

    
jmethod('JcOpenGLObject3dProcessor', i, jm_process, [l_gl, l_object3d, l_index],
    [nop]).

