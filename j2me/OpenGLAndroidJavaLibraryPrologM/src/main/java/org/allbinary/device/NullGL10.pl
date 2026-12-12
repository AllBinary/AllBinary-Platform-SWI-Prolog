% Generated Code Do Not Modify

jclass('JcNullGL10', 'JObject', ['JcGL10'], [], ['NULL_GL10' = null], 'org.allbinary.device', class).

jmethod('JcNullGL10', s, jclinit, [],
    [nop,
        set(sf('JcNullGL10', 'NULL_GL10'), new('JcNullGL10', []))]).

jmethod('JcNullGL10', s, jnew, [],
    [ret(alloc('JcNullGL10', jinit_JcNullGL10, [], false))]).

jmethod('JcNullGL10', i, jinit_JcNullGL10, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullGL10', i, jm_glActiveTexture, [l_texture],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glAlphaFunc, [l_func, l_ref],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glAlphaFuncx, [l_func, l_ref],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glBindTexture, [l_target, l_texture],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glBlendFunc, [l_sfactor, l_dfactor],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glClear, [l_mask],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glClearColor, [l_red, l_green, l_blue, l_alpha],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glClearColorx, [l_red, l_green, l_blue, l_alpha],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glClearDepthf, [l_depth],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glClearDepthx, [l_depth],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glClearStencil, [l_s],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glClientActiveTexture, [l_texture],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glColor4f, [l_red, l_green, l_blue, l_alpha],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glColor4x, [l_red, l_green, l_blue, l_alpha],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glColorMask, [l_red, l_green, l_blue, l_alpha],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glColorPointer, [l_size, l_type, l_stride, l_pointer],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glCompressedTexImage2D, [l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glCompressedTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glCopyTexImage2D, [l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glCopyTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glCullFace, [l_mode],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDeleteTextures, [l_n, l_textures, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDeleteTextures, [l_n, l_textures],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDepthFunc, [l_func],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDepthMask, [l_flag],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDepthRangef, [l_zNear, l_zFar],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDepthRangex, [l_zNear, l_zFar],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glDisable, [l_cap],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDisableClientState, [l_array],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDrawArrays, [l_mode, l_first, l_count],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glDrawElements, [l_mode, l_count, l_type, l_indices],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glEnable, [l_cap],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glEnableClientState, [l_array],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFinish, [],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFlush, [],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFogf, [l_pname, l_param],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFogfv, [l_pname, l_params, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFogfv, [l_pname, l_params],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFogx, [l_pname, l_param],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glFogxv, [l_pname, l_params, l_offset],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glFogxv, [l_pname, l_params],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glFrontFace, [l_mode],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFrustumf, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glFrustumx, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glGenTextures, [l_n, l_textures, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glGenTextures, [l_n, l_textures],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glGetError, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullGL10', i, jm_glGetIntegerv, [l_pname, l_params, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glGetIntegerv, [l_pname, l_params],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glGetString, [l_name],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcNullGL10', i, jm_glHint, [l_target, l_mode],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLightModelf, [l_pname, l_param],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLightModelfv, [l_pname, l_params, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLightModelfv, [l_pname, l_params],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLightModelx, [l_pname, l_param],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLightModelxv, [l_pname, l_params, l_offset],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLightModelxv, [l_pname, l_params],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLightf, [l_light, l_pname, l_param],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLightfv, [l_light, l_pname, l_params, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLightfv, [l_light, l_pname, l_params],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLightx, [l_light, l_pname, l_param],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLightxv, [l_light, l_pname, l_params, l_offset],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLightxv, [l_light, l_pname, l_params],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLineWidth, [l_width],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLineWidthx, [l_width],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLoadIdentity, [],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLoadMatrixf, [l_m, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLoadMatrixf, [l_m],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glLoadMatrixx, [l_m, l_offset],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLoadMatrixx, [l_m],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glLogicOp, [l_opcode],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMaterialf, [l_face, l_pname, l_param],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMaterialfv, [l_face, l_pname, l_params, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMaterialfv, [l_face, l_pname, l_params],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMaterialx, [l_face, l_pname, l_param],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glMaterialxv, [l_face, l_pname, l_params, l_offset],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glMaterialxv, [l_face, l_pname, l_params],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glMatrixMode, [l_mode],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMultMatrixf, [l_m, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMultMatrixf, [l_m],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMultMatrixx, [l_m, l_offset],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glMultMatrixx, [l_m],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glMultiTexCoord4f, [l_target, l_s, l_t, l_r, l_q],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glMultiTexCoord4x, [l_target, l_s, l_t, l_r, l_q],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glNormal3f, [l_nx, l_ny, l_nz],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glNormal3x, [l_nx, l_ny, l_nz],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glNormalPointer, [l_type, l_stride, l_pointer],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glOrthof, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glOrthox, [l_left, l_right, l_bottom, l_top, l_zNear, l_zFar],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glPixelStorei, [l_pname, l_param],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glPointSize, [l_size],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glPointSizex, [l_size],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glPolygonOffset, [l_factor, l_units],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glPolygonOffsetx, [l_factor, l_units],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glPopMatrix, [],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glPushMatrix, [],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glReadPixels, [l_x, l_y, l_width, l_height, l_format, l_type, l_pixels],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glRotatef, [l_angle, l_x, l_y, l_z],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glRotatex, [l_angle, l_x, l_y, l_z],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glSampleCoverage, [l_value, l_invert],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glSampleCoveragex, [l_value, l_invert],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glScalef, [l_x, l_y, l_z],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glScalex, [l_x, l_y, l_z],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glScissor, [l_x, l_y, l_width, l_height],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glShadeModel, [l_mode],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glStencilFunc, [l_func, l_ref, l_mask],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glStencilMask, [l_mask],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glStencilOp, [l_fail, l_zfail, l_zpass],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTexCoordPointer, [l_size, l_type, l_stride, l_pointer],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTexEnvf, [l_target, l_pname, l_param],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTexEnvfv, [l_target, l_pname, l_params, l_offset],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTexEnvfv, [l_target, l_pname, l_params],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTexEnvx, [l_target, l_pname, l_param],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glTexEnvxv, [l_target, l_pname, l_params, l_offset],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glTexEnvxv, [l_target, l_pname, l_params],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glTexImage2D, [l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTexParameterf, [l_target, l_pname, l_param],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTexParameterx, [l_target, l_pname, l_param],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glTexSubImage2D, [l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTranslatef, [l_x, l_y, l_z],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glTranslatex, [l_x, l_y, l_z],
    [nop]).

    
jmethod('JcNullGL10', i, jm_glVertexPointer, [l_size, l_type, l_stride, l_pointer],
    [nop,
        ret]).

    
jmethod('JcNullGL10', i, jm_glViewport, [l_x, l_y, l_width, l_height],
    [nop,
        ret]).

