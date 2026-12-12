% Generated Code Do Not Modify

jclass('JcStaticTileLayerViewPositionFactory', 'JObject', ['JcViewPositionFactoryInterface'], [], [], 'org.allbinary.game.view', class).

jmethod('JcStaticTileLayerViewPositionFactory', s, jclinit, [],
    [nop]).

jmethod('JcStaticTileLayerViewPositionFactory', s, jnew, [],
    [ret(alloc('JcStaticTileLayerViewPositionFactory', jinit_JcStaticTileLayerViewPositionFactory, [], false))]).

jmethod('JcStaticTileLayerViewPositionFactory', i, jinit_JcStaticTileLayerViewPositionFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStaticTileLayerViewPositionFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcStaticTileLayerIntoPositionViewPosition', []))]).

