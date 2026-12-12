% Generated Code Do Not Modify

jclass('JcOpenGLConfiguration', 'JObject', [], [f_logUtil = null, f_FILE = null, f_commonStrings = null, f_tsUtil = null, f_opengl = false, f_type = null, f_imageColor = null, f_color = null, f_versionSelector = null], ['instance' = null], 'org.allbinary.graphics.opengles', class).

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
        set(fld(this, f_FILE), "OpenGLConfiguration.dat"),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_opengl), false),
        set(fld(this, f_type), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AS_GAME_THREAD)),
        set(fld(this, f_imageColor), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_IMAGE_COLOR_DEPTH_4444)),
        set(fld(this, f_color), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_IMAGE_COLOR_DEPTH_4444)),
        set(fld(this, f_versionSelector), fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AUTO_SELECT)),
        try([
            if(send(scall('JcFileFactory', jm_getInstance, []), jm_isFile, [fld(this, f_FILE)]), [
                do(send(this, jm_read, []))], [
                do(send(this, jm_write, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcOpenGLConfiguration', i, jm_read, [],
    [nop,
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        local(l_fileInputStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
        local(l_fileInputStream, send(l_fileInputStreamFactory, jm_getFileInputStreamInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(this, f_FILE)])),
        local(l_dataInputStream, new('JcDataInputStream', [l_fileInputStream])),
        local(l_openGLValue, send(l_dataInputStream, jm_readInt, [])),
        if(eq(l_openGLValue, 0), [
            do(send(this, jm_setOpenGL, [false]))], [
            if(eq(l_openGLValue, 1), [
            do(send(this, jm_setOpenGL, [true]))], [
            throw(new('JcException', ["Invalid OpenGL Setting"]))])]),
        local(l_version, send(l_dataInputStream, jm_readUTF, [])),
        if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_version, send(fld(l_openGLFeatureFactory, f_OPENGL_AUTO_SELECT), jm_getName, [])]), 0), [
            do(send(this, jm_setVersionSelector, [fld(l_openGLFeatureFactory, f_OPENGL_AUTO_SELECT)]))], [
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_version, send(fld(l_openGLFeatureFactory, f_OPENGL_MINIMUM), jm_getName, [])]), 0), [
            do(send(this, jm_setVersionSelector, [fld(l_openGLFeatureFactory, f_OPENGL_MINIMUM)]))], [
            throw(new('JcException', [cat(str("OpenGLConfiguration: Error reading version selector: "), str(l_version))]))])]),
        local(l_type, send(l_dataInputStream, jm_readUTF, [])),
        if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_type, send(fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD), jm_getName, [])]), 0), [
            do(send(this, jm_setType, [fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD)]))], [
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_type, send(fld(l_openGLFeatureFactory, f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS), jm_getName, [])]), 0), [
            do(send(this, jm_setType, [fld(l_openGLFeatureFactory, f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)]))], [
            throw(new('JcException', ["OpenGLConfiguration: Error reading image color"]))])]),
        local(l_imageColor, send(l_dataInputStream, jm_readUTF, [])),
        if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_imageColor, send(fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444), jm_getName, [])]), 0), [
            do(send(this, jm_setImageColor, [fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444)]))], [
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_imageColor, send(fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444), jm_getName, [])]), 0), [
            do(send(this, jm_setImageColor, [fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444)]))], [
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_imageColor, send(fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444), jm_getName, [])]), 0), [
            do(send(this, jm_setImageColor, [fld(l_openGLFeatureFactory, f_IMAGE_COLOR_DEPTH_4444)]))], [
            throw(new('JcException', [cat(str("OpenGLConfiguration: Error reading image color: "), str(l_imageColor))]))])])]),
        local(l_color, send(l_dataInputStream, jm_readUTF, [])),
        if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_color, send(fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_4444), jm_getName, [])]), 0), [
            do(send(this, jm_setColor, [fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_4444)]))], [
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_color, send(fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_565), jm_getName, [])]), 0), [
            do(send(this, jm_setColor, [fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_565)]))], [
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_color, send(fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_8888), jm_getName, [])]), 0), [
            do(send(this, jm_setColor, [fld(l_openGLFeatureFactory, f_OPENGL_COLOR_DEPTH_8888)]))], [
            throw(new('JcException', [cat(str("OpenGLConfiguration: Error reading color: "), str(l_color))]))])])]),
        do(scall('JcPreLogUtil', jm_put, [cat(str("Read Configuration: "), str(send(this, jm_toString, []))), this, "read"]))]).

    
