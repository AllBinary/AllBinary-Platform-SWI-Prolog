% Generated Code Do Not Modify

jclass('JcOpenGLProcessor', 'JObject', [], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLProcessor', s, jclinit, [],
    [nop]).

jmethod('JcOpenGLProcessor', s, jnew, [],
    [ret(alloc('JcOpenGLProcessor', jinit_JcOpenGLProcessor, [], false))]).

jmethod('JcOpenGLProcessor', i, jinit_JcOpenGLProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcOpenGLProcessor', i, jm_process, [l_gl],
    [nop]).

