% Generated Code Do Not Modify

jclass('JcLineAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_basicColor = null], [], 'org.allbinary.animation.vector', class).

jmethod('JcLineAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcLineAnimationFactory', s, jnew, [l_basicColor],
    [ret(alloc('JcLineAnimationFactory', jinit_JcLineAnimationFactory, [l_basicColor], false))]).

jmethod('JcLineAnimationFactory', i, jinit_JcLineAnimationFactory, [l_basicColor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcLineAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(new('JcLineAnimation', [fld(this, f_basicColor)]))]).

    
jmethod('JcLineAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

