% Generated Code Do Not Modify

jclass('JcCollidableNeverCollideBehavior', 'JcCollidableBaseBehavior', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcCollidableNeverCollideBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableBaseBehavior', jclinit, []))]).

    
jmethod('JcCollidableNeverCollideBehavior', s, jnew, [l_isCollidable],
    [ret(alloc('JcCollidableNeverCollideBehavior', jinit_JcCollidableNeverCollideBehavior, [l_isCollidable], false))]).

jmethod('JcCollidableNeverCollideBehavior', i, jinit_JcCollidableNeverCollideBehavior, [l_isCollidable],
    [nop,
        do(nv(this, 'JcCollidableBaseBehavior', jinit_JcCollidableBaseBehavior, [l_isCollidable]))]).

    
jmethod('JcCollidableNeverCollideBehavior', i, jm_isCollision, [l_ownerLayer, l_allbinaryCollidableLayer],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_allbinaryCollidableLayer, null), not(inst(l_allbinaryCollidableLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_isCollision, [l_ownerLayer, l_allbinaryCollidableLayer]))], []),
        ret(false)]).

    
jmethod('JcCollidableNeverCollideBehavior', i, jm_collide, [l_ownerLayer, l_allbinaryCollidableLayer],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_allbinaryCollidableLayer, null), not(inst(l_allbinaryCollidableLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_collide, [l_ownerLayer, l_allbinaryCollidableLayer]))], [])]).

    
jmethod('JcCollidableNeverCollideBehavior', i, jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_collideInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], [])]).

    
jmethod('JcCollidableNeverCollideBehavior', i, jm_isCollisionInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableBaseBehavior', jm_isCollisionInterface, [l_ownerLayer, l_collidableInterfaceCompositeInterface]))], []),
        ret(false)]).

