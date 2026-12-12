% Generated Code Do Not Modify

jclass('JcTileLayerPositionIntoViewPosition', 'JcViewPosition', [], [f_tiledLayer = null], [], 'org.allbinary.game.view', class).

jmethod('JcTileLayerPositionIntoViewPosition', s, jclinit, [],
    [nop,
        do(scall('JcViewPosition', jclinit, []))]).

    
jmethod('JcTileLayerPositionIntoViewPosition', s, jnew, [],
    [ret(alloc('JcTileLayerPositionIntoViewPosition', jinit_JcTileLayerPositionIntoViewPosition, [], false))]).

jmethod('JcTileLayerPositionIntoViewPosition', i, jinit_JcTileLayerPositionIntoViewPosition, [],
    [nop,
        do(nv(this, 'JcViewPosition', jinit_JcViewPosition, [0, 0, 0])),
        set(fld(this, f_tiledLayer), scall('JcNullLayer', jm_getInstance, []))]).

    
jmethod('JcTileLayerPositionIntoViewPosition', i, jm_getX, [],
    [nop,
        ret(bin(i, sub, sup(this, 'JcViewPosition', jm_getX, []), send(fld(this, f_tiledLayer), jm_getXP, [])))]).

    
jmethod('JcTileLayerPositionIntoViewPosition', i, jm_getY, [],
    [nop,
        ret(bin(i, sub, sup(this, 'JcViewPosition', jm_getY, []), send(fld(this, f_tiledLayer), jm_getYP, [])))]).

    
jmethod('JcTileLayerPositionIntoViewPosition', i, jm_getZ, [],
    [nop,
        ret(bin(i, sub, sup(this, 'JcViewPosition', jm_getZ, []), send(fld(this, f_tiledLayer), jm_getZP, [])))]).

    
jmethod('JcTileLayerPositionIntoViewPosition', i, jm_setTiledLayer, [l_tiledLayer],
    [nop,
        set(fld(this, f_tiledLayer), l_tiledLayer)]).

