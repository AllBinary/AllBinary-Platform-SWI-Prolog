% Generated Code Do Not Modify

jclass('JcOpenGLGLU', 'JObject', [], [], ['instance' = null], 'org.platform.opengl', class).

jmethod('JcOpenGLGLU', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLGLU', 'instance'), new('JcOpenGLGLU', []))]).

jmethod('JcOpenGLGLU', s, jnew, [],
    [ret(alloc('JcOpenGLGLU', jinit_JcOpenGLGLU, [], false))]).

jmethod('JcOpenGLGLU', i, jinit_JcOpenGLGLU, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLGLU', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLGLU', 'instance'))]).

    
jmethod('JcOpenGLGLU', i, jm_gluLookAt, [l_gl, l_eyeX, l_eyeY, l_eyeZ, l_centerX, l_centerY, l_centerZ, l_upX, l_upY, l_upZ],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLGLU', i, jm_gluProject, [l_gl, l_objX, l_objY, l_objZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_win, l_winOffset],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLGLU', i, jm_gluUnProject, [l_gl, l_winX, l_winY, l_winZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_obj, l_objOffset],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcOpenGLGLU', i, jm_glFrustumf, [l_gl, l_lt, l_rt, l_btm, l_top, l_zNear, l_zFar],
    [nop,
        throw(new('JcRuntimeException', []))]).

