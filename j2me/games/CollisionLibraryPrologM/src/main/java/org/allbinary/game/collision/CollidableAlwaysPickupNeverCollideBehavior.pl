% Generated Code Do Not Modify

jclass('JcCollidableAlwaysPickupNeverCollideBehavior', 'JcCollidableNeverCollideBehavior', [], [], [], 'org.allbinary.game.collision', class).

jmethod('JcCollidableAlwaysPickupNeverCollideBehavior', s, jclinit, [],
    [nop,
        do(scall('JcCollidableNeverCollideBehavior', jclinit, []))]).

    
jmethod('JcCollidableAlwaysPickupNeverCollideBehavior', s, jnew, [],
    [ret(alloc('JcCollidableAlwaysPickupNeverCollideBehavior', jinit_JcCollidableAlwaysPickupNeverCollideBehavior, [], false))]).

jmethod('JcCollidableAlwaysPickupNeverCollideBehavior', i, jinit_JcCollidableAlwaysPickupNeverCollideBehavior, [],
    [nop,
        do(nv(this, 'JcCollidableNeverCollideBehavior', jinit_JcCollidableNeverCollideBehavior, [true]))]).

    
jmethod('JcCollidableAlwaysPickupNeverCollideBehavior', i, jm_getCollisionTypeWith, [l_layerInterface],
    [nop,
        ret(fld(scall('JcCollisionTypeFactory', jm_getInstance, []), f_PICKUP))]).

