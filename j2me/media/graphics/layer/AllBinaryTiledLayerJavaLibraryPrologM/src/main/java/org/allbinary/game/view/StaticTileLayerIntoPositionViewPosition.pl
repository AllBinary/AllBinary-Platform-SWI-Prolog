% Generated Code Do Not Modify

jclass('JcStaticTileLayerIntoPositionViewPosition', 'JcViewPosition', [], [], ['tiledLayer' = null, 'layer' = null], 'org.allbinary.game.view', class).

jmethod('JcStaticTileLayerIntoPositionViewPosition', s, jclinit, [],
    [nop,
        do(scall('JcViewPosition', jclinit, [])),
        set(sf('JcStaticTileLayerIntoPositionViewPosition', 'tiledLayer'), scall('JcNullLayer', jm_getInstance, [])),
        set(sf('JcStaticTileLayerIntoPositionViewPosition', 'layer'), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'))]).

    
jmethod('JcStaticTileLayerIntoPositionViewPosition', s, jnew, [],
    [ret(alloc('JcStaticTileLayerIntoPositionViewPosition', jinit_JcStaticTileLayerIntoPositionViewPosition, [], false))]).

jmethod('JcStaticTileLayerIntoPositionViewPosition', i, jinit_JcStaticTileLayerIntoPositionViewPosition, [],
    [nop,
        do(nv(this, 'JcViewPosition', jinit_JcViewPosition, [0, 0, 0]))]).

    
jmethod('JcStaticTileLayerIntoPositionViewPosition', i, jm_getX, [],
    [nop,
        ret(bin(i, sub, sup(this, 'JcViewPosition', jm_getX, []), send(sf('JcStaticTileLayerIntoPositionViewPosition', 'tiledLayer'), jm_getXP, [])))]).

    
jmethod('JcStaticTileLayerIntoPositionViewPosition', i, jm_getY, [],
    [nop,
        ret(bin(i, sub, sup(this, 'JcViewPosition', jm_getY, []), send(sf('JcStaticTileLayerIntoPositionViewPosition', 'tiledLayer'), jm_getYP, [])))]).

    
jmethod('JcStaticTileLayerIntoPositionViewPosition', i, jm_getZ, [],
    [nop,
        ret(bin(i, sub, sup(this, 'JcViewPosition', jm_getZ, []), send(sf('JcStaticTileLayerIntoPositionViewPosition', 'tiledLayer'), jm_getZP, [])))]).

    
jmethod('JcStaticTileLayerIntoPositionViewPosition', s, jm_setTiledLayer, [l_tiledLayer],
    [nop,
        set(sf('JcStaticTileLayerIntoPositionViewPosition', 'tiledLayer'), l_tiledLayer)]).

