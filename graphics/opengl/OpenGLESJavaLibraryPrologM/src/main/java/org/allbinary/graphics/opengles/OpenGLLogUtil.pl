% Generated Code Do Not Modify

jclass('JcOpenGLLogUtil', 'JObject', [], [f_MAX_TEXTURE = null, f_LOG_ERROR = null, f_IMAGE = null], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLLogUtil', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLLogUtil', 'instance'), new('JcOpenGLLogUtil', []))]).

jmethod('JcOpenGLLogUtil', s, jnew, [],
    [ret(alloc('JcOpenGLLogUtil', jinit_JcOpenGLLogUtil, [], false))]).

jmethod('JcOpenGLLogUtil', i, jinit_JcOpenGLLogUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAX_TEXTURE), " Max Texture Size: "),
        set(fld(this, f_LOG_ERROR), "logError"),
        set(fld(this, f_IMAGE), " Image: ")]).

    
jmethod('JcOpenGLLogUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLLogUtil', 'instance'))]).

    
jmethod('JcOpenGLLogUtil', i, jm_logError, [l_gl],
    [nop,
        local(l_error, send(l_gl, jm_glGetError, [])),
        if(ne(l_error, sf('JcGL10', 'GL_NO_ERROR')), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcOpenGLStrings', jm_getInstance, []), f_GL_ERROR_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_error])),
            if(eq(l_error, 1281), [
                do(send(l_stringBuffer, jm_append, [fld(this, f_MAX_TEXTURE)])),
                local(l_maxTextureSize, newarr([1], 0)),
                do(send(l_gl, jm_glGetIntegerv, [sf('JcGL10', 'GL_MAX_TEXTURE_SIZE'), l_maxTextureSize, 0])),
                do(send(l_stringBuffer, jm_appendint, [idx(l_maxTextureSize, 0)]))], []),
            if(eq(l_error, 1280), [
                do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(scall('JcOpenGLStrings', jm_getInstance, []), f_SET)]))], [
                do(scall('JcForcedLogUtil', jm_log, [send(l_stringBuffer, jm_toString, []), this]))])], [])]).

    
jmethod('JcOpenGLLogUtil', i, jm_logError, [l_gl, l_image],
    [nop,
        local(l_error, send(l_gl, jm_glGetError, [])),
        if(ne(l_error, sf('JcGL10', 'GL_NO_ERROR')), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcOpenGLStrings', jm_getInstance, []), f_GL_ERROR_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_error])),
            if(eq(l_error, 1281), [
                do(send(l_stringBuffer, jm_append, [fld(this, f_MAX_TEXTURE)])),
                local(l_maxTextureSize, newarr([1], 0)),
                do(send(l_gl, jm_glGetIntegerv, [sf('JcGL10', 'GL_MAX_TEXTURE_SIZE'), l_maxTextureSize, 0])),
                do(send(l_stringBuffer, jm_appendint, [idx(l_maxTextureSize, 0)]))], []),
            do(send(l_stringBuffer, jm_append, [fld(this, f_IMAGE)])),
            do(send(l_stringBuffer, jm_append, [send(l_image, jm_toString, [])])),
            do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_LOG_ERROR)]))], [])]).

