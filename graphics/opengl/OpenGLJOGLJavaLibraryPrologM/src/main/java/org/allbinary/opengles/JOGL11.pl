% Generated Code Do Not Modify

jclass('JcJOGL11', 'JcJOGL10', ['JcGL11'], [f_gl11 = null], [], 'org.allbinary.opengles', class).

jmethod('JcJOGL11', s, jclinit, [],
    [nop,
        do(scall('JcJOGL10', jclinit, []))]).

    
jmethod('JcJOGL11', s, jnew, [l_gl],
    [ret(alloc('JcJOGL11', jinit_JcJOGL11, [l_gl], false))]).

jmethod('JcJOGL11', i, jinit_JcJOGL11, [l_gl],
    [nop,
        do(nv(this, 'JcJOGL11', jinit_JcJOGL11, [l_gl, l_gl]))]).

    
jmethod('JcJOGL11', s, jnew, [l_gl, l_gl2],
    [ret(alloc('JcJOGL11', jinit_JcJOGL11, [l_gl, l_gl2], false))]).

jmethod('JcJOGL11', i, jinit_JcJOGL11, [l_gl, l_gl2],
    [nop,
        do(nv(this, 'JcJOGL10', jinit_JcJOGL10, [l_gl, l_gl2])),
        set(fld(this, f_gl11), send(this, jm_getJOGLGL, []))]).

    
jmethod('JcJOGL11', i, jm_glBindBuffer, [l_target, l_buffer],
    [nop,
        do(send(fld(this, f_gl11), jm_glBindBuffer, [l_target, l_buffer]))]).

    
jmethod('JcJOGL11', i, jm_glBufferData, [l_target, l_size, l_data, l_usage],
    [nop,
        do(send(fld(this, f_gl11), jm_glBufferData, [l_target, l_size, l_data, l_usage]))]).

    
jmethod('JcJOGL11', i, jm_glBufferSubData, [l_target, l_offset, l_size, l_data],
    [nop,
        do(send(fld(this, f_gl11), jm_glBufferSubData, [l_target, l_offset, l_size, l_data]))]).

    
jmethod('JcJOGL11', i, jm_glClipPlanef, [l_plane, l_equation, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glClipPlanef, [l_plane, l_equation, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glClipPlanef, [l_plane, l_equation],
    [nop,
        do(send(fld(this, f_gl11), jm_glClipPlanef, [l_plane, l_equation]))]).

    
jmethod('JcJOGL11', i, jm_glColor4ub, [l_red, l_green, l_blue, l_alpha],
    [nop,
        do(send(fld(this, f_gl11), jm_glColor4ub, [l_red, l_green, l_blue, l_alpha]))]).

    
jmethod('JcJOGL11', i, jm_glColorPointer, [l_size, l_type, l_stride, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glColorPointer, [l_size, l_type, l_stride, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glDeleteBuffers, [l_n, l_buffers, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glDeleteBuffers, [l_n, l_buffers, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glDeleteBuffers, [l_n, l_buffers],
    [nop,
        do(send(fld(this, f_gl11), jm_glDeleteBuffers, [l_n, l_buffers]))]).

    
jmethod('JcJOGL11', i, jm_glDrawElements, [l_mode, l_count, l_type, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glDrawElements, [l_mode, l_count, l_type, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGenBuffers, [l_n, l_buffers, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGenBuffers, [l_n, l_buffers, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGenBuffers, [l_n, l_buffers],
    [nop,
        do(send(fld(this, f_gl11), jm_glGenBuffers, [l_n, l_buffers]))]).

    
jmethod('JcJOGL11', i, jm_glGetBufferParameteriv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetBufferParameteriv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetBufferParameteriv, [l_target, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetBufferParameteriv, [l_target, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glGetClipPlanef, [l_pname, l_eqn, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetClipPlanef, [l_pname, l_eqn, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetClipPlanef, [l_pname, l_eqn],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetClipPlanef, [l_pname, l_eqn]))]).

    
jmethod('JcJOGL11', i, jm_glGetFloatv, [l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetFloatv, [l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetFloatv, [l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetFloatv, [l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glGetLightfv, [l_light, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetLightfv, [l_light, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetLightfv, [l_light, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetLightfv, [l_light, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glGetMaterialfv, [l_face, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetMaterialfv, [l_face, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetMaterialfv, [l_face, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetMaterialfv, [l_face, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glGetTexEnviv, [l_env, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetTexEnviv, [l_env, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetTexEnviv, [l_env, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetTexEnviv, [l_env, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glGetTexParameterfv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetTexParameterfv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetTexParameterfv, [l_target, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetTexParameterfv, [l_target, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glGetTexParameteriv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetTexParameteriv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glGetTexParameteriv, [l_target, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glGetTexParameteriv, [l_target, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glIsBuffer, [l_buffer],
    [nop,
        ret(send(fld(this, f_gl11), jm_glIsBuffer, [l_buffer]))]).

    
jmethod('JcJOGL11', i, jm_glIsEnabled, [l_cap],
    [nop,
        ret(send(fld(this, f_gl11), jm_glIsEnabled, [l_cap]))]).

    
jmethod('JcJOGL11', i, jm_glIsTexture, [l_texture],
    [nop,
        ret(send(fld(this, f_gl11), jm_glIsTexture, [l_texture]))]).

    
jmethod('JcJOGL11', i, jm_glNormalPointer, [l_type, l_stride, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glNormalPointer, [l_type, l_stride, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glPointParameterf, [l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl11), jm_glPointParameterf, [l_pname, l_param]))]).

    
jmethod('JcJOGL11', i, jm_glPointParameterfv, [l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glPointParameterfv, [l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glPointParameterfv, [l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glPointParameterfv, [l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glTexCoordPointer, [l_size, l_type, l_stride, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexCoordPointer, [l_size, l_type, l_stride, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glTexEnvi, [l_target, l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexEnvi, [l_target, l_pname, l_param]))]).

    
jmethod('JcJOGL11', i, jm_glTexEnviv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexEnviv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glTexEnviv, [l_target, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexEnviv, [l_target, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glTexParameterfv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexParameterfv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glTexParameterfv, [l_target, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexParameterfv, [l_target, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glTexParameteri, [l_target, l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexParameteri, [l_target, l_pname, l_param]))]).

    
jmethod('JcJOGL11', i, jm_glTexParameteriv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexParameteriv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glTexParameteriv, [l_target, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexParameteriv, [l_target, l_pname, l_params]))]).

    
jmethod('JcJOGL11', i, jm_glTexParameterxv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glTexParameteriv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL11', i, jm_glVertexPointer, [l_size, l_type, l_stride, l_offset],
    [nop,
        do(send(fld(this, f_gl11), jm_glVertexPointer, [l_size, l_type, l_stride, l_offset]))]).

