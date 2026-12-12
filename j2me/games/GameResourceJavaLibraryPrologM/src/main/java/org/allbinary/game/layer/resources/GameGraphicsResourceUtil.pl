% Generated Code Do Not Modify

jclass('JcGameGraphicsResourceUtil', 'JObject', [], [f_logUtil = null, f_SPRITE = null, f_QUARTER = null, f_name = null], ['instance' = null], 'org.allbinary.game.layer.resources', class).

jmethod('JcGameGraphicsResourceUtil', s, jclinit, [],
    [nop,
        set(sf('JcGameGraphicsResourceUtil', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameGraphicsResourceUtil', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameGraphicsResourceUtil', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameGraphicsResourceUtil', 'instance'), new('JcGameGraphicsResourceUtil', []))], []),
        ret(sf('JcGameGraphicsResourceUtil', 'instance'))]).

    
jmethod('JcGameGraphicsResourceUtil', s, jnew, [],
    [ret(alloc('JcGameGraphicsResourceUtil', jinit_JcGameGraphicsResourceUtil, [], false))]).

jmethod('JcGameGraphicsResourceUtil', i, jinit_JcGameGraphicsResourceUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_SPRITE), "_sprite"),
        set(fld(this, f_QUARTER), "_quarter"),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        try([
            set(fld(this, f_name), send(this, jm_getString, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcGameGraphicsResourceUtil', i, jm_getString, [],
    [nop,
        local(l_graphicsFeatureFactory, scall('JcGraphicsFeatureFactory', jm_getInstance, [])),
        local(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_NONE)),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_IMAGE_TO_ARRAY_GRAPHICS)]), [
            set(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_IMAGE_TO_ARRAY_GRAPHICS))], [
            if(send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_SPRITE_FULL_GRAPHICS)]), [
            set(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_SPRITE_FULL_GRAPHICS))], [
            if(send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_SPRITE_QUARTER_ROTATION_GRAPHICS)]), [
            set(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_SPRITE_QUARTER_ROTATION_GRAPHICS))], [
            if(send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_IMAGE_ROTATION_ON_THE_FLY)]), [
            set(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_IMAGE_ROTATION_ON_THE_FLY))], [])])])]),
        ret(send(this, jm_getStringForFeature, [l_graphicsFeature]))]).

    
jmethod('JcGameGraphicsResourceUtil', i, jm_getStringForFeature, [l_graphicsFeature],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_graphicsFeatureFactory, scall('JcGraphicsFeatureFactory', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_VECTOR_GRAPHICS)]), [], [
            if(send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_IMAGE_GRAPHICS)]), [
            if(or(eq(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_IMAGE_TO_ARRAY_GRAPHICS)), eq(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_IMAGE_ROTATION_ON_THE_FLY))), [], [
                if(eq(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_SPRITE_FULL_GRAPHICS)), [
                do(send(l_stringBuffer, jm_append, [fld(this, f_SPRITE)]))], [
                if(eq(l_graphicsFeature, fld(l_graphicsFeatureFactory, f_SPRITE_QUARTER_ROTATION_GRAPHICS)), [
                do(send(l_stringBuffer, jm_append, [fld(this, f_QUARTER)])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_SPRITE)]))], [
                throw(new('JcException', ["None/Unknown Sub Image Resource Type Specified"]))])])])], [
            if(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), [
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCanvasStrings', jm_getInstance, []), f_OBJ_MODEL)]))], [
            throw(new('JcException', ["None/Unknown Main Image Resource Type Specified"]))])])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcGameGraphicsResourceUtil', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

