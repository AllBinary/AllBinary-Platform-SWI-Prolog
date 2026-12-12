% Generated Code Do Not Modify

jclass('JcCollidableNeverCollideBehaviorFactory', 'JcCollidableBaseBehaviorFactory', [], [f_instance = null], ['instanceC' = null], 'org.allbinary.game.collision', class).

jmethod('JcCollidableNeverCollideBehaviorFactory', s, jclinit, [],
    [nop,
        do(scall('JcCollidableBaseBehaviorFactory', jclinit, [])),
        set(sf('JcCollidableNeverCollideBehaviorFactory', 'instanceC'), new('JcCollidableNeverCollideBehaviorFactory', []))]).

jmethod('JcCollidableNeverCollideBehaviorFactory', s, jnew, [],
    [ret(alloc('JcCollidableNeverCollideBehaviorFactory', jinit_JcCollidableNeverCollideBehaviorFactory, [], false))]).

jmethod('JcCollidableNeverCollideBehaviorFactory', i, jinit_JcCollidableNeverCollideBehaviorFactory, [],
    [do(nv(this, 'JcCollidableBaseBehaviorFactory', jinit_JcCollidableBaseBehaviorFactory, [])),
        set(fld(this, f_instance), new('JcCollidableNeverCollideBehavior', [false]))]).

    
jmethod('JcCollidableNeverCollideBehaviorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCollidableNeverCollideBehaviorFactory', 'instanceC'))]).

    
jmethod('JcCollidableNeverCollideBehaviorFactory', i, jm_createBehavior, [],
    [nop,
        ret(fld(this, f_instance))]).

