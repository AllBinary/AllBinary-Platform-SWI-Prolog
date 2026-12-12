% Generated Code Do Not Modify

jclass('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', 'JObject', ['JcFeatureResourceAnimationInterfaceFactoryInterface'], [f_logUtil = null, f_commonStrings = null, f_hashtable = null, f_rectangleHashtable = null, f_rectangleArrayOfArraysHashtable = null, f_name = null, f_initialized = false], [], 'org.allbinary.animation.resource', class).

jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', s, jnew, [l_name, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable],
    [ret(alloc('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jinit_JcBaseResourceAnimationInterfaceFactoryInterfaceFactory, [l_name, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable], false))]).

jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jinit_JcBaseResourceAnimationInterfaceFactoryInterfaceFactory, [l_name, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_hashtable), l_hashtable),
        set(fld(this, f_rectangleHashtable), l_rectangleHashtable),
        set(fld(this, f_rectangleArrayOfArraysHashtable), l_rectangleArrayHashtable),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_init, [l_level],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Available List of Animations: "]), jm_append, [send(fld(this, f_hashtable), jm_toString, [])]), jm_toString, []), this, fld(l_commonStrings, f_INIT)])),
        do(send(this, jm_setInitialized, [true]))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_initImageCache, [l_imageCache, l_level],
    [nop]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_add, [l_resource, l_animationInterfaceFactoryInterface],
    [nop,
        if(send(fld(this, f_hashtable), jm_containsKey, [l_resource]), [
            throw(new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["Resource Already Created: "]), jm_append, [l_resource]), jm_toString, [])]))], []),
        do(send(fld(this, f_hashtable), jm_put, [l_resource, l_animationInterfaceFactoryInterface]))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_getBasicAnimationInterfaceFactoryInstance, [l_resource],
    [nop,
        local(l_basicAnimationInterfaceFactoryInterfaceCanBeNull, send(fld(this, f_hashtable), jm_get, [l_resource])),
        if(eq(l_basicAnimationInterfaceFactoryInterfaceCanBeNull, null), [
            ret(sf('JcNullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY'))], []),
        ret(l_basicAnimationInterfaceFactoryInterfaceCanBeNull)]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_getRectangle, [l_resource],
    [nop,
        local(l_rectangleCanBeNull, send(fld(this, f_rectangleHashtable), jm_get, [l_resource])),
        if(eq(l_rectangleCanBeNull, null), [
            ret(sf('JcRectangleFactory', 'SINGLETON'))], []),
        ret(l_rectangleCanBeNull)]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_addRectangle, [l_resource, l_rectangle],
    [nop,
        do(send(fld(this, f_rectangleHashtable), jm_put, [l_resource, l_rectangle]))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_getRectangleArrayOfArrays, [l_resource],
    [nop,
        local(l_valueCanBeNull, send(fld(this, f_rectangleArrayOfArraysHashtable), jm_get, [l_resource])),
        if(ne(l_valueCanBeNull, null), [
            local(l_rectangleArrayOfArrays, l_valueCanBeNull),
            ret(l_rectangleArrayOfArrays)], [
            ret(sf('JcRectangleFactory', 'ARRAY_OF_ARRAYS'))])]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_addRectangleArrayOfArrays, [l_resource, l_rectangleArrayOfArrays],
    [nop,
        do(send(fld(this, f_rectangleArrayOfArraysHashtable), jm_put, [l_resource, l_rectangleArrayOfArrays]))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_isFeature, [],
    [nop,
        ret(false)]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_isLoadingLevel, [l_level],
    [nop,
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        if(eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_ALL), jm_getLevel, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(send(this, jm_getClass, []), jm_getName, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SEMICOLON)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(this, f_name)]), jm_toString, []))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_getHashtable, [],
    [nop,
        ret(fld(this, f_hashtable))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_getRectangleHashtable, [],
    [nop,
        ret(fld(this, f_rectangleHashtable))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_getRectangleArrayOfArraysHashtable, [],
    [nop,
        ret(fld(this, f_rectangleArrayOfArraysHashtable))]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_setInitialized, [l_initialized],
    [nop,
        set(fld(this, f_initialized), l_initialized)]).

    
jmethod('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

