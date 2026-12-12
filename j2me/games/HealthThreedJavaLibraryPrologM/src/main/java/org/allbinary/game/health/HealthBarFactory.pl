% Generated Code Do Not Modify

jclass('JcHealthBarFactory', 'JObject', [], [], [], 'org.allbinary.game.health', class).

jmethod('JcHealthBarFactory', s, jclinit, [],
    [nop]).

jmethod('JcHealthBarFactory', s, jnew, [],
    [ret(alloc('JcHealthBarFactory', jinit_JcHealthBarFactory, [], false))]).

jmethod('JcHealthBarFactory', i, jinit_JcHealthBarFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHealthBarFactory', i, jm_getInstance, [l_layerInterface, l_healthInterface, l_location, l_direction],
    [nop,
        if(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), [
            local(l_featuredAnimationInterfaceFactoryInterfaceFactory, scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, [])),
            local(l_healthBarAnimationInterfaceFactory, send(l_featuredAnimationInterfaceFactoryInterfaceFactory, jm_get, [sf('JcHealth', 'NAME')])),
            ret(new('JcHealthBar', [l_layerInterface, l_healthInterface, send(l_healthBarAnimationInterfaceFactory, jm_getInstanceByLocation, [l_layerInterface, l_location]), l_direction]))], [
            ret(new('JcHealthBar', [l_layerInterface, l_healthInterface, new('JcHealthBarTwodAnimation', [l_layerInterface, l_location]), l_direction]))])]).

