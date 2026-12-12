% Generated Code Do Not Modify

jclass('JcCombatGameCanvas', 'JcAllBinaryGameCanvas', [], [], ['basicLayerProcessor' = null], 'org.allbinary.game.combat.canvas', class).

jmethod('JcCombatGameCanvas', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryGameCanvas', jclinit, [])),
        set(sf('JcCombatGameCanvas', 'basicLayerProcessor'), newarr([0], null))]).

    
jmethod('JcCombatGameCanvas', s, jnew, [l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered],
    [ret(alloc('JcCombatGameCanvas', jinit_JcCombatGameCanvas, [l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered], false))]).

jmethod('JcCombatGameCanvas', i, jinit_JcCombatGameCanvas, [l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered],
    [nop,
        do(nv(this, 'JcAllBinaryGameCanvas', jinit_JcAllBinaryGameCanvas, [l_cmdListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered]))]).

    
jmethod('JcCombatGameCanvas', i, jm_CombatGameCanvas_init, [],
    [nop,
        do(send(scall('JcDestroyEventCircularStaticPool', jm_getInstance, []), jm_init, [this])),
        do(send(scall('JcProgressCanvasFactory', jm_getInstance, []), jm_addNormalPortion, [50, "Destroy Events"]))]).

    
jmethod('JcCombatGameCanvas', i, jm_initApp, [l_abeClientInformation],
    [nop,
        do(send(this, jm_CombatGameCanvas_init, [])),
        do(sup(this, 'JcAllBinaryGameCanvas', jm_initApp, [l_abeClientInformation]))]).

    
jmethod('JcCombatGameCanvas', i, jm_initConfigurablePortion, [l_portion],
    [nop,
        do(scall('JcDestroyedLayerProcessor', jm_init, [])),
        do(send(scall('JcProgressCanvasFactory', jm_getInstance, []), jm_addNormalPortion, [l_portion, "Basic Processors"])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_gameFeatureFactory, scall('JcGameFeatureFactory', jm_getInstance, [])),
        if(and(send(l_features, jm_isFeature, [fld(l_gameFeatureFactory, f_DROPPED_ITEMS)]), send(l_features, jm_isFeature, [fld(l_gameFeatureFactory, f_DROPPED_ITEMS_FROM_DEATH)])), [
            set(sf('JcCombatGameCanvas', 'basicLayerProcessor'), newarr([2], null)),
            set(idx(sf('JcCombatGameCanvas', 'basicLayerProcessor'), 0), scall('JcDestroyedLayerProcessor', jm_getInstance, [])),
            set(idx(sf('JcCombatGameCanvas', 'basicLayerProcessor'), 1), scall('JcDropLayerProcessor', jm_getInstance, []))], [
            set(sf('JcCombatGameCanvas', 'basicLayerProcessor'), newarr([1], null)),
            set(idx(sf('JcCombatGameCanvas', 'basicLayerProcessor'), 0), scall('JcDestroyedLayerProcessor', jm_getInstance, []))])]).

    
jmethod('JcCombatGameCanvas', i, jm_processPlayingGame, [],
    [nop,
        do(sup(this, 'JcAllBinaryGameCanvas', jm_processPlayingGame, [])),
        for([local(l_index, alen(sf('JcCombatGameCanvas', 'basicLayerProcessor')))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(sf('JcCombatGameCanvas', 'basicLayerProcessor'), l_index), jm_process, [fld(this, f_gameLayerManager)]))])]).

    
jmethod('JcCombatGameCanvas', i, jm_cleanupGame, [],
    [nop,
        do(sup(this, 'JcAllBinaryGameCanvas', jm_cleanupGame, [])),
        for([local(l_index, alen(sf('JcCombatGameCanvas', 'basicLayerProcessor')))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(send(idx(sf('JcCombatGameCanvas', 'basicLayerProcessor'), l_index), jm_getList, []), jm_clear, []))]),
        do(send(scall('JcGroupLayerManagerListener', jm_getInstance, []), jm_clear, [])),
        do(send(scall('JcGroupLayerManagerListener', jm_getInstance, []), jm_log, [])),
        do(send(scall('JcDestroyedEventHandler', jm_getInstance, []), jm_removeAllListeners, [])),
        do(send(this, jm_cleanupManager, []))]).

    
jmethod('JcCombatGameCanvas', i, jm_cleanupManager, [],
    [nop,
        do(send(fld(this, f_gameLayerManager), jm_cleanup, []))]).

