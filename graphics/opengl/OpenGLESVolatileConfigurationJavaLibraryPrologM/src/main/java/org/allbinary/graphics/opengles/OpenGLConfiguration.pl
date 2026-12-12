% Generated Code Do Not Modify

jclass('JcOpenGLConfiguration', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_opengl = false, f_type = null, f_imageColor = null, f_color = null, f_versionSelector = null], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLConfiguration', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLConfiguration', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcOpenGLConfiguration', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcOpenGLConfiguration', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcOpenGLConfiguration', 'instance'), new('JcOpenGLConfiguration', []))], []),
        ret(sf('JcOpenGLConfiguration', 'instance'))]).

    
jmethod('JcOpenGLConfiguration', s, jnew, [],
    [ret(alloc('JcOpenGLConfiguration', jinit_JcOpenGLConfiguration, [], false))]).

jmethod('JcOpenGLConfiguration', i, jinit_JcOpenGLConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_opengl), false),
        set(fld(this, f_type), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AS_GAME_THREAD)),
        set(fld(this, f_imageColor), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_IMAGE_COLOR_DEPTH_4444)),
        set(fld(this, f_color), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_IMAGE_COLOR_DEPTH_4444)),
        set(fld(this, f_versionSelector), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AUTO_SELECT))]).

    
jmethod('JcOpenGLConfiguration', i, jm_write, [],
    [nop]).

    
jmethod('JcOpenGLConfiguration', i, jm_init, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_isChangedFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_STATIC)]), [
            if(send(this, jm_isOpenGL, []), [
                if(not(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Turning on OpenGL", this, fld(fld(this, f_commonStrings), f_INIT)])),
                    do(send(l_features, jm_addDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])),
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL Type Feature: "), str(send(this, jm_getType, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                    do(send(l_features, jm_addDefault, [send(this, jm_getType, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL ImageColor Feature: "), str(send(this, jm_getImageColor, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                    do(send(l_features, jm_addDefault, [send(this, jm_getImageColor, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL Color Feature: "), str(send(this, jm_getColor, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                    do(send(l_features, jm_addDefault, [send(this, jm_getColor, [])])),
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL Version Selector Feature: "), str(send(this, jm_getVersionSelector, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                    do(send(l_features, jm_addDefault, [send(this, jm_getVersionSelector, [])]))], [])], [
                do(send(fld(this, f_logUtil), jm_putF, ["OpenGL is Off", this, fld(fld(this, f_commonStrings), f_INIT)]))])], [
            if(and(send(this, jm_isOpenGL, []), not(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]))), [
                do(scall('JcPreLogUtil', jm_put, ["OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", this, fld(fld(this, f_commonStrings), f_INIT)]))], [])]),
        do(scall('JcPreLogUtil', jm_put, [send(this, jm_toString, []), this, fld(fld(this, f_commonStrings), f_INIT)]))]).

    
jmethod('JcOpenGLConfiguration', i, jm_update, [l_gameFeature, l_colorLocked],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        local(l_modified, false),
        if(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL)), [
            if(send(l_features, jm_isFeature, [l_gameFeature]), [
                if(not(send(this, jm_isOpenGL, [])), [
                    do(send(this, jm_setOpenGL, [true])),
                    set(l_modified, true)], [])], [
                if(send(this, jm_isOpenGL, []), [
                    do(send(this, jm_setOpenGL, [false])),
                    set(l_modified, true)], [])])], []),
        if(or(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)), eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD))), [
            if(send(l_features, jm_isFeature, [l_gameFeature]), [
                if(ne(l_gameFeature, send(this, jm_getType, [])), [
                    do(send(this, jm_setType, [l_gameFeature])),
                    set(l_modified, true)], [])], [])], []),
        if(or(or(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444)), eq(l_gameFeature, fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_565))), eq(l_gameFeature, fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_8888))), [
            if(send(l_features, jm_isFeature, [l_gameFeature]), [
                if(ne(send(this, jm_getImageColor, []), l_gameFeature), [
                    do(send(this, jm_setImageColor, [l_gameFeature])),
                    if(l_colorLocked, [
                        if(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444)), [
                            do(send(this, jm_setColor, [fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_4444)]))], [
                            if(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_565)), [
                            do(send(this, jm_setColor, [fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_565)]))], [
                            if(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_8888)), [
                            do(send(this, jm_setColor, [fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_8888)]))], [])])])], []),
                    set(l_modified, true)], [])], [])], []),
        if(or(or(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_4444)), eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_565))), eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_8888))), [
            if(send(l_features, jm_isFeature, [l_gameFeature]), [
                if(ne(send(this, jm_getColor, []), l_gameFeature), [
                    do(send(this, jm_setColor, [l_gameFeature])),
                    set(l_modified, true)], [])], [])], []),
        if(or(eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL_AUTO_SELECT)), eq(l_gameFeature, fld(l_openGLFeatureFactory, f_OPENGL_MINIMUM))), [
            if(send(l_features, jm_isFeature, [l_gameFeature]), [
                do(send(this, jm_setVersionSelector, [l_gameFeature]))], []),
            set(l_modified, true)], [])]).

    
jmethod('JcOpenGLConfiguration', i, jm_setOpenGL, [l_opengl],
    [nop,
        set(fld(this, f_opengl), l_opengl)]).

    
jmethod('JcOpenGLConfiguration', i, jm_isOpenGL, [],
    [nop,
        ret(fld(this, f_opengl))]).

    
jmethod('JcOpenGLConfiguration', i, jm_setImageColor, [l_imageColor],
    [nop,
        set(fld(this, f_imageColor), l_imageColor)]).

    
jmethod('JcOpenGLConfiguration', i, jm_getImageColor, [],
    [nop,
        ret(fld(this, f_imageColor))]).

    
jmethod('JcOpenGLConfiguration', i, jm_setColor, [l_color],
    [nop,
        set(fld(this, f_color), l_color)]).

    
jmethod('JcOpenGLConfiguration', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_color))]).

    
jmethod('JcOpenGLConfiguration', i, jm_setVersionSelector, [l_versionSelector],
    [nop,
        set(fld(this, f_versionSelector), l_versionSelector)]).

    
jmethod('JcOpenGLConfiguration', i, jm_getVersionSelector, [],
    [nop,
        ret(fld(this, f_versionSelector))]).

    
jmethod('JcOpenGLConfiguration', i, jm_setType, [l_type],
    [nop,
        set(fld(this, f_type), l_type)]).

    
jmethod('JcOpenGLConfiguration', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcOpenGLConfiguration', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [" isOpenGL: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isOpenGL, [])])),
        do(send(l_stringBuffer, jm_append, [" VersionSelector: "])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [send(this, jm_getVersionSelector, [])])])),
        do(send(l_stringBuffer, jm_append, [" Type: "])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [send(this, jm_getType, [])])])),
        do(send(l_stringBuffer, jm_append, [" Image Color: "])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [send(this, jm_getImageColor, [])])])),
        do(send(l_stringBuffer, jm_append, [" Color: "])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [send(this, jm_getColor, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

