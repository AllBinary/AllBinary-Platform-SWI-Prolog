% Generated Code Do Not Modify

jclass('JcJOGL10', 'JObject', ['JcGL10'], [f_RED = null, f_GREEN = null, f_BLUE = null, f_ALPHA = null, f_PNAME = null, f__PNAME = null, f_PARAM = null, f_PARAMS = null, f_LIGHT = null, f_FACE = null, f_TARGET = null, f_gl10 = null, f_glu = null, f_GL_LINE = 0, f_GL_QUAD_STRIP = 0], [], 'org.allbinary.opengles', class).

jmethod('JcJOGL10', s, jclinit, [],
    [nop]).

    
jmethod('JcJOGL10', s, jnew, [l_gl, l_gl2],
    [ret(alloc('JcJOGL10', jinit_JcJOGL10, [l_gl, l_gl2], false))]).

jmethod('JcJOGL10', i, jinit_JcJOGL10, [l_gl, l_gl2],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RED), "red: "),
        set(fld(this, f_GREEN), " green: "),
        set(fld(this, f_BLUE), " blue: "),
        set(fld(this, f_ALPHA), " alpha: "),
        set(fld(this, f_PNAME), "pname: "),
        set(fld(this, f__PNAME), " pname: "),
        set(fld(this, f_PARAM), " param: "),
        set(fld(this, f_PARAMS), " params: "),
        set(fld(this, f_LIGHT), "light: "),
        set(fld(this, f_FACE), "face: "),
        set(fld(this, f_TARGET), "target: "),
        set(fld(this, f_gl10), l_gl2),
        set(fld(this, f_glu), scall('JcGLU', jm_createGLU, [fld(this, f_gl10)])),
        set(fld(this, f_GL_LINE), sf('JcGL2', 'GL_LINE')),
        set(fld(this, f_GL_QUAD_STRIP), sf('JcGL2', 'GL_QUAD_STRIP'))]).

    
jmethod('JcJOGL10', i, jm_getJOGLGL, [],
    [nop,
        ret(fld(this, f_gl10))]).

    
jmethod('JcJOGL10', i, jm_glActiveTexture, [l_texture],
    [nop,
        do(send(fld(this, f_gl10), jm_glActiveTexture, [l_texture]))]).

    
jmethod('JcJOGL10', i, jm_glAlphaFunc, [l_func, l_ref],
    [nop,
        do(send(fld(this, f_gl10), jm_glAlphaFunc, [l_func, l_ref]))]).

    
jmethod('JcJOGL10', i, jm_glBindTexture, [l_target, l_texture],
    [nop,
        do(send(fld(this, f_gl10), jm_glBindTexture, [l_target, l_texture]))]).

    
jmethod('JcJOGL10', i, jm_glBlendFunc, [l_sfactor, l_dfactor],
    [nop,
        do(send(fld(this, f_gl10), jm_glBlendFunc, [l_sfactor, l_dfactor]))]).

    
jmethod('JcJOGL10', i, jm_glClear, [l_mask],
    [nop,
        do(send(fld(this, f_gl10), jm_glClear, [l_mask]))]).

    
jmethod('JcJOGL10', i, jm_glClearColor, [l_red, l_green, l_blue, l_alpha],
    [nop,
        do(send(fld(this, f_gl10), jm_glClearColor, [l_red, l_green, l_blue, l_alpha]))]).

    
jmethod('JcJOGL10', i, jm_glClearDepthf, [l_depth],
    [nop,
        do(send(fld(this, f_gl10), jm_glClearDepthf, [l_depth]))]).

    
jmethod('JcJOGL10', i, jm_glClearStencil, [l_s],
    [nop,
        do(send(fld(this, f_gl10), jm_glClearStencil, [l_s]))]).

    
jmethod('JcJOGL10', i, jm_glClientActiveTexture, [l_texture],
    [nop,
        do(send(fld(this, f_gl10), jm_glClientActiveTexture, [l_texture]))]).

    
jmethod('JcJOGL10', i, jm_glColor4f, [l_red, l_green, l_blue, l_alpha],
    [nop,
        do(send(fld(this, f_gl10), jm_glColor4f, [l_red, l_green, l_blue, l_alpha]))]).

    
jmethod('JcJOGL10', i, jm_glColorMask, [l_red, l_green, l_blue, l_alpha],
    [nop,
        do(send(fld(this, f_gl10), jm_glColorMask, [l_red, l_green, l_blue, l_alpha]))]).

    
jmethod('JcJOGL10', i, jm_glColorPointer, [l_size, l_type, l_stride, l_pointer],
    [nop,
        do(send(fld(this, f_gl10), jm_glColorPointer, [l_size, l_type, l_stride, l_pointer]))]).

    
