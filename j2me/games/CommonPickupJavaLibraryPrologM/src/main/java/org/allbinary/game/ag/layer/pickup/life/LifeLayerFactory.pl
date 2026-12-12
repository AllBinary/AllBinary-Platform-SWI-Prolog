% Generated Code Do Not Modify

jclass('JcLifeLayerFactory', 'JObject', ['JcAllBinaryLayerFactoryInterface'], [], [], 'org.allbinary.game.ag.layer.pickup.life', class).

jmethod('JcLifeLayerFactory', s, jclinit, [],
    [nop]).

jmethod('JcLifeLayerFactory', s, jnew, [],
    [ret(alloc('JcLifeLayerFactory', jinit_JcLifeLayerFactory, [], false))]).

jmethod('JcLifeLayerFactory', i, jinit_JcLifeLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLifeLayerFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcLifeLayer', []))]).

