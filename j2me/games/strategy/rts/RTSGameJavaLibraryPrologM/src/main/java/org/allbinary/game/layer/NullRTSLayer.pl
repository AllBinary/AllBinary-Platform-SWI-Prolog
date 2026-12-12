% Generated Code Do Not Modify

jclass('JcNullRTSLayer', 'JcNullPathFindingLayer', ['JcRTSPlayerLayerInterface'], [], ['NULL_RTS_LAYER' = null], 'org.allbinary.game.layer', class).

jmethod('JcNullRTSLayer', s, jclinit, [],
    [nop,
        do(scall('JcNullPathFindingLayer', jclinit, [])),
        set(sf('JcNullRTSLayer', 'NULL_RTS_LAYER'), new('JcNullRTSLayer', []))]).

jmethod('JcNullRTSLayer', s, jnew, [],
    [ret(alloc('JcNullRTSLayer', jinit_JcNullRTSLayer, [], false))]).

jmethod('JcNullRTSLayer', i, jinit_JcNullRTSLayer, [],
    [do(nv(this, 'JcNullPathFindingLayer', jinit_JcNullPathFindingLayer, []))]).

    
jmethod('JcNullRTSLayer', i, jm_getName, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_processInput, [l_layerManager],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_initInputProcessors, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_getGameNotificationHud, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_getCurrentScrollSelectionForm, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_setCurrentScrollSelectionForm, [l_currentScrollSelectionForm],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_getBuildingScrollSelectionForm, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_getPlayerGameInput, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_onEvent, [l_eventObject],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_onDestroyed, [l_destroyedEvent],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_getCapital, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_getRTSFormInput, [],
    [nop,
        ret(scall('JcNullRTSFormInputFactory', jm_getInstance, []))]).

    
jmethod('JcNullRTSLayer', i, jm_add, [l_sound],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_getPlayerOwnedRTSLayers, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullRTSLayer', i, jm_implmentsArtificialIntelligenceCompositeInterface, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

