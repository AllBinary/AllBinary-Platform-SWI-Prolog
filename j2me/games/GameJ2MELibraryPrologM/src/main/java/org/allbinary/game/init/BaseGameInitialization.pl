% Generated Code Do Not Modify

jclass('JcBaseGameInitialization', 'JObject', ['JcGameInitializationInterface'], [f_resourceInitializationArray = null, f_portion = 0, f_initialized = false, f_EARLY_RESOURCES = 0, f_GAME_RESOURCES = 0, f_EARLY_CHANGABLE_RESOURCES = 0, f_GAME_CHANGABLE_RESOURCES = 0, f_gameInitialized = false, f_allLoaded = false], ['NULL_BASE_GAME_INITIALIZATION' = null], 'org.allbinary.game.init', class).

jmethod('JcBaseGameInitialization', s, jclinit, [],
    [nop,
        set(sf('JcBaseGameInitialization', 'NULL_BASE_GAME_INITIALIZATION'), new('JcBaseGameInitialization', [newarr([0], null), 0]))]).

    
jmethod('JcBaseGameInitialization', s, jnew, [l_resourceInitializationArray, l_portion],
    [ret(alloc('JcBaseGameInitialization', jinit_JcBaseGameInitialization, [l_resourceInitializationArray, l_portion], false))]).

jmethod('JcBaseGameInitialization', i, jinit_JcBaseGameInitialization, [l_resourceInitializationArray, l_portion],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EARLY_RESOURCES), 0),
        set(fld(this, f_GAME_RESOURCES), 1),
        set(fld(this, f_EARLY_CHANGABLE_RESOURCES), 2),
        set(fld(this, f_GAME_CHANGABLE_RESOURCES), 3),
        set(fld(this, f_resourceInitializationArray), l_resourceInitializationArray),
        set(fld(this, f_portion), l_portion)]).

    
jmethod('JcBaseGameInitialization', i, jm_initKey, [l_portion],
    [nop]).

    
jmethod('JcBaseGameInitialization', i, jm_initKeyMapping, [l_abeClientInformation, l_portion],
    [nop,
        if(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_isChangedFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_INPUT_MAPPING)]), [
            do(send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_init, [l_abeClientInformation])),
            do(send(scall('JcProgressCanvasFactory', jm_getInstance, []), jm_addNormalPortion, [50, "Game Keys"])),
            do(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_remove, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_INPUT_MAPPING)]))], [])]).

    
jmethod('JcBaseGameInitialization', i, jm_init, [l_abeClientInformation, l_commandListener, l_level],
    [nop,
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        if(and(not(send(this, jm_isInitialized, [])), or(eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_ALL), jm_getLevel, [])), eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_EARLY), jm_getLevel, [])))), [
            local(l_localPortion, 40),
            if(eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_EARLY), jm_getLevel, [])), [
                set(l_localPortion, 8)], []),
            do(send(this, jm_setInitialized, [true])),
            do(send(this, jm_initKey, [send(this, jm_getPortion, [])])),
            do(send(this, jm_initKeyMapping, [l_abeClientInformation, send(this, jm_getPortion, [])])),
            do(send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_init, [])),
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [l_localPortion, "Game Key Events"])),
            do(send(scall('JcBasicTouchInputFactory', jm_getInstance, []), jm_init, [send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])])),
            do(scall('JcCancelTouchButtonInputFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [l_localPortion, "Touch Input"])),
            do(send(scall('JcCompleteMotionGestureInputToGameMotionGestureInput', jm_getInstance, []), jm_init, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [l_localPortion, "Motion Input"])),
            do(scall('JcGameFeatureImageCacheFactory', jm_init, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [l_localPortion, "Image Cache"])),
            do(send(idx(fld(this, f_resourceInitializationArray), fld(this, f_EARLY_RESOURCES)), jm_init, []))], [])]).

    
jmethod('JcBaseGameInitialization', i, jm_resourceInitialization, [l_level],
    [nop,
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        if(and(send(this, jm_resourceAnimationChange, []), eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_EARLY), jm_getLevel, []))), [
            do(send(this, jm_clearResources, [])),
            do(send(idx(fld(this, f_resourceInitializationArray), fld(this, f_EARLY_CHANGABLE_RESOURCES)), jm_init, []))], []),
        if(and(send(this, jm_resourceAnimationChange, []), eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_ALL), jm_getLevel, []))), [
            if(fld(this, f_allLoaded), [
                do(send(this, jm_clearResources, []))], []),
            if(eq(send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_getList, []), jm_size, []), 0), [
                do(send(idx(fld(this, f_resourceInitializationArray), fld(this, f_EARLY_CHANGABLE_RESOURCES)), jm_init, []))], []),
            do(send(idx(fld(this, f_resourceInitializationArray), fld(this, f_GAME_CHANGABLE_RESOURCES)), jm_init, [])),
            set(fld(this, f_allLoaded), true)], [])]).

    
jmethod('JcBaseGameInitialization', i, jm_resourceAnimationChange, [],
    [nop,
        local(l_changedGameFeatureListener, scall('JcChangedGameFeatureListener', jm_getInstance, [])),
        local(l_gameConfigurationCentral, scall('JcGameConfigurationCentral', jm_getInstance, [])),
        if(send(l_changedGameFeatureListener, jm_isChangedGameConfiguration, [fld(l_gameConfigurationCentral, f_SCALE)]), [
            ret(true)], []),
        if(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_isChangedFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_STATIC)]), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcBaseGameInitialization', i, jm_clearResources, [],
    [nop,
        set(fld(this, f_allLoaded), false),
        do(scall('JcGameFeatureImageCacheFactory', jm_releaseAll, [])),
        local(l_featuredAnimationInterfaceFactoryInterfaceFactory, scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, [])),
        do(send(l_featuredAnimationInterfaceFactoryInterfaceFactory, jm_clear, [])),
        do(send(scall('JcFeaturedResourceRelativeRelationshipFactory', jm_getInstance, []), jm_clear, []))]).

    
jmethod('JcBaseGameInitialization', i, jm_setGameInitialized, [l_gameInitialized],
    [nop,
        set(fld(this, f_gameInitialized), l_gameInitialized)]).

    
jmethod('JcBaseGameInitialization', i, jm_isGameInitialized, [],
    [nop,
        ret(fld(this, f_gameInitialized))]).

    
jmethod('JcBaseGameInitialization', i, jm_getPortion, [],
    [nop,
        ret(fld(this, f_portion))]).

    
jmethod('JcBaseGameInitialization', i, jm_setInitialized, [l_initialized],
    [nop,
        set(fld(this, f_initialized), l_initialized)]).

    
jmethod('JcBaseGameInitialization', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

