% Generated Code Do Not Modify

jclass('JcHealLayerFactory', 'JObject', ['JcAllBinaryLayerFactoryInterface'], [], [], 'org.allbinary.game.ag.layer.pickup.health', class).

jmethod('JcHealLayerFactory', s, jclinit, [],
    [nop]).

jmethod('JcHealLayerFactory', s, jnew, [],
    [ret(alloc('JcHealLayerFactory', jinit_JcHealLayerFactory, [], false))]).

jmethod('JcHealLayerFactory', i, jinit_JcHealLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHealLayerFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcHealLayer', []))]).

