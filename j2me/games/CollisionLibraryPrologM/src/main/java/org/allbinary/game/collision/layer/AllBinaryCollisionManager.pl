% Generated Code Do Not Modify

jclass('JcAllBinaryCollisionManager', 'JObject', [], [], ['allBinaryCollisionManager' = null], 'org.allbinary.game.collision.layer', class).

jmethod('JcAllBinaryCollisionManager', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryCollisionManager', 'allBinaryCollisionManager'), new('JcAllBinaryCollisionManager', []))]).

    
jmethod('JcAllBinaryCollisionManager', s, jnew, [],
    [ret(alloc('JcAllBinaryCollisionManager', jinit_JcAllBinaryCollisionManager, [], false))]).

jmethod('JcAllBinaryCollisionManager', i, jinit_JcAllBinaryCollisionManager, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAllBinaryCollisionManager', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAllBinaryCollisionManager', 'allBinaryCollisionManager'))]).

    
jmethod('JcAllBinaryCollisionManager', i, jm_process, [l_layerManager, l_collidableInterfaceCompositeInterface, l_startIndex],
    [nop,
        local(l_size, send(l_layerManager, jm_getSize, [])),
        for([local(l_index, bin(i, add, l_startIndex, 1))], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_collidableInterfaceCompositeInterface2, send(l_layerManager, jm_getLayerAt, [l_index])),
            do(send(this, jm_collide, [l_layerManager, l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2]))])]).

    
jmethod('JcAllBinaryCollisionManager', i, jm_collide, [l_layerManager, l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2],
    [nop,
        local(l_collidableBase2, send(l_collidableInterfaceCompositeInterface2, jm_getCollidableInferface, [])),
        local(l_collidableBase, send(l_collidableInterfaceCompositeInterface, jm_getCollidableInferface, [])),
        if(send(l_collidableBase2, jm_isCollidable, [l_collidableInterfaceCompositeInterface]), [
            if(send(l_collidableBase, jm_isCollisionInterface, [l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2]), [
                do(send(l_collidableBase, jm_collideInterface, [l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2])),
                do(send(l_collidableBase2, jm_collideInterface, [l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface]))], [])], [])]).

