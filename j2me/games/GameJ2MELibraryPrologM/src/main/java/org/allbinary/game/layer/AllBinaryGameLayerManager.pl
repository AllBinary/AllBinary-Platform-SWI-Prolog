% Generated Code Do Not Modify

jclass('JcAllBinaryGameLayerManager', 'JcAllBinaryLayerManager', [], [f_backgroundBasicColor = null, f_foregroundBasicColor = null, f_gameInfo = null, f_playerGameInputCompositeInterface = null], ['NULL_ALLBINARY_LAYER_MANAGER' = null, 'ID' = null], 'org.allbinary.game.layer', class).

jmethod('JcAllBinaryGameLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayerManager', jclinit, [])),
        set(sf('JcAllBinaryGameLayerManager', 'NULL_ALLBINARY_LAYER_MANAGER'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(sf('JcAllBinaryGameLayerManager', 'ID'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [22]))]).

    
jmethod('JcAllBinaryGameLayerManager', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcAllBinaryGameLayerManager', 'NULL_ALLBINARY_LAYER_MANAGER'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcAllBinaryGameLayerManager', 'NULL_ALLBINARY_LAYER_MANAGER'), new('JcAllBinaryGameLayerManager', [fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), sf('JcGameInfo', 'NONE')]))], []),
        ret(sf('JcAllBinaryGameLayerManager', 'NULL_ALLBINARY_LAYER_MANAGER'))]).

    
jmethod('JcAllBinaryGameLayerManager', s, jnew, [l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo],
    [ret(alloc('JcAllBinaryGameLayerManager', jinit_JcAllBinaryGameLayerManager, [l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo], false))]).

jmethod('JcAllBinaryGameLayerManager', i, jinit_JcAllBinaryGameLayerManager, [l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo],
    [nop,
        do(nv(this, 'JcAllBinaryLayerManager', jinit_JcAllBinaryLayerManager, [])),
        set(fld(this, f_playerGameInputCompositeInterface), sf('JcNullPlayerGameInputComposite', 'NULL_PLAYER_GAME_INPUT_COMPOSITE')),
        set(fld(this, f_backgroundBasicColor), l_backgroundBasicColor),
        set(fld(this, f_foregroundBasicColor), l_foregroundBasicColor),
        local(l_itemColorFactory, scall('JcItemColorFactory', jm_getInstance, [])),
        set(fld(l_itemColorFactory, f_INVERT_PAINT), send(fld(this, f_backgroundBasicColor), jm_intValue, [])),
        set(fld(l_itemColorFactory, f_PAINT), send(fld(this, f_foregroundBasicColor), jm_intValue, [])),
        set(fld(this, f_gameInfo), l_gameInfo)]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_getLayerManager, [],
    [nop,
        ret(this)]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_init, [],
    [nop]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_getBackgroundBasicColor, [],
    [nop,
        ret(fld(this, f_backgroundBasicColor))]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_setBackgroundBasicColor, [l_backgroundBasicColor],
    [nop,
        set(fld(this, f_backgroundBasicColor), l_backgroundBasicColor),
        set(fld(scall('JcItemColorFactory', jm_getInstance, []), f_INVERT_PAINT), send(fld(this, f_backgroundBasicColor), jm_intValue, []))]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_getForegroundBasicColor, [],
    [nop,
        ret(fld(this, f_foregroundBasicColor))]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_setForegroundBasicColor, [l_foregroundBasicColor],
    [nop,
        set(fld(this, f_foregroundBasicColor), l_foregroundBasicColor),
        set(fld(scall('JcItemColorFactory', jm_getInstance, []), f_PAINT), send(fld(this, f_foregroundBasicColor), jm_intValue, []))]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_getGameInfo, [],
    [nop,
        ret(fld(this, f_gameInfo))]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_setGameInfo, [l_gameInfo],
    [nop,
        set(fld(this, f_gameInfo), l_gameInfo)]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_setLayerProcessorList, [l_list],
    [nop,
        local(l_layerProcessorInterfaceArray, newarr([send(l_list, jm_size, [])], null)),
        local(l_size, alen(l_layerProcessorInterfaceArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_layerProcessorInterfaceArray, l_index), idx(fld(l_list, f_objectArray), l_index))]),
        do(send(this, jm_setLayerProcessorArray, [l_layerProcessorInterfaceArray]))]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_setPlayerGameInputCompositeInterface, [l_playerGameInputCompositeInterface],
    [nop,
        set(fld(this, f_playerGameInputCompositeInterface), l_playerGameInputCompositeInterface)]).

    
jmethod('JcAllBinaryGameLayerManager', i, jm_getPlayerGameInputCompositeInterface, [],
    [nop,
        ret(fld(this, f_playerGameInputCompositeInterface))]).

