% Generated Code Do Not Modify

jclass('JcSourceCollisionHelper', 'JcCollisionHelper', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcSourceCollisionHelper', s, jclinit, [],
    [nop,
        do(scall('JcCollisionHelper', jclinit, []))]).

    
jmethod('JcSourceCollisionHelper', s, jnew, [l_layerInterface],
    [ret(alloc('JcSourceCollisionHelper', jinit_JcSourceCollisionHelper, [l_layerInterface], false))]).

jmethod('JcSourceCollisionHelper', i, jinit_JcSourceCollisionHelper, [l_layerInterface],
    [nop,
        do(nv(this, 'JcCollisionHelper', jinit_JcCollisionHelper, [l_layerInterface]))]).

    
jmethod('JcSourceCollisionHelper', i, jm_isCollidable, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollisionHelper', jm_isCollidable, [l_layerInterface]))], []),
        if(ne(fld(this, f_sourceLayerInterface), l_layerInterface), [
            ret(true)], []),
        ret(false)]).