jmethod('JcOpenGLConfiguration', i, jm_write, [],
    [nop,
        local(l_closeable, sf('JcNullCloseable', 'NULL_CLOSEABLE')),
        try([
            do(scall('JcPreLogUtil', jm_put, [cat(str("Write Configuration: "), str(send(this, jm_toString, []))), this, "write"])),
            local(l_fileInputStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
            local(l_fileOutputStream, send(l_fileInputStreamFactory, jm_getFileOutputStreamInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(this, f_FILE)])),
            local(l_dataOutputStream, new('JcAbDataOutputStream', [l_fileOutputStream])),
            set(l_closeable, l_dataOutputStream),
            if(send(this, jm_isOpenGL, []), [
                do(send(l_dataOutputStream, jm_writeInt, [1]))], [
                do(send(l_dataOutputStream, jm_writeInt, [0]))]),
            do(send(l_dataOutputStream, jm_writeUTF, [send(send(this, jm_getVersionSelector, []), jm_getName, [])])),
            do(send(l_dataOutputStream, jm_writeUTF, [send(send(this, jm_getType, []), jm_getName, [])])),
            do(send(l_dataOutputStream, jm_writeUTF, [send(send(this, jm_getImageColor, []), jm_getName, [])])),
            do(send(l_dataOutputStream, jm_writeUTF, [send(send(this, jm_getColor, []), jm_getName, [])])),
            do(send(l_dataOutputStream, jm_flush, []))], [c(['JcException'], l_e, [
            throw(l_e)])], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_closeable]))])]).

    
jmethod('JcOpenGLConfiguration', i, jm_init, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_isChangedFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_STATIC)]), [
            local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
            if(send(this, jm_isOpenGL, []), [
                if(or(or(send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL_2D)]), send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL_3D)])), send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL_2D_AND_3D)])), [
                    if(not(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Turning on OpenGL as Default", this, fld(fld(this, f_commonStrings), f_INIT)])),
                        do(send(l_features, jm_addDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])),
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL Type Feature: "), str(send(this, jm_getType, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                        do(send(l_features, jm_addDefault, [send(this, jm_getType, [])])),
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL ImageColor Feature: "), str(send(this, jm_getImageColor, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                        do(send(l_features, jm_addDefault, [send(this, jm_getImageColor, [])])),
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL Color Feature: "), str(send(this, jm_getColor, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                        do(send(l_features, jm_addDefault, [send(this, jm_getColor, [])])),
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Using OpenGL Version Selector Feature: "), str(send(this, jm_getVersionSelector, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
                        do(send(l_features, jm_addDefault, [send(this, jm_getVersionSelector, [])]))], [])], [
                    do(send(fld(this, f_logUtil), jm_putF, ["OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, fld(fld(this, f_commonStrings), f_INIT)]))])], [
                do(send(fld(this, f_logUtil), jm_putF, ["OpenGL is Off", this, fld(fld(this, f_commonStrings), f_INIT)]))])], [
            if(and(send(this, jm_isOpenGL, []), not(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]))), [
                do(scall('JcPreLogUtil', jm_put, ["OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, fld(fld(this, f_commonStrings), f_INIT)]))], [])]),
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
            set(l_modified, true)], []),
        if(l_modified, [
            do(send(this, jm_write, []))], [])]).

    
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

