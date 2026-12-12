% Generated Code Do Not Modify

jclass('JcOnDemandResources', 'JObject', [], [f_logUtil = null], ['NULL_ON_DEMAND_RESOURCES' = null], 'org.allbinary.game.layer.resources', class).

jmethod('JcOnDemandResources', s, jclinit, [],
    [nop,
        set(sf('JcOnDemandResources', 'NULL_ON_DEMAND_RESOURCES'), new('JcOnDemandResources', []))]).

    
jmethod('JcOnDemandResources', s, jnew, [],
    [ret(alloc('JcOnDemandResources', jinit_JcOnDemandResources, [], false))]).

jmethod('JcOnDemandResources', i, jinit_JcOnDemandResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcOnDemandResources', i, jm_waitFor, [],
    [nop]).

    
jmethod('JcOnDemandResources', i, jm_init, [],
    [nop]).

    
jmethod('JcOnDemandResources', i, jm_initAt, [l_imageCache, l_resourceAnimationInterfaceFactoryInterfaceFactory, l_portion, l_loadingString, l_index],
    [nop,
        ret(0)]).

