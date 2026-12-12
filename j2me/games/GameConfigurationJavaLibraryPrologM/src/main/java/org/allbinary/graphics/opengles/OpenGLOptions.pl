% Generated Code Do Not Modify

jclass('JcOpenGLOptions', 'JObject', [], [], [], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLOptions', s, jclinit, [],
    [nop]).

jmethod('JcOpenGLOptions', s, jnew, [],
    [ret(alloc('JcOpenGLOptions', jinit_JcOpenGLOptions, [], false))]).

jmethod('JcOpenGLOptions', i, jinit_JcOpenGLOptions, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLOptions', i, jm_init, [],
    [nop,
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL_OPTIONS)]), [
            local(l_openGLMultipleList, new('JcBasicArrayListD', [])),
            do(send(l_openGLMultipleList, jm_add, [fld(l_openGLFeatureFactory, f_OPENGL)])),
            do(send(scall('JcGameFeatureChoiceGroups', jm_getMultipleInstance, []), jm_add, ["OpenGL (Complete Restart)", l_openGLMultipleList])),
            local(l_openGLVersionSelectorMultipleList, new('JcBasicArrayListD', [])),
            do(send(l_openGLVersionSelectorMultipleList, jm_add, [fld(l_openGLFeatureFactory, f_OPENGL_AUTO_SELECT)])),
            do(send(l_openGLVersionSelectorMultipleList, jm_add, [fld(l_openGLFeatureFactory, f_OPENGL_MINIMUM)])),
            do(send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_add, ["OpenGL Version Selector", l_openGLVersionSelectorMultipleList])),
            local(l_openGLImageColorMultipleList, new('JcBasicArrayListD', [])),
            do(send(l_openGLImageColorMultipleList, jm_add, [fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444)])),
            do(send(l_openGLImageColorMultipleList, jm_add, [fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_8888)])),
            do(send(scall('JcGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_add, ["OpenGL Image Color RGBA", l_openGLImageColorMultipleList]))], [])]).