jmethod('JcJOGL10', i, jm_glCompressedTexImage2D, [l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data],
    [nop,
        do(send(fld(this, f_gl10), jm_glCompressedTexImage2D, [l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data]))]).

    
jmethod('JcJOGL10', i, jm_glCompressedTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data],
    [nop,
        do(send(fld(this, f_gl10), jm_glCompressedTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data]))]).

    
jmethod('JcJOGL10', i, jm_glCopyTexImage2D, [l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border],
    [nop,
        do(send(fld(this, f_gl10), jm_glCopyTexImage2D, [l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border]))]).

    
jmethod('JcJOGL10', i, jm_glCopyTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height],
    [nop,
        do(send(fld(this, f_gl10), jm_glCopyTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height]))]).

    
jmethod('JcJOGL10', i, jm_glCullFace, [l_mode],
    [nop,
        do(send(fld(this, f_gl10), jm_glCullFace, [l_mode]))]).

    
jmethod('JcJOGL10', i, jm_glDeleteTextures, [l_n, l_textures, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glDeleteTextures, [l_n, l_textures, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glDeleteTextures, [l_n, l_textures],
    [nop,
        do(send(fld(this, f_gl10), jm_glDeleteTextures, [l_n, l_textures]))]).

    
jmethod('JcJOGL10', i, jm_glDepthFunc, [l_func],
    [nop,
        do(send(fld(this, f_gl10), jm_glDepthFunc, [l_func]))]).

    
jmethod('JcJOGL10', i, jm_glDepthMask, [l_flag],
    [nop,
        do(send(fld(this, f_gl10), jm_glDepthMask, [l_flag]))]).

    
jmethod('JcJOGL10', i, jm_glDepthRangef, [l_zNear, l_zFar],
    [nop,
        do(send(fld(this, f_gl10), jm_glDepthRangef, [l_zNear, l_zFar]))]).

    
jmethod('JcJOGL10', i, jm_glDisable, [l_cap],
    [nop,
        do(send(fld(this, f_gl10), jm_glDisable, [l_cap]))]).

    
jmethod('JcJOGL10', i, jm_glDisableClientState, [l_array],
    [nop,
        do(send(fld(this, f_gl10), jm_glDisableClientState, [l_array]))]).

    
jmethod('JcJOGL10', i, jm_glDrawArrays, [l_mode, l_first, l_count],
    [nop,
        do(send(fld(this, f_gl10), jm_glDrawArrays, [l_mode, l_first, l_count]))]).

    
jmethod('JcJOGL10', i, jm_glDrawElements, [l_mode, l_count, l_type, l_indices],
    [nop,
        do(send(fld(this, f_gl10), jm_glDrawElements, [l_mode, l_count, l_type, l_indices]))]).

    
jmethod('JcJOGL10', i, jm_glEnable, [l_cap],
    [nop,
        do(send(fld(this, f_gl10), jm_glEnable, [l_cap]))]).

    
jmethod('JcJOGL10', i, jm_glEnableClientState, [l_array],
    [nop,
        do(send(fld(this, f_gl10), jm_glEnableClientState, [l_array]))]).

    
jmethod('JcJOGL10', i, jm_glFinish, [],
    [nop,
        do(send(fld(this, f_gl10), jm_glFinish, []))]).

    
jmethod('JcJOGL10', i, jm_glFlush, [],
    [nop,
        do(send(fld(this, f_gl10), jm_glFlush, []))]).

    
jmethod('JcJOGL10', i, jm_glFogf, [l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glFogf, [l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glFogfv, [l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glFogfv, [l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glFogfv, [l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl10), jm_glFogfv, [l_pname, l_params]))]).

    
jmethod('JcJOGL10', i, jm_glFrontFace, [l_mode],
    [nop,
        do(send(fld(this, f_gl10), jm_glFrontFace, [l_mode]))]).

    
jmethod('JcJOGL10', i, jm_glFrustumf, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar],
    [nop,
        do(send(fld(this, f_gl10), jm_glFrustumf, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar]))]).

    
jmethod('JcJOGL10', i, jm_glGenTextures, [l_n, l_textures, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glGenTextures, [l_n, l_textures, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glGenTextures, [l_n, l_textures],
    [nop,
        do(send(fld(this, f_gl10), jm_glGenTextures, [l_n, l_textures]))]).

    
jmethod('JcJOGL10', i, jm_glGetError, [],
    [nop,
        ret(send(fld(this, f_gl10), jm_glGetError, []))]).

    
jmethod('JcJOGL10', i, jm_glGetIntegerv, [l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glGetIntegerv, [l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glGetIntegerv, [l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl10), jm_glGetIntegerv, [l_pname, l_params]))]).

    
jmethod('JcJOGL10', i, jm_glGetString, [l_name],
    [nop,
        ret(send(fld(this, f_gl10), jm_glGetString, [l_name]))]).

    
jmethod('JcJOGL10', i, jm_glHint, [l_target, l_mode],
    [nop,
        do(send(fld(this, f_gl10), jm_glHint, [l_target, l_mode]))]).

    
jmethod('JcJOGL10', i, jm_glLightModelf, [l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glLightModelf, [l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glLightModelfv, [l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glLightModelfv, [l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glLightModelfv, [l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl10), jm_glLightModelfv, [l_pname, l_params]))]).

    
jmethod('JcJOGL10', i, jm_glLightf, [l_light, l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glLightf, [l_light, l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glLightfv, [l_light, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glLightfv, [l_light, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glLightfv, [l_light, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl10), jm_glLightfv, [l_light, l_pname, l_params]))]).

    
jmethod('JcJOGL10', i, jm_glLineWidth, [l_width],
    [nop,
        do(send(fld(this, f_gl10), jm_glLineWidth, [l_width]))]).

    
jmethod('JcJOGL10', i, jm_glLoadIdentity, [],
    [nop,
        do(send(fld(this, f_gl10), jm_glLoadIdentity, []))]).

    
jmethod('JcJOGL10', i, jm_glLoadMatrixf, [l_m, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glLoadMatrixf, [l_m, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glLoadMatrixf, [l_m],
    [nop,
        do(send(fld(this, f_gl10), jm_glLoadMatrixf, [l_m]))]).

    
jmethod('JcJOGL10', i, jm_glLogicOp, [l_opcode],
    [nop,
        do(send(fld(this, f_gl10), jm_glLogicOp, [l_opcode]))]).

    
jmethod('JcJOGL10', i, jm_glMaterialf, [l_face, l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glMaterialf, [l_face, l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glMaterialfv, [l_face, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glMaterialfv, [l_face, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glMaterialfv, [l_face, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl10), jm_glMaterialfv, [l_face, l_pname, l_params]))]).

    
jmethod('JcJOGL10', i, jm_glMatrixMode, [l_mode],
    [nop,
        do(send(fld(this, f_gl10), jm_glMatrixMode, [l_mode]))]).

    
jmethod('JcJOGL10', i, jm_glMultMatrixf, [l_m, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glMultMatrixf, [l_m, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glMultMatrixf, [l_m],
    [nop,
        do(send(fld(this, f_gl10), jm_glMultMatrixf, [l_m]))]).

    
jmethod('JcJOGL10', i, jm_glMultiTexCoord4f, [l_target, l_s, l_t, l_r, l_q],
    [nop,
        do(send(fld(this, f_gl10), jm_glMultiTexCoord4f, [l_target, l_s, l_t, l_r, l_q]))]).

    
jmethod('JcJOGL10', i, jm_glNormal3f, [l_nx, l_ny, l_nz],
    [nop,
        do(send(fld(this, f_gl10), jm_glNormal3f, [l_nx, l_ny, l_nz]))]).

    
jmethod('JcJOGL10', i, jm_glNormalPointer, [l_type, l_stride, l_pointer],
    [nop,
        do(send(fld(this, f_gl10), jm_glNormalPointer, [l_type, l_stride, l_pointer]))]).

    
jmethod('JcJOGL10', i, jm_glOrthof, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar],
    [nop,
        do(send(fld(this, f_gl10), jm_glOrthof, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar]))]).

    
jmethod('JcJOGL10', i, jm_glPixelStorei, [l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glPixelStorei, [l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glPointSize, [l_size],
    [nop,
        do(send(fld(this, f_gl10), jm_glPointSize, [l_size]))]).

    
jmethod('JcJOGL10', i, jm_glPolygonOffset, [l_factor, l_units],
    [nop,
        do(send(fld(this, f_gl10), jm_glPolygonOffset, [l_factor, l_units]))]).

    
jmethod('JcJOGL10', i, jm_glPopMatrix, [],
    [nop,
        do(send(fld(this, f_gl10), jm_glPopMatrix, []))]).

    
jmethod('JcJOGL10', i, jm_glPushMatrix, [],
    [nop,
        do(send(fld(this, f_gl10), jm_glPushMatrix, []))]).

    
jmethod('JcJOGL10', i, jm_glReadPixels, [l_x, l_y, l_width, l_height, l_format, l_type, l_pixels],
    [nop,
        do(send(fld(this, f_gl10), jm_glReadPixels, [l_x, l_y, l_width, l_height, l_format, l_type, l_pixels]))]).

    
jmethod('JcJOGL10', i, jm_glRotatef, [l_angle, l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_gl10), jm_glRotatef, [l_angle, l_x, l_y, l_z]))]).

    
jmethod('JcJOGL10', i, jm_glRotatex, [l_angle, l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_gl10), jm_glRotatef, [l_angle, l_x, l_y, l_z]))]).

    
jmethod('JcJOGL10', i, jm_glSampleCoverage, [l_value, l_invert],
    [nop,
        do(send(fld(this, f_gl10), jm_glSampleCoverage, [l_value, l_invert]))]).

    
jmethod('JcJOGL10', i, jm_glScalef, [l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_gl10), jm_glScalef, [l_x, l_y, l_z]))]).

    
jmethod('JcJOGL10', i, jm_glScalex, [l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_gl10), jm_glScalef, [l_x, l_y, l_z]))]).

    
jmethod('JcJOGL10', i, jm_glScissor, [l_x, l_y, l_width, l_height],
    [nop,
        do(send(fld(this, f_gl10), jm_glScissor, [l_x, l_y, l_width, l_height]))]).

    
