% Generated Code Do Not Modify

jclass('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', [], [], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jclinit, []))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', s, jm_createFactory, [],
    [nop,
        ret(new('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', ["TouchButton Animations"]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', s, jnew, [l_name],
    [ret(alloc('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', jinit_JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, [l_name], false))]).

jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jinit_JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, [l_name],
    [nop,
        do(nv(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jinit_JcBaseResourceAnimationInterfaceFactoryInterfaceFactory, [l_name, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_init, [l_level],
    [nop,
        do(send(this, jm_initImageCache, [scall('JcImageCacheFactory', jm_getInstance, []), l_level]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_initImageCache, [l_imageCache, l_level],
    [nop,
        if(any([and(ne(l_imageCache, null), not(inst(l_imageCache, 'JcImageCache')))]), [ret(sup(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jm_initImageCache, [l_imageCache, l_level]))], []),
        if(send(this, jm_isInitialized, []), [
            ret], []),
        local(l_portion, 140),
        local(l_loadingString, send(send(send(new('JcStringMaker', []), jm_append, [send(this, jm_toString, [])]), jm_append, [" Loading: "]), jm_toString, [])),
        local(l_index, 0),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        local(l_touchButtonBlankResource, scall('JcTouchButtonBlankResource', jm_getInstance, [])),
        local(l_touchButtonGenericActionResource, scall('JcTouchButtonGenericActionResource', jm_getInstance, [])),
        local(l_touchButtonStartResource, scall('JcTouchButtonStartResource', jm_getInstance, [])),
        local(l_touchButtonUpResource, scall('JcTouchButtonUpResource', jm_getInstance, [])),
        local(l_touchButtonDownResource, scall('JcTouchButtonDownResource', jm_getInstance, [])),
        local(l_touchButtonTurnLeftResource, scall('JcTouchButtonTurnLeftResource', jm_getInstance, [])),
        local(l_touchButtonTurnRightResource, scall('JcTouchButtonTurnRightResource', jm_getInstance, [])),
        local(l_touchButtonStrafeLeftResource, scall('JcTouchButtonStrafeLeftResource', jm_getInstance, [])),
        local(l_touchButtonStrafeRightResource, scall('JcTouchButtonStrafeRightResource', jm_getInstance, [])),
        local(l_touchButtonBlankResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonBlankResource, f_RESOURCE)])),
        local(l_touchButtonGenericActionResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonGenericActionResource, f_RESOURCE)])),
        local(l_touchButtonStartResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonStartResource, f_RESOURCE)])),
        local(l_touchButtonUpResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonUpResource, f_RESOURCE)])),
        local(l_touchButtonDownResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonDownResource, f_RESOURCE)])),
        local(l_touchButtonTurnLeftResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonTurnLeftResource, f_RESOURCE)])),
        local(l_touchButtonTurnRightResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonTurnRightResource, f_RESOURCE)])),
        local(l_touchButtonStrafeLeftResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonStrafeLeftResource, f_RESOURCE)])),
        local(l_touchButtonStrafeRightResourceImage, send(l_imageCache, jm_getWithKey, [fld(l_touchButtonStrafeRightResource, f_RESOURCE)])),
        local(l_nullAnimationFactory, scall('JcNullAnimationFactory', jm_getFactoryInstance, [])),
        if(send(send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []), jm_isOverScan, []), [
            do(send(l_imageCache, jm_getWithKey, [fld(scall('JcTouchButtonStartResource', jm_getInstance, []), f_HINT)]))], []),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        local(l_imageCompleteUtil, scall('JcImageCompleteUtil', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonBlankResourceImage, fld(l_touchButtonBlankResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonBlankResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonBlankResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonBlankResource, f_HINT), l_nullAnimationFactory])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonGenericActionResourceImage, fld(l_touchButtonGenericActionResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonGenericActionResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonGenericActionResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonGenericActionResource, f_HINT), l_nullAnimationFactory])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonStartResourceImage, fld(l_touchButtonStartResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonStartResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonStartResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonUpResourceImage, fld(l_touchButtonUpResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonUpResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonUpResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonUpResource, f_HINT), l_nullAnimationFactory])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonDownResourceImage, fld(l_touchButtonDownResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonDownResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonDownResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonDownResource, f_HINT), l_nullAnimationFactory])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonTurnLeftResourceImage, fld(l_touchButtonTurnLeftResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonTurnLeftResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonTurnLeftResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonTurnLeftResource, f_HINT), l_nullAnimationFactory])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonTurnRightResourceImage, fld(l_touchButtonTurnRightResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonTurnRightResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonTurnRightResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonTurnRightResource, f_HINT), l_nullAnimationFactory])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonStrafeLeftResourceImage, fld(l_touchButtonStrafeLeftResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonStrafeLeftResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonStrafeLeftResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonStrafeLeftResource, f_HINT), l_nullAnimationFactory])),
        do(send(l_progressCanvas, jm_addPortion, [l_portion, l_loadingString, post(l_index, i, 1)])),
        do(send(l_imageCompleteUtil, jm_waitForImage, [l_touchButtonStrafeRightResourceImage, fld(l_touchButtonStrafeRightResource, f_RESOURCE)])),
        do(send(this, jm_add, [fld(l_touchButtonStrafeRightResource, f_RESOURCE), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonStrafeRightResourceImage, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])])),
        do(send(this, jm_add, [fld(l_touchButtonStrafeRightResource, f_HINT), l_nullAnimationFactory])),
        if(send(send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []), jm_isOverScan, []), [
            local(l_touchButtonStartHintResource, send(l_imageCache, jm_getWithKey, [fld(scall('JcTouchButtonStartResource', jm_getInstance, []), f_HINT)])),
            do(send(this, jm_add, [fld(l_touchButtonStartResource, f_HINT), scall('JcOneRowSpriteIndexedAnimationFactory', jm_createFactory, [l_touchButtonStartHintResource, scall('JcAnimationBehaviorFactory', jm_getInstance, [])])]))], [
            do(send(this, jm_add, [fld(l_touchButtonStartResource, f_HINT), l_nullAnimationFactory]))]),
        do(sup(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jm_init, [l_level]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_isLoadingLevel, [l_level],
    [nop,
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        if(eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_TOUCH), jm_getLevel, [])), [
            ret(true)], [
            ret(sup(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jm_isLoadingLevel, [l_level]))])]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_isFeature, [],
    [nop,
        if(not(send(scall('JcFeatures', jm_getInstance, []), jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])), [
            ret(true)], [
            ret(false)])]).

