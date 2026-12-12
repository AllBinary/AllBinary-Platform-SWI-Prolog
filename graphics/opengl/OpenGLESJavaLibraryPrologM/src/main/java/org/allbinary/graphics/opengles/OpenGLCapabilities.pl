% Generated Code Do Not Modify

jclass('JcOpenGLCapabilities', 'JObject', [], [f_logUtil = null, f_CUSTOM_GL_SURFACE_VIEW = false, f_stringUtil = null, f_initialized = false, f_glVersionString = null, f_glShaderVersionString = null, f_shaderVersion = 0, f_glRenderer = null, f_glVendor = null, f_glExtensions = null, f_possiblyAccelerated = false, f_acceleratedString = null, f_maxTextureSize = 0, f_VERSION_1_0 = null, f_VERSION_1_1 = null, f_VERSION_2_0 = null, f_VERSION_3_0 = null, f_VERSION_3_1 = null, f_VERSION_3_2 = null, f_VERSION_HIGHER_THAN_EXISTS = null, f_VERSION_UNK = null, f_GL_EXT_GPU_SHADER_100 = null, f_GL_EXT_GPU_SHADER4 = null, f_glVersion = null, f_glInstanceVersion = null, f_glExtensionDrawTexture = false, f_glThreedDrawTexture = false, f_glExtensionGPUShader4 = false, f_glExtensionGPUShader100 = false, f_vertexBufferObjectSupport = false], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLCapabilities', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLCapabilities', 'instance'), new('JcOpenGLCapabilities', []))]).

    
jmethod('JcOpenGLCapabilities', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLCapabilities', 'instance'))]).

    
jmethod('JcOpenGLCapabilities', s, jnew, [],
    [ret(alloc('JcOpenGLCapabilities', jinit_JcOpenGLCapabilities, [], false))]).

jmethod('JcOpenGLCapabilities', i, jinit_JcOpenGLCapabilities, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_CUSTOM_GL_SURFACE_VIEW), true),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_initialized), false),
        set(fld(this, f_glVersionString), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_glShaderVersionString), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_shaderVersion), 0),
        set(fld(this, f_glRenderer), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_glVendor), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_glExtensions), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_acceleratedString), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
        set(fld(this, f_maxTextureSize), 64),
        set(fld(this, f_VERSION_1_0), "1.0"),
        set(fld(this, f_VERSION_1_1), "1.1"),
        set(fld(this, f_VERSION_2_0), "2.0"),
        set(fld(this, f_VERSION_3_0), "3.0"),
        set(fld(this, f_VERSION_3_1), "3.1"),
        set(fld(this, f_VERSION_3_2), "3.2"),
        set(fld(this, f_VERSION_HIGHER_THAN_EXISTS), "999.999"),
        set(fld(this, f_VERSION_UNK), "Unk"),
        set(fld(this, f_GL_EXT_GPU_SHADER_100), "GL_ARB_shading_language_100"),
        set(fld(this, f_GL_EXT_GPU_SHADER4), "GL_EXT_gpu_shader4"),
        set(fld(this, f_glVersion), fld(this, f_glVersionString)),
        set(fld(this, f_glInstanceVersion), fld(this, f_VERSION_UNK))]).

    
