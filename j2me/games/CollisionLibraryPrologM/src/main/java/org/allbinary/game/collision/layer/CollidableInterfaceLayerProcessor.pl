% Generated Code Do Not Modify

jclass('JcCollidableInterfaceLayerProcessor', 'JcLayerProcessor', [], [], [], 'org.allbinary.game.collision.layer', class).

jmethod('JcCollidableInterfaceLayerProcessor', s, jclinit, [],
    [nop,
        do(scall('JcLayerProcessor', jclinit, []))]).

    
jmethod('JcCollidableInterfaceLayerProcessor', s, jnew, [],
    [ret(alloc('JcCollidableInterfaceLayerProcessor', jinit_JcCollidableInterfaceLayerProcessor, [], false))]).

jmethod('JcCollidableInterfaceLayerProcessor', i, jinit_JcCollidableInterfaceLayerProcessor, [],
    [nop,
        do(nv(this, 'JcLayerProcessor', jinit_JcLayerProcessor, [new('JcCollidableInterfaceLayerManager', [])]))]).

    
jmethod('JcCollidableInterfaceLayerProcessor', i, jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_processAt, [l_allBinaryLayerManager, l_layerInterface, l_index]))], []),
        local(l_collidableInterfaceCompositeInterface, l_layerInterface),
        if(send(send(l_collidableInterfaceCompositeInterface, jm_getCollidableInferface, []), jm_isCollidable, [l_collidableInterfaceCompositeInterface]), [
            do(send(scall('JcAllBinaryCollisionManager', jm_getInstance, []), jm_process, [send(this, jm_getLayerManager, []), l_collidableInterfaceCompositeInterface, l_index]))], [])]).

    
jmethod('JcCollidableInterfaceLayerProcessor', i, jm_isProcessorLayer, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerProcessor', jm_isProcessorLayer, [l_layerInterface]))], []),
        if(send(l_layerInterface, jm_implmentsCollidableInterface, []), [
            ret(true)], [
            ret(false)])]).

