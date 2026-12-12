% Generated Code Do Not Modify

jclass('JcOnDemandLoader', 'JObject', [], [f_onDemandResourcesFactory = null, f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = null, f_resourceAnimationInterfaceFactoryInterfaceFactory = null], [], 'org.allbinary.game.layer.resources', class).

jmethod('JcOnDemandLoader', s, jclinit, [],
    [nop]).

    
jmethod('JcOnDemandLoader', s, jnew, [l_onDemandResourcesFactory, l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, l_resourceAnimationInterfaceFactoryInterfaceFactory],
    [ret(alloc('JcOnDemandLoader', jinit_JcOnDemandLoader, [l_onDemandResourcesFactory, l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, l_resourceAnimationInterfaceFactoryInterfaceFactory], false))]).

jmethod('JcOnDemandLoader', i, jinit_JcOnDemandLoader, [l_onDemandResourcesFactory, l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, l_resourceAnimationInterfaceFactoryInterfaceFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_onDemandResourcesFactory), l_onDemandResourcesFactory),
        set(fld(this, f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory), l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory),
        set(fld(this, f_resourceAnimationInterfaceFactoryInterfaceFactory), l_resourceAnimationInterfaceFactoryInterfaceFactory)]).

    
jmethod('JcOnDemandLoader', i, jm_init, [l_imageCache, l_level, l_loadingString],
    [nop,
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ALL)]), [
            if(send(fld(this, f_resourceAnimationInterfaceFactoryInterfaceFactory), jm_isInitialized, []), [
                ret], []),
            do(send(this, jm_initAll, [l_imageCache, l_loadingString]))], [
            if(ne(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_ALL), jm_getLevel, [])), [
            local(l_layerPlacementInterfaceBasicArrayListFactoryInterface, send(fld(this, f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory), jm_getInstance, [l_level])),
            do(send(this, jm_initLevel, [l_layerPlacementInterfaceBasicArrayListFactoryInterface, l_imageCache, l_level, l_loadingString]))], [])])]).

    
jmethod('JcOnDemandLoader', i, jm_initAll, [l_imageCache, l_loadingString],
    [nop,
        local(l_index, 0),
        local(l_portion, 120),
        local(l_onDemandResources, null),
        for([local(l_onDemandIndex, send(fld(this, f_onDemandResourcesFactory), jm_size, []))], cmp(ge, pre(l_onDemandIndex, i, -1), 0), [], [
            set(l_onDemandResources, send(fld(this, f_onDemandResourcesFactory), jm_remove, [l_onDemandIndex])),
            if(ne(l_onDemandResources, sf('JcOnDemandResources', 'NULL_ON_DEMAND_RESOURCES')), [
                set(l_index, send(l_onDemandResources, jm_initAt, [l_imageCache, fld(this, f_resourceAnimationInterfaceFactoryInterfaceFactory), l_portion, l_loadingString, l_index]))], [])])]).

    
jmethod('JcOnDemandLoader', i, jm_initLevel, [l_layerPlacementInterfaceBasicArrayListFactoryInterface, l_imageCache, l_level, l_loadingString],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_portion, 120),
        local(l_index, 0),
        local(l_onDemandArray, send(l_layerPlacementInterfaceBasicArrayListFactoryInterface, jm_getOnDemandResources, [])),
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(l_commonStrings, f_START)]), jm_appendint, [alen(l_onDemandArray)]), jm_toString, []), this, "initLevel"])),
        local(l_onDemandResources, null),
        for([local(l_onDemandIndex, alen(l_onDemandArray))], cmp(ge, pre(l_onDemandIndex, i, -1), 0), [], [
            set(l_onDemandResources, send(fld(this, f_onDemandResourcesFactory), jm_remove, [idx(l_onDemandArray, l_onDemandIndex)])),
            if(ne(l_onDemandResources, sf('JcOnDemandResources', 'NULL_ON_DEMAND_RESOURCES')), [
                set(l_index, send(l_onDemandResources, jm_initAt, [l_imageCache, fld(this, f_resourceAnimationInterfaceFactoryInterfaceFactory), l_portion, l_loadingString, l_index]))], [])])]).

