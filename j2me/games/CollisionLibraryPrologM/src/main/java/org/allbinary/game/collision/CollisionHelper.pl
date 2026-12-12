% Generated Code Do Not Modify

jclass('JcCollisionHelper', 'JObject', [], [f_sourceLayerInterface = null], [], 'org.allbinary.game.collision', class).

jmethod('JcCollisionHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcCollisionHelper', s, jnew, [l_sourceLayerInterface],
    [ret(alloc('JcCollisionHelper', jinit_JcCollisionHelper, [l_sourceLayerInterface], false))]).

jmethod('JcCollisionHelper', i, jinit_JcCollisionHelper, [l_sourceLayerInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_sourceLayerInterface), l_sourceLayerInterface)]).

    
jmethod('JcCollisionHelper', i, jm_isCollidable, [l_layerInterface],
    [nop,
        ret(true)]).

    
jmethod('JcCollisionHelper', i, jm_getOwnerLayerInterface, [],
    [nop,
        ret(fld(this, f_sourceLayerInterface))]).

    
jmethod('JcCollisionHelper', i, jm_setOwnerLayerInterface, [l_sourceLayerInterface],
    [nop,
        set(fld(this, f_sourceLayerInterface), l_sourceLayerInterface)]).

