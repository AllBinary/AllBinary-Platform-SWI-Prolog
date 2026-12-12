% Generated Code Do Not Modify

jclass('JcDecalAnimationInterfaceFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer.unit', class).

jmethod('JcDecalAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcDecalAnimationInterfaceFactory', 'instance'), new('JcDecalAnimationInterfaceFactory', []))]).

jmethod('JcDecalAnimationInterfaceFactory', s, jnew, [],
    [ret(alloc('JcDecalAnimationInterfaceFactory', jinit_JcDecalAnimationInterfaceFactory, [], false))]).

jmethod('JcDecalAnimationInterfaceFactory', i, jinit_JcDecalAnimationInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDecalAnimationInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDecalAnimationInterfaceFactory', 'instance'))]).

    
jmethod('JcDecalAnimationInterfaceFactory', i, jm_getAnimationFactory, [l_basicGameResources, l_basicColor],
    [nop,
        local(l_animationInterfaceFactoryInterface, null),
        if(eq(l_basicColor, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED)), [
            set(l_animationInterfaceFactoryInterface, send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(l_basicGameResources, f_RESOURCE)]))], [
            set(l_animationInterfaceFactoryInterface, scall('JcNullRotationAnimationFactory', jm_getFactoryInstance, []))]),
        ret(l_animationInterfaceFactoryInterface)]).