jmethod('JcJOGL10', i, jm_glShadeModel, [l_mode],
    [nop,
        do(send(fld(this, f_gl10), jm_glShadeModel, [l_mode]))]).

    
jmethod('JcJOGL10', i, jm_glStencilFunc, [l_func, l_ref, l_mask],
    [nop,
        do(send(fld(this, f_gl10), jm_glStencilFunc, [l_func, l_ref, l_mask]))]).

    
jmethod('JcJOGL10', i, jm_glStencilMask, [l_mask],
    [nop,
        do(send(fld(this, f_gl10), jm_glStencilMask, [l_mask]))]).

    
jmethod('JcJOGL10', i, jm_glStencilOp, [l_fail, l_zfail, l_zpass],
    [nop,
        do(send(fld(this, f_gl10), jm_glStencilOp, [l_fail, l_zfail, l_zpass]))]).

    
jmethod('JcJOGL10', i, jm_glTexCoordPointer, [l_size, l_type, l_stride, l_pointer],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexCoordPointer, [l_size, l_type, l_stride, l_pointer]))]).

    
jmethod('JcJOGL10', i, jm_glTexEnvf, [l_target, l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexEnvf, [l_target, l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glTexEnvfv, [l_target, l_pname, l_params, l_offset],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexEnvfv, [l_target, l_pname, l_params, l_offset]))]).

    
jmethod('JcJOGL10', i, jm_glTexEnvfv, [l_target, l_pname, l_params],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexEnvfv, [l_target, l_pname, l_params]))]).

    
jmethod('JcJOGL10', i, jm_glTexImage2D, [l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexImage2D, [l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels]))]).

    
jmethod('JcJOGL10', i, jm_glTexParameterf, [l_target, l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexParameterf, [l_target, l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glTexParameteri, [l_target, l_pname, l_param],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexParameteri, [l_target, l_pname, l_param]))]).

    
jmethod('JcJOGL10', i, jm_glTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels],
    [nop,
        do(send(fld(this, f_gl10), jm_glTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels]))]).

    
