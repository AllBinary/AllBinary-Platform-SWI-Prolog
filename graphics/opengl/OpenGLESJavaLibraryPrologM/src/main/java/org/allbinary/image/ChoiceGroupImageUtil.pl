% Generated Code Do Not Modify

jclass('JcChoiceGroupImageUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.image', class).

jmethod('JcChoiceGroupImageUtil', s, jclinit, [],
    [nop,
        set(sf('JcChoiceGroupImageUtil', 'instance'), new('JcChoiceGroupImageUtil', []))]).

jmethod('JcChoiceGroupImageUtil', s, jnew, [],
    [ret(alloc('JcChoiceGroupImageUtil', jinit_JcChoiceGroupImageUtil, [], false))]).

jmethod('JcChoiceGroupImageUtil', i, jinit_JcChoiceGroupImageUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcChoiceGroupImageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcChoiceGroupImageUtil', 'instance'))]).

    
jmethod('JcChoiceGroupImageUtil', i, jm_init, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_choiceGroupFactory, scall('JcChoiceGroupImageFactory', jm_getInstance, [])),
        local(l_imageArray, send(l_choiceGroupFactory, jm_getImageArray, [])),
        if(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]), [
            local(l_preResourceImageUtil, scall('JcPreResourceImageUtil', jm_getInstance, [])),
            local(l_size, alen(l_imageArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(idx(l_imageArray, l_index), send(l_preResourceImageUtil, jm_encapsulate, [idx(l_imageArray, l_index)]))]),
            do(send(l_choiceGroupFactory, jm_init, [l_imageArray]))], [])]).

    
jmethod('JcChoiceGroupImageUtil', i, jm_update, [l_gl],
    [ret(overload(this, [jm_update__1, jm_update__2], [['L:JcGL'], ['L:JcGraphics']], [l_gl]))]).

jmethod('JcChoiceGroupImageUtil', i, jm_update__1, [l_gl],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_choiceGroupFactory, scall('JcChoiceGroupImageFactory', jm_getInstance, [])),
        local(l_imageArray, send(l_choiceGroupFactory, jm_getImageArray, [])),
        if(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]), [
            local(l_preResourceImageUtil, scall('JcPreResourceImageUtil', jm_getInstance, [])),
            local(l_size, alen(l_imageArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_preResourceImageUtil, jm_updateGL, [l_gl, idx(l_imageArray, l_index)]))])], []),
        do(send(l_choiceGroupFactory, jm_init, [l_imageArray]))]).

    
jmethod('JcChoiceGroupImageUtil', i, jm_update__2, [l_graphics],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_choiceGroupFactory, scall('JcChoiceGroupImageFactory', jm_getInstance, [])),
        local(l_imageArray, send(l_choiceGroupFactory, jm_getImageArray, [])),
        if(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]), [
            local(l_preResourceImageUtil, scall('JcPreResourceImageUtil', jm_getInstance, [])),
            local(l_size, alen(l_imageArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_preResourceImageUtil, jm_update, [l_graphics, idx(l_imageArray, l_index)]))])], []),
        do(send(l_choiceGroupFactory, jm_init, [l_imageArray]))]).

