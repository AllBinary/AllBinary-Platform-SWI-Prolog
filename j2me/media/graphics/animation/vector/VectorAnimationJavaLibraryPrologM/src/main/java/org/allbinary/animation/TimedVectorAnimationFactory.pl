% Generated Code Do Not Modify

jclass('JcTimedVectorAnimationFactory', 'JObject', ['JcVectorAnimationFactoryInterface'], [], [], 'org.allbinary.animation', class).

jmethod('JcTimedVectorAnimationFactory', s, jclinit, [],
    [nop]).

jmethod('JcTimedVectorAnimationFactory', s, jnew, [],
    [ret(alloc('JcTimedVectorAnimationFactory', jinit_JcTimedVectorAnimationFactory, [], false))]).

jmethod('JcTimedVectorAnimationFactory', i, jinit_JcTimedVectorAnimationFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTimedVectorAnimationFactory', i, jm_getInstance, [l_points, l_basicColor],
    [nop,
        ret(new('JcTimedVectorAnimation', [l_points, l_basicColor, scall('JcAnimationBehavior', jm_getInstance, [])]))]).

