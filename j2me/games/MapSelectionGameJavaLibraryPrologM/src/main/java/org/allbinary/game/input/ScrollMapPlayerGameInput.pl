% Generated Code Do Not Modify

jclass('JcScrollMapPlayerGameInput', 'JcPlayerGameInput', [], [f_inputProcessorArray = null, f_border = 0, f_inputList = null, f_isSingleKeyProcessing = false, f_geographicMapInterface = null, f_maxBottom = 0, f_maxRight = 0, f_scrollMapEvent = null], [], 'org.allbinary.game.input', class).

jmethod('JcScrollMapPlayerGameInput', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, []))]).

    
jmethod('JcScrollMapPlayerGameInput', s, jnew, [l_geographicMapInterface, l_list, l_playerInputId],
    [ret(alloc('JcScrollMapPlayerGameInput', jinit_JcScrollMapPlayerGameInput, [l_geographicMapInterface, l_list, l_playerInputId], false))]).

jmethod('JcScrollMapPlayerGameInput', i, jinit_JcScrollMapPlayerGameInput, [l_geographicMapInterface, l_list, l_playerInputId],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [l_list, new('JcBasicArrayListD', []), l_playerInputId])),
        set(fld(this, f_inputProcessorArray), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        set(fld(this, f_border), 150),
        set(fld(this, f_isSingleKeyProcessing), or(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_REPEAT_PRESS)]), send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_PRESS)]))),
        set(fld(this, f_scrollMapEvent), new('JcScrollMapEvent', [this])),
        do(send(this, jm_initInputProcessors, [])),
        set(fld(this, f_geographicMapInterface), l_geographicMapInterface),
        set(fld(this, f_inputList), l_list),
        do(send(this, jm_init, []))]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_move, [l_dx, l_dy],
    [nop,
        local(l_terrainTiledLayer, send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        do(send(l_terrainTiledLayer, jm_moveDXY, [neg(i, l_dx), neg(i, l_dy)])),
        do(send(fld(this, f_scrollMapEvent), jm_setDxDy, [neg(i, l_dx), neg(i, l_dy)])),
        do(send(scall('JcScrollMapEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_scrollMapEvent)]))]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_init, [],
    [nop,
        set(fld(this, f_maxBottom), send(this, jm_getSpecialHeight, [])),
        set(fld(this, f_maxRight), send(this, jm_getSpecialWidth, []))]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_scrollMiddleX, [],
    [nop,
        local(l_terrainTiledLayer, send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        do(send(this, jm_move, [neg(i, send(l_terrainTiledLayer, jm_getXP, [])), 0])),
        if(cmp(lt, send(l_terrainTiledLayer, jm_getWidth, []), send(l_displayInfo, jm_getLastWidth, [])), [
            local(l_diffX, bin(i, shr, bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), send(l_terrainTiledLayer, jm_getWidth, [])), 1)),
            do(send(this, jm_move, [neg(i, l_diffX), 0]))], [
            local(l_diffX, bin(i, shr, bin(i, sub, send(l_terrainTiledLayer, jm_getWidth, []), send(l_displayInfo, jm_getLastWidth, [])), 1)),
            do(send(this, jm_move, [l_diffX, 0]))])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_scrollY, [l_anchor],
    [nop,
        local(l_terrainTiledLayer, send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(eq(l_anchor, sf('JcGraphics', 'TOP')), [
            do(send(fld(this, f_logUtil), jm_putF, ["Top", this, "scrollY"]))], [
            if(eq(l_anchor, sf('JcGraphics', 'BOTTOM')), [
            do(send(fld(this, f_logUtil), jm_putF, ["Bottom", this, "scrollY"])),
            local(l_diffY, bin(i, sub, send(l_terrainTiledLayer, jm_getHeight, []), send(l_displayInfo, jm_getLastHeight, []))),
            do(send(this, jm_move, [0, l_diffY]))], [
            if(eq(l_anchor, sf('JcGraphics', 'VCENTER')), [
            do(send(fld(this, f_logUtil), jm_putF, ["Center", this, "scrollY"])),
            local(l_diffY, bin(i, div, bin(i, sub, send(l_terrainTiledLayer, jm_getHeight, []), send(l_displayInfo, jm_getLastHeight, [])), 2)),
            do(send(this, jm_move, [0, l_diffY]))], [
            throw(new('JcException', ["No Such Anchor Supported"]))])])])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_up, [],
    [nop,
        local(l_y, bin(i, sub, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getYP, []), 10)),
        if(send(this, jm_keepOnMapMinY, [l_y]), [
            do(send(this, jm_move, [0, neg(i, 10)]))], [])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_down, [],
    [nop,
        local(l_y, bin(i, add, neg(i, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getYP, [])), 10)),
        if(send(this, jm_keepOnMapMaxY, [l_y]), [
            do(send(this, jm_move, [0, 10]))], [])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_right, [],
    [nop,
        local(l_x, bin(i, add, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getYP, []), 10)),
        if(send(this, jm_keepOnMapMinX, [l_x]), [
            do(send(this, jm_move, [10, 0]))], [])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_left, [],
    [nop,
        local(l_x, bin(i, sub, neg(i, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getYP, [])), 10)),
        if(send(this, jm_keepOnMapMaxX, [l_x]), [
            do(send(this, jm_move, [neg(i, 10), 0]))], [])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_initInputProcessors, [],
    [nop,
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'UP')), new('JcScrollMapUpGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'DOWN')), new('JcScrollMapDownGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM9')), new('JcScrollMapRightGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM7')), new('JcScrollMapLeftGameInputProcessor', [this])),
        do(scall('JcGameInputProcessorUtil', jm_init, [fld(this, f_inputProcessorArray)]))]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_processInputKey, [l_key],
    [nop,
        do(send(idx(fld(this, f_inputProcessorArray), l_key), jm_processEvent, [scall('JcAllBinaryGameLayerManager', jm_getNullInstance, []), sf('JcGameKeyEvent', 'NONE')]))]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_processInput, [l_layerManager],
    [nop,
        try([
            local(l_size, send(fld(this, f_inputList), jm_size, [])),
            local(l_key, 0),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_gameKeyEvent, send(fld(this, f_inputList), jm_get, [l_index])),
                set(l_key, send(l_gameKeyEvent, jm_getKey, [])),
                do(send(this, jm_processInputKey, [l_key]))]),
            if(fld(this, f_isSingleKeyProcessing), [
                do(send(this, jm_clear, []))], [
                do(send(this, jm_update, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_PROCESS_INPUT), l_e]))])], none)]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_getSpecialHeight, [],
    [nop,
        local(l_terrainTiledLayer, send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(cmp(gt, send(l_terrainTiledLayer, jm_getHeight, []), send(l_displayInfo, jm_getLastHeight, [])), [
            ret(bin(i, sub, send(l_terrainTiledLayer, jm_getHeight, []), send(l_displayInfo, jm_getLastHeight, [])))], [
            ret(bin(i, add, bin(i, sub, send(l_displayInfo, jm_getLastHeight, []), send(l_terrainTiledLayer, jm_getHeight, [])), send(l_terrainTiledLayer, jm_getCellHeight, [])))])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_getSpecialWidth, [],
    [nop,
        local(l_terrainTiledLayer, send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        if(cmp(gt, send(l_terrainTiledLayer, jm_getWidth, []), send(l_displayInfo, jm_getLastWidth, [])), [
            ret(bin(i, sub, send(l_terrainTiledLayer, jm_getWidth, []), send(l_displayInfo, jm_getLastWidth, [])))], [
            ret(bin(i, add, bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), send(l_terrainTiledLayer, jm_getWidth, [])), send(l_terrainTiledLayer, jm_getCellWidth, [])))])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_keepOnMapMaxY, [l_newY],
    [nop,
        local(l_y, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getYP, [])),
        if(cmp(gt, l_y, bin(i, add, fld(this, f_maxBottom), fld(this, f_border))), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_keepOnMapMinY, [l_newY],
    [nop,
        local(l_y, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getYP, [])),
        if(cmp(lt, l_y, neg(i, fld(this, f_border))), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_keepOnMapMaxX, [l_newX],
    [nop,
        local(l_x, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getXP, [])),
        if(cmp(lt, l_x, bin(i, sub, neg(i, fld(this, f_maxRight)), fld(this, f_border))), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcScrollMapPlayerGameInput', i, jm_keepOnMapMinX, [l_newX],
    [nop,
        local(l_x, send(send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, []), jm_getXP, [])),
        if(cmp(gt, l_x, fld(this, f_border)), [
            ret(false)], [
            ret(true)])]).

