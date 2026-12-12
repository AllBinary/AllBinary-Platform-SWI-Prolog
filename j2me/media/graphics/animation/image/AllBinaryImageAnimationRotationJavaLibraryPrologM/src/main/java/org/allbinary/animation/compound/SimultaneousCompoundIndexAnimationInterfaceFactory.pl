% Generated Code Do Not Modify

jclass('JcSimultaneousCompoundIndexAnimationInterfaceFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_basicAnimationInterfaceFactoryInterfaceArray = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation.compound', class).

jmethod('JcSimultaneousCompoundIndexAnimationInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcSimultaneousCompoundIndexAnimationInterfaceFactory', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [ret(alloc('JcSimultaneousCompoundIndexAnimationInterfaceFactory', jinit_JcSimultaneousCompoundIndexAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory], false))]).

jmethod('JcSimultaneousCompoundIndexAnimationInterfaceFactory', i, jinit_JcSimultaneousCompoundIndexAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicAnimationInterfaceFactoryInterfaceArray), l_basicAnimationInterfaceFactoryInterfaceArray),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory)]).

    
jmethod('JcSimultaneousCompoundIndexAnimationInterfaceFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_size, alen(fld(this, f_basicAnimationInterfaceFactoryInterfaceArray))),
        local(l_animationInterfaceArray, newarr([l_size], null)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_animationInterfaceArray, l_index), send(idx(fld(this, f_basicAnimationInterfaceFactoryInterfaceArray), l_index), jm_getInstance, [l_instanceId]))]),
        ret(send(this, jm_getOrCreate, [l_animationInterfaceArray]))]).

    
jmethod('JcSimultaneousCompoundIndexAnimationInterfaceFactory', i, jm_getOrCreate, [l_animationInterfaceArray],
    [nop,
        ret(new('JcSimultaneousCompoundIndexAnimation', [l_animationInterfaceArray, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcSimultaneousCompoundIndexAnimationInterfaceFactory', i, jm_getBasicAnimationInterfaceFactoryInterfaceArray, [],
    [nop,
        ret(fld(this, f_basicAnimationInterfaceFactoryInterfaceArray))]).

    
jmethod('JcSimultaneousCompoundIndexAnimationInterfaceFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