jmethod('JcOpenGLCapabilities', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

    
jmethod('JcOpenGLCapabilities', i, jm_requireInitialization, [],
    [nop]).

    
jmethod('JcOpenGLCapabilities', i, jm_initCapabilities, [l_gl],
    [nop,
        local(l_METHOD_NAME, "initGLCapabilities"),
        try([
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
            local(l_openGLImageSpecificFactory, scall('JcOpenGLImageSpecificFactory', jm_getInstance, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            set(fld(this, f_glVersionString), send(l_gl, jm_glGetString, [sf('JcGL10', 'GL_VERSION')])),
            local(l_GL_SHADING_LANGUAGE_VERSION, 0x8B8C),
            set(fld(this, f_glShaderVersionString), send(l_gl, jm_glGetString, [l_GL_SHADING_LANGUAGE_VERSION])),
            if(eq(fld(this, f_glShaderVersionString), null), [
                set(fld(this, f_glShaderVersionString), fld(fld(this, f_stringUtil), f_EMPTY_STRING))], []),
            try([
                if(and(ne(fld(this, f_glShaderVersionString), null), cmp(ge, sendh(fld(this, f_glShaderVersionString), jm_indexOf, [46], ['C']), 0)), [
                    local(l_startIndex, sendh(fld(this, f_glShaderVersionString), jm_lastIndexOf, [32], ['C'])),
                    if(cmp(ge, l_startIndex, 0), [
                        set(fld(this, f_glShaderVersionString), send(fld(this, f_glShaderVersionString), jm_substring, [bin(i, add, l_startIndex, 1)]))], []),
                    set(fld(this, f_shaderVersion), scall('JcInteger', jm_parseInt, [send(fld(this, f_glShaderVersionString), jm_replace, [fld(scall('JcCommonSeps', jm_getInstance, []), f_PERIOD), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])]))], [])], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, l_METHOD_NAME, l_e]))])], none),
            set(fld(this, f_glRenderer), send(l_gl, jm_glGetString, [sf('JcGL10', 'GL_RENDERER')])),
            set(fld(this, f_glVendor), send(l_gl, jm_glGetString, [sf('JcGL10', 'GL_VENDOR')])),
            set(fld(this, f_glExtensions), send(l_gl, jm_glGetString, [sf('JcGL10', 'GL_EXTENSIONS')])),
            if(cmp(ge, send(fld(this, f_glExtensions), jm_indexOf, [fld(this, f_GL_EXT_GPU_SHADER_100)]), 0), [
                set(fld(this, f_glExtensionGPUShader100), true)], [
                set(fld(this, f_glExtensionGPUShader100), false)]),
            if(cmp(ge, send(fld(this, f_glExtensions), jm_indexOf, [fld(this, f_GL_EXT_GPU_SHADER4)]), 0), [
                set(fld(this, f_glExtensionGPUShader4), true)], [
                set(fld(this, f_glExtensionGPUShader4), false)]),
            if(eq(fld(this, f_glRenderer), null), [
                set(fld(this, f_glRenderer), fld(fld(this, f_stringUtil), f_EMPTY_STRING))], []),
            if(cmp(ge, send(send(fld(this, f_glRenderer), jm_toLowerCase, []), jm_indexOf, ["pixelflinger"]), 0), [
                set(fld(this, f_acceleratedString), cat(str("Probably Not for "), str(fld(this, f_glRenderer)))),
                set(fld(this, f_possiblyAccelerated), false)], [
                set(fld(this, f_acceleratedString), cat(str("Probably for "), str(fld(this, f_glRenderer)))),
                set(fld(this, f_possiblyAccelerated), true)]),
            set(fld(this, f_glExtensionDrawTexture), false),
            if(eq(fld(this, f_glVersionString), null), [
                set(fld(this, f_glVersionString), fld(fld(this, f_stringUtil), f_EMPTY_STRING)),
                set(fld(this, f_glVersion), fld(this, f_VERSION_UNK))], [
                if(cmp(ge, send(fld(this, f_glVersionString), jm_indexOf, [" 1.0"]), 0), [
                set(fld(this, f_glVersion), fld(this, f_VERSION_1_0))], [
                if(cmp(ge, send(fld(this, f_glVersionString), jm_indexOf, [" 1.1"]), 0), [
                set(fld(this, f_glVersion), fld(this, f_VERSION_1_1))], [
                set(fld(this, f_glVersion), fld(this, f_VERSION_UNK))])])]),
            if(inst(l_gl, 'JcGL11'), [
                set(fld(this, f_glInstanceVersion), fld(this, f_VERSION_1_1))], [
                if(inst(l_gl, 'JcGL10'), [
                set(fld(this, f_glInstanceVersion), fld(this, f_VERSION_1_0))], [])]),
            if(eq(fld(this, f_glVendor), null), [
                set(fld(this, f_glVendor), fld(fld(this, f_stringUtil), f_EMPTY_STRING))], []),
            if(eq(fld(this, f_glExtensions), null), [
                set(fld(this, f_glExtensions), fld(fld(this, f_stringUtil), f_EMPTY_STRING))], []),
            if(fld(this, f_possiblyAccelerated), [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["VBO:?"]), jm_appendboolean, [eq(fld(this, f_glInstanceVersion), fld(this, f_VERSION_1_1))]), jm_append, ["||"]), jm_appendboolean, [send(this, jm_isExtension, [fld(l_openGLFeatureFactory, f_OPENGL_VERTEX_BUFFER_OBJECT)])]), jm_toString, []), this, l_METHOD_NAME])),
                if(or(eq(fld(this, f_glInstanceVersion), fld(this, f_VERSION_1_1)), send(this, jm_isExtension, [fld(l_openGLFeatureFactory, f_OPENGL_VERTEX_BUFFER_OBJECT)])), [
                    if(scall('JcAndroidUtil', jm_isAndroid, []), [
                        do(scall('JcPreLogUtil', jm_put, ["VBO implementation was detected, but disabled by default for Android", this, l_METHOD_NAME]))], [
                        do(scall('JcPreLogUtil', jm_put, ["VBO implementation was detected, but disabled for now", this, l_METHOD_NAME]))])], [])], []),
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            if(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL_AUTO_SELECT)]), [
                if(fld(this, f_vertexBufferObjectSupport), [
                    do(send(l_openGLImageSpecificFactory, jm_setImageFactory, [new('JcOpenGLESGL11VBOImageFactory', [])]))], [
                    do(send(l_stringBuffer, jm_append, ["OpenGL is on but "])),
                    do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(l_openGLFeatureFactory, f_OPENGL_DRAW_TEXTURE)])])),
                    do(send(l_stringBuffer, jm_append, [" was not available"])),
                    do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
                    do(send(l_openGLImageSpecificFactory, jm_setImageFactory, [new('JcOpenGLESGL10ImageFactory', [])]))])], [
                do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(l_openGLFeatureFactory, f_OPENGL_AUTO_SELECT)])])),
                do(send(l_stringBuffer, jm_append, [" is not on"])),
                do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
                do(send(l_openGLImageSpecificFactory, jm_setImageFactory, [new('JcOpenGLESGL10ImageFactory', [])]))]),
            local(l_maxTextureSizeArray, newarr([1], 0)),
            do(send(l_gl, jm_glGetIntegerv, [sf('JcGL10', 'GL_MAX_TEXTURE_SIZE'), l_maxTextureSizeArray, 0])),
            set(fld(this, f_maxTextureSize), idx(l_maxTextureSizeArray, 0)),
            set(fld(this, f_initialized), true)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, l_METHOD_NAME, l_e]))])], none)]).

    