jmethod('JcJOGL10', i, jm_glTranslatef, [l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_gl10), jm_glTranslatef, [l_x, l_y, l_z]))]).

    
jmethod('JcJOGL10', i, jm_glVertexPointer, [l_size, l_type, l_stride, l_pointer],
    [nop,
        do(send(fld(this, f_gl10), jm_glVertexPointer, [l_size, l_type, l_stride, l_pointer]))]).

    
jmethod('JcJOGL10', i, jm_glViewport, [l_x, l_y, l_width, l_height],
    [nop,
        do(send(fld(this, f_gl10), jm_glViewport, [l_x, l_y, l_width, l_height]))]).

    
jmethod('JcJOGL10', i, jm_glBegin, [l_i],
    [nop,
        do(send(fld(this, f_gl10), jm_glBegin, [l_i]))]).

    
jmethod('JcJOGL10', i, jm_glEnd, [],
    [nop,
        do(send(fld(this, f_gl10), jm_glEnd, []))]).

    
jmethod('JcJOGL10', i, jm_glVertex3f, [l_f, l_f2, l_f3],
    [nop,
        do(send(fld(this, f_gl10), jm_glVertex3f, [l_f, l_f2, l_f3]))]).

    
jmethod('JcJOGL10', i, jm_glPolygonMode, [l_i, l_i1],
    [nop,
        do(send(fld(this, f_gl10), jm_glPolygonMode, [l_i, l_i1]))]).

