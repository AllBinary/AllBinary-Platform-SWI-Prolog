% Generated Code Do Not Modify

jclass('JcTiledLayerUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcTiledLayerUtil', s, jclinit, [],
    [nop,
        set(sf('JcTiledLayerUtil', 'instance'), new('JcTiledLayerUtil', []))]).

jmethod('JcTiledLayerUtil', s, jnew, [],
    [ret(alloc('JcTiledLayerUtil', jinit_JcTiledLayerUtil, [], false))]).

jmethod('JcTiledLayerUtil', i, jinit_JcTiledLayerUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTiledLayerUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTiledLayerUtil', 'instance'))]).

    
jmethod('JcTiledLayerUtil', i, jm_keepOnBorderdMapX, [l_terrainTiledLayer, l_x, l_width, l_mapBorderBufferWidth],
    [nop,
        local(l_newX, l_x),
        local(l_maxRight, bin(i, sub, bin(i, sub, send(l_terrainTiledLayer, jm_getWidth, []), l_width), l_mapBorderBufferWidth)),
        if(cmp(gt, bin(i, add, l_x, l_width), l_maxRight), [
            set(l_newX, l_maxRight)], []),
        if(cmp(lt, l_x, l_mapBorderBufferWidth), [
            set(l_newX, l_mapBorderBufferWidth)], []),
        ret(l_newX)]).

    
jmethod('JcTiledLayerUtil', i, jm_keepOnBorderdMapY, [l_terrainTiledLayer, l_y, l_height, l_mapBorderBufferHeight],
    [nop,
        local(l_newY, l_y),
        local(l_maxBottom, bin(i, sub, bin(i, sub, send(l_terrainTiledLayer, jm_getHeight, []), l_height), l_mapBorderBufferHeight)),
        if(cmp(gt, bin(i, add, l_y, l_height), l_maxBottom), [
            set(l_newY, l_maxBottom)], []),
        if(cmp(lt, l_y, l_mapBorderBufferHeight), [
            set(l_newY, l_mapBorderBufferHeight)], []),
        ret(l_newY)]).

    
jmethod('JcTiledLayerUtil', i, jm_keepOnMapX, [l_terrainTiledLayer, l_x, l_width],
    [nop,
        local(l_newX, l_x),
        local(l_maxRight, bin(i, sub, send(l_terrainTiledLayer, jm_getWidth, []), l_width)),
        if(cmp(ge, l_x, l_maxRight), [
            set(l_newX, l_maxRight)], []),
        if(cmp(lt, l_x, 0), [
            set(l_newX, 0)], []),
        ret(l_newX)]).

    
jmethod('JcTiledLayerUtil', i, jm_keepOnMapY, [l_terrainTiledLayer, l_y, l_height],
    [nop,
        local(l_newY, l_y),
        local(l_maxBottom, bin(i, sub, send(l_terrainTiledLayer, jm_getHeight, []), l_height)),
        if(cmp(ge, l_y, l_maxBottom), [
            set(l_newY, l_maxBottom)], []),
        if(cmp(lt, l_y, 0), [
            set(l_newY, 0)], []),
        ret(l_newY)]).

