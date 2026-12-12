% Generated Code Do Not Modify

jclass('JcSpecialMessageUtil', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.canvas', class).

jmethod('JcSpecialMessageUtil', s, jclinit, [],
    [nop,
        set(sf('JcSpecialMessageUtil', 'SINGLETON'), new('JcSpecialMessageUtil', []))]).

jmethod('JcSpecialMessageUtil', s, jnew, [],
    [ret(alloc('JcSpecialMessageUtil', jinit_JcSpecialMessageUtil, [], false))]).

jmethod('JcSpecialMessageUtil', i, jinit_JcSpecialMessageUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSpecialMessageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSpecialMessageUtil', 'SINGLETON'))]).

    
jmethod('JcSpecialMessageUtil', i, jm_get, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcMemory', jm_getInfo, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcGameStatisticsFactory', jm_getInstance, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [" Option: "])),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AUTO_SELECT)]), [
            do(send(l_stringBuffer, jm_append, [send(fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AUTO_SELECT), jm_getName, [])]))], [
            do(send(l_stringBuffer, jm_append, [send(fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_MINIMUM), jm_getName, [])]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

