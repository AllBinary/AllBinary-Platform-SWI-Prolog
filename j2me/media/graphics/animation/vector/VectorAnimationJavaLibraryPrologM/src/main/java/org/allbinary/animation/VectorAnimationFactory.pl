% Generated Code Do Not Modify

jclass('JcVectorAnimationFactory', 'JObject', ['JcVectorAnimationFactoryInterface'], [], [], 'org.allbinary.animation', class).

jmethod('JcVectorAnimationFactory', s, jclinit, [],
    [nop]).

jmethod('JcVectorAnimationFactory', s, jnew, [],
    [ret(alloc('JcVectorAnimationFactory', jinit_JcVectorAnimationFactory, [], false))]).

jmethod('JcVectorAnimationFactory', i, jinit_JcVectorAnimationFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcVectorAnimationFactory', i, jm_getInstance, [l_points, l_basicColor],
    [nop,
        ret(new('JcVectorAnimation', [l_points, l_basicColor, scall('JcAnimationBehavior', jm_getInstance, [])]))]).

