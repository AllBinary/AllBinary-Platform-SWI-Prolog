% Generated Code Do Not Modify

jclass('JcFeaturedResourceFactory', 'JObject', [], [f_logUtil = null, f_list = null, f_commonStrings = null, f_ANIMATION_FEATURES = null, f_IMAGE_LABEL = null, f_IMAGE_GRAPHICS_ARRAY = null, f_IMAGE_GRAPHICS_ROTATION = null, f_SPRITE_QUARTER = null, f_SPRITE_FULL = null, f_IS_LOADING_LEVEL_LABEL = null, f_IS_FEATURE = null, f_GAME_FEATURE_CONTROLLED = null], [], 'org.allbinary.game.resource', class).

jmethod('JcFeaturedResourceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcFeaturedResourceFactory', s, jnew, [],
    [ret(alloc('JcFeaturedResourceFactory', jinit_JcFeaturedResourceFactory, [], false))]).

jmethod('JcFeaturedResourceFactory', i, jinit_JcFeaturedResourceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ANIMATION_FEATURES), "Animation Features: Vector: "),
        set(fld(this, f_IMAGE_LABEL), " Image: "),
        set(fld(this, f_IMAGE_GRAPHICS_ARRAY), "Image Array: "),
        set(fld(this, f_IMAGE_GRAPHICS_ROTATION), "Image Rotate: "),
        set(fld(this, f_SPRITE_QUARTER), " Sprite Quarter: "),
        set(fld(this, f_SPRITE_FULL), " Sprite Full: "),
        set(fld(this, f_IS_LOADING_LEVEL_LABEL), " isLoadingLevel "),
        set(fld(this, f_IS_FEATURE), " isFeature: "),
        set(fld(this, f_GAME_FEATURE_CONTROLLED), "GameFeatureControlledInterface: ")]).

    
jmethod('JcFeaturedResourceFactory', i, jm_init, [l_level],
    [nop,
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_featureInterface, idx(fld(fld(this, f_list), f_objectArray), l_index)),
            local(l_isLoadingLevel, send(l_featureInterface, jm_isLoadingLevel, [l_level])),
            local(l_isFeature, send(l_featureInterface, jm_isFeature, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_GAME_FEATURE_CONTROLLED)]), jm_append, [send(l_featureInterface, jm_toString, [])]), jm_append, [fld(this, f_IS_LOADING_LEVEL_LABEL)]), jm_append, [send(scall('JcResourceLoadingLevelFactory', jm_getInstance, []), jm_getLevelString, [l_level])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP)]), jm_appendboolean, [l_isLoadingLevel]), jm_append, [fld(this, f_IS_FEATURE)]), jm_appendboolean, [l_isFeature]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_INIT)])),
            if(and(l_isLoadingLevel, l_isFeature), [
                do(send(l_featureInterface, jm_init, [l_level]))], [])]),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_graphicsFeatureFactory, scall('JcGraphicsFeatureFactory', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_ANIMATION_FEATURES)])),
        do(send(l_stringBuffer, jm_appendboolean, [send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_VECTOR_GRAPHICS)])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IMAGE_LABEL)])),
        do(send(l_stringBuffer, jm_appendboolean, [send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_IMAGE_GRAPHICS)])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_INIT)])),
        if(send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_IMAGE_GRAPHICS)]), [
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_IMAGE_GRAPHICS_ARRAY)])),
            do(send(l_stringBuffer, jm_appendboolean, [send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_IMAGE_TO_ARRAY_GRAPHICS)])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_IMAGE_GRAPHICS_ROTATION)])),
            do(send(l_stringBuffer, jm_appendboolean, [send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_IMAGE_TO_ARRAY_GRAPHICS)])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_SPRITE_QUARTER)])),
            do(send(l_stringBuffer, jm_appendboolean, [send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_SPRITE_QUARTER_ROTATION_GRAPHICS)])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_SPRITE_FULL)])),
            do(send(l_stringBuffer, jm_appendboolean, [send(l_features, jm_isFeature, [fld(l_graphicsFeatureFactory, f_SPRITE_FULL_GRAPHICS)])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_INIT)]))], [])]).

    
jmethod('JcFeaturedResourceFactory', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcFeaturedResourceFactory', i, jm_add, [l_featureInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_featureInterface])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_ADD)])),
        do(send(fld(this, f_list), jm_add, [l_featureInterface]))]).

    
jmethod('JcFeaturedResourceFactory', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

