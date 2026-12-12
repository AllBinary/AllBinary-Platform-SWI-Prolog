% Generated Code Do Not Modify

jclass('JcOpenGLESImageExclusionUtil', 'JObject', [], [f_EXCLUSION = null, f_list = null], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESImageExclusionUtil', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLESImageExclusionUtil', 'instance'), new('JcOpenGLESImageExclusionUtil', []))]).

    
jmethod('JcOpenGLESImageExclusionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLESImageExclusionUtil', 'instance'))]).

    
jmethod('JcOpenGLESImageExclusionUtil', s, jnew, [],
    [ret(alloc('JcOpenGLESImageExclusionUtil', jinit_JcOpenGLESImageExclusionUtil, [], false))]).

jmethod('JcOpenGLESImageExclusionUtil', i, jinit_JcOpenGLESImageExclusionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EXCLUSION), "font"),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcOpenGLESImageExclusionUtil', i, jm_isCustomScaling, [l_image],
    [nop,
        local(l_imageName, send(l_image, jm_getName, [])),
        local(l_isNormalScaling, or(eq(send(fld(this, f_list), jm_size, []), 0), send(l_imageName, jm_startsWith, [fld(this, f_EXCLUSION)]))),
        if(l_isNormalScaling, [
            ret(false)], [
            local(l_size, send(fld(this, f_list), jm_size, [])),
            local(l_name, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_name, send(fld(this, f_list), jm_get, [l_index])),
                if(send(l_imageName, jm_startsWith, [l_name]), [
                    set(l_isNormalScaling, true)], [])])]),
        if(l_isNormalScaling, [
            ret(false)], [
            ret(true)])]).

