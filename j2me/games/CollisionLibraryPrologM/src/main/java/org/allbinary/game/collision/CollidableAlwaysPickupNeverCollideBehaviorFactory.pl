% Generated Code Do Not Modify

jclass('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', 'JcCollidableBaseBehaviorFactory', [], [f_instance = null], ['instanceC' = null], 'org.allbinary.game.collision', class).

jmethod('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', s, jclinit, [],
    [nop,
        do(scall('JcCollidableBaseBehaviorFactory', jclinit, [])),
        set(sf('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', 'instanceC'), new('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', []))]).

jmethod('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', s, jnew, [],
    [ret(alloc('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', jinit_JcCollidableAlwaysPickupNeverCollideBehaviorFactory, [], false))]).

jmethod('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', i, jinit_JcCollidableAlwaysPickupNeverCollideBehaviorFactory, [],
    [do(nv(this, 'JcCollidableBaseBehaviorFactory', jinit_JcCollidableBaseBehaviorFactory, [])),
        set(fld(this, f_instance), new('JcCollidableAlwaysPickupNeverCollideBehavior', []))]).

    
jmethod('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', 'instanceC'))]).

    
jmethod('JcCollidableAlwaysPickupNeverCollideBehaviorFactory', i, jm_createBehavior, [],
    [nop,
        ret(fld(this, f_instance))]).

