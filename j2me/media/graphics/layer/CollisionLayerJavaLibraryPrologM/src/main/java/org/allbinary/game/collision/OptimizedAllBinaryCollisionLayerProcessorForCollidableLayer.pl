% Generated Code Do Not Modify

jclass('JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', 'JcLayerProcessor', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', s, jnew, [],
    [ret(alloc('JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', jinit_JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, [], false))]).

jmethod('JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', i, jinit_JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcOptimizedAllBinaryCollisionLayerManager', [])]))]).

    
jmethod('JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_startIndex],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_startIndex]))], []),
        local(l_collidableInterfaceCompositeInterface, l_layerInterface),
        local(l_collidableBase, send(l_collidableInterfaceCompositeInterface, jm_getCollidableInferface, [])),
        if(send(l_collidableBase, jm_isCollidable, [l_collidableInterfaceCompositeInterface]), [
            local(l_layerManager, send(this, jm_getLayerManager, [])),
            local(l_size, send(l_layerManager, jm_getSize, [])),
            local(l_collidableInterfaceCompositeInterface2, null),
            local(l_collidableBase2, null),
            for([local(l_index, bin(i, add, l_startIndex, 1))], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_collidableInterfaceCompositeInterface2, send(l_layerManager, jm_getLayerAt, [l_index])),
                set(l_collidableBase2, send(l_collidableInterfaceCompositeInterface2, jm_getCollidableInferface, [])),
                if(and(send(l_collidableBase2, jm_isCollidable, [l_collidableInterfaceCompositeInterface]), send(l_collidableBase, jm_isCollision, [l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2])), [
                    do(send(l_collidableBase, jm_collide, [l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2])),
                    do(send(l_collidableBase2, jm_collide, [l_collidableInterfaceCompositeInterface2, l_collidableInterfaceCompositeInterface]))], [])])], [])]).

    
jmethod('JcOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_isProcessorLayer, [l_layerInterface]))], []),
        if(send(l_layerInterface, jm_implmentsCollidableInterface, []), [
            ret(true)], [
            ret(false)])]).

