% Generated Code Do Not Modify

jclass('JcCollidableBaseBehaviorFactory', 'JObject', ['JcCollidableBaseBehaviorFactoryInterface'], [], [], 'org.allbinary.game.collision', class).

jmethod('JcCollidableBaseBehaviorFactory', s, jclinit, [],
    [nop]).

jmethod('JcCollidableBaseBehaviorFactory', s, jnew, [],
    [ret(alloc('JcCollidableBaseBehaviorFactory', jinit_JcCollidableBaseBehaviorFactory, [], false))]).

jmethod('JcCollidableBaseBehaviorFactory', i, jinit_JcCollidableBaseBehaviorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCollidableBaseBehaviorFactory', i, jm_createBehavior, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

