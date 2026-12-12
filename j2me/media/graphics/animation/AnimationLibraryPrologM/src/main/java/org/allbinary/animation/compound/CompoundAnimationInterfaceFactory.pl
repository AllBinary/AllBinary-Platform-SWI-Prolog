% Generated Code Do Not Modify

jclass('JcCompoundAnimationInterfaceFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_basicAnimationInterfaceFactoryInterfaceArrayP = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation.compound', class).

jmethod('JcCompoundAnimationInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCompoundAnimationInterfaceFactory', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [ret(alloc('JcCompoundAnimationInterfaceFactory', jinit_JcCompoundAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory], false))]).

jmethod('JcCompoundAnimationInterfaceFactory', i, jinit_JcCompoundAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicAnimationInterfaceFactoryInterfaceArrayP), l_basicAnimationInterfaceFactoryInterfaceArray),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory)]).

    
jmethod('JcCompoundAnimationInterfaceFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_size, alen(fld(this, f_basicAnimationInterfaceFactoryInterfaceArrayP))),
        local(l_animationInterfaceArray, send(this, jm_createArray, [l_size])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_animationInterfaceArray, l_index), send(idx(fld(this, f_basicAnimationInterfaceFactoryInterfaceArrayP), l_index), jm_getInstance, [l_instanceId]))]),
        ret(send(this, jm_createAnimation, [l_animationInterfaceArray]))]).

    
jmethod('JcCompoundAnimationInterfaceFactory', i, jm_createArray, [l_size],
    [nop,
        ret(fld(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), f_EMPTY_ARRAY))]).

    
jmethod('JcCompoundAnimationInterfaceFactory', i, jm_createAnimation, [l_animationInterfaceArray],
    [nop,
        ret(send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))]).

    
jmethod('JcCompoundAnimationInterfaceFactory', i, jm_getBasicAnimationInterfaceFactoryInterfaceArray, [],
    [nop,
        ret(fld(this, f_basicAnimationInterfaceFactoryInterfaceArrayP))]).

    
jmethod('JcCompoundAnimationInterfaceFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop,
        local(l_size, alen(fld(this, f_basicAnimationInterfaceFactoryInterfaceArrayP))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(idx(fld(this, f_basicAnimationInterfaceFactoryInterfaceArrayP), l_index), jm_setInitialScale, [l_scaleProperties]))])]).