jmethod('JcOpenGLCapabilities', i, jm_isExtension, [l_gameFeature],
    [nop,
        local(l_index, send(fld(this, f_glExtensions), jm_indexOf, [send(l_gameFeature, jm_getName, [])])),
        if(cmp(ge, l_index, 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcOpenGLCapabilities', i, jm_isGlExtensionDrawTexture, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_glExtensionDrawTexture))]).

    
jmethod('JcOpenGLCapabilities', i, jm_isGlExtensionGPUShader100, [],
    [nop,
        ret(fld(this, f_glExtensionGPUShader100))]).

    
jmethod('JcOpenGLCapabilities', i, jm_isGlExtensionGPUShader4, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_glExtensionGPUShader4))]).

    
jmethod('JcOpenGLCapabilities', i, jm_getGlVersion, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_glVersion))]).

    
jmethod('JcOpenGLCapabilities', i, jm_getGlVersionString, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_glVersionString))]).

    
jmethod('JcOpenGLCapabilities', i, jm_getGlShaderVersion, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_glShaderVersionString))]).

    
jmethod('JcOpenGLCapabilities', i, jm_isGlThreedDrawTexture, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_glThreedDrawTexture))]).

    
jmethod('JcOpenGLCapabilities', i, jm_getGlRenderer, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_glRenderer))]).

    
jmethod('JcOpenGLCapabilities', i, jm_isVertexBufferObjectSupport, [],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        ret(fld(this, f_vertexBufferObjectSupport))]).

    
jmethod('JcOpenGLCapabilities', i, jm_isTextureSizeValid, [l_widthAndHeight],
    [nop,
        do(send(this, jm_requireInitialization, [])),
        if(cmp(ge, fld(this, f_maxTextureSize), l_widthAndHeight), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcOpenGLCapabilities', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["GL_VERSION: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_glVersionString)])),
        do(send(l_stringBuffer, jm_append, [" GL_SHADING_LANGUAGE_VERSION: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_glShaderVersionString)])),
        do(send(l_stringBuffer, jm_append, [" GL_RENDERER: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_glRenderer)])),
        do(send(l_stringBuffer, jm_append, [" GL_VENDOR: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_glVendor)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [" Is Accelerated: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_acceleratedString)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [" VBO Support: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isVertexBufferObjectSupport, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [" Max Texture Size: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_maxTextureSize)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [" GL_EXTENSIONS: "])),
        try([
            local(l_tokenizer, new('JcTokenizer', [fld(l_commonSeps, f_SPACE)])),
            local(l_list, send(l_tokenizer, jm_getTokensFromString, [fld(this, f_glExtensions), new('JcBasicArrayListD', [])])),
            local(l_size, send(l_list, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [idx(fld(l_list, f_objectArray), l_index)])]))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_TOSTRING), l_e]))])], none),
        ret(send(l_stringBuffer, jm_toString, []))]).

