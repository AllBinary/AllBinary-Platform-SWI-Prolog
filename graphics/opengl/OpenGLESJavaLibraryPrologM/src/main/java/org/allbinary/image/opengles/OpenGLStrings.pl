% Generated Code Do Not Modify

jclass('JcOpenGLStrings', 'JObject', [], [f_GL_ERROR_LABEL = null, f_SET = null], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLStrings', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLStrings', 'instance'), new('JcOpenGLStrings', []))]).

jmethod('JcOpenGLStrings', s, jnew, [],
    [ret(alloc('JcOpenGLStrings', jinit_JcOpenGLStrings, [], false))]).

jmethod('JcOpenGLStrings', i, jinit_JcOpenGLStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_GL_ERROR_LABEL), "GLError: "),
        set(fld(this, f_SET), "set(GL10)")]).

    
jmethod('JcOpenGLStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLStrings', 'instance'))]).

