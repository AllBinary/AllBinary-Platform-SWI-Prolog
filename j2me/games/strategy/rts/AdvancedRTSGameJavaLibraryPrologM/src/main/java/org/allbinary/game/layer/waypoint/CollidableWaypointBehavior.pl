% Generated Code Do Not Modify

jclass('JcCollidableWaypointBehavior', 'JcCollidableRTSBehavior', [], [], [], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcCollidableWaypointBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableRTSBehavior', jclinit, []))]).

    
jmethod('JcCollidableWaypointBehavior', s, jnew, [l_collidable],
    [ret(alloc('JcCollidableWaypointBehavior', jinit_JcCollidableWaypointBehavior, [l_collidable], false))]).

jmethod('JcCollidableWaypointBehavior', i, jinit_JcCollidableWaypointBehavior, [l_collidable],
    [nop,
        do(nv(this, 'JcCollidableRTSBehavior', jinit_JcCollidableRTSBehavior, [l_collidable]))]).

    
jmethod('JcCollidableWaypointBehavior', i, jm_isCollision, [l_ownerLayer, l_collisionLayer],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collisionLayer, null), not(inst(l_collisionLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableRTSBehavior', jm_isCollision, [l_ownerLayer, l_collisionLayer]))], []),
        ret(false)]).

    
jmethod('JcCollidableWaypointBehavior', i, jm_collide, [l_ownerLayer, l_collisionLayer],
    [nop,
        if(any([and(ne(l_ownerLayer, null), not(inst(l_ownerLayer, 'JcCollidableCompositeLayer'))), and(ne(l_collisionLayer, null), not(inst(l_collisionLayer, 'JcCollidableCompositeLayer')))]), [ret(sup(this, 'JcCollidableRTSBehavior', jm_collide, [l_ownerLayer, l_collisionLayer]))], [])]).

    
jmethod('JcCollidableWaypointBehavior', i, jm_isCollisionInterface, [l_ownerLayer, l_collidableInterface],
    [nop,
        ret(false)]).

    
jmethod('JcCollidableWaypointBehavior', i, jm_collideInterface, [l_ownerLayer, l_collidableInterface],
    [nop]).

