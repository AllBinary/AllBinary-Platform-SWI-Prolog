% Generated Code Do Not Modify

jclass('JcOnDemandResourcesFactory', 'JObject', [], [], [], 'org.allbinary.game.layer.resources', class).

jmethod('JcOnDemandResourcesFactory', s, jclinit, [],
    [nop]).

jmethod('JcOnDemandResourcesFactory', s, jnew, [],
    [ret(alloc('JcOnDemandResourcesFactory', jinit_JcOnDemandResourcesFactory, [], false))]).

jmethod('JcOnDemandResourcesFactory', i, jinit_JcOnDemandResourcesFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOnDemandResourcesFactory', i, jm_size, [],
    [nop,
        ret(0)]).

    
jmethod('JcOnDemandResourcesFactory', i, jm_remove, [l_layerId],
    [nop,
        ret(sf('JcOnDemandResources', 'NULL_ON_DEMAND_RESOURCES'))]).

