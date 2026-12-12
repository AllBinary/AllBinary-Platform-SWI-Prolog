% Generated Code Do Not Modify

jclass('JcIconLayerFactory', 'JObject', [], [], [], 'org.allbinary.game.layer.pickup', class).

jmethod('JcIconLayerFactory', s, jclinit, [],
    [nop]).

jmethod('JcIconLayerFactory', s, jnew, [],
    [ret(alloc('JcIconLayerFactory', jinit_JcIconLayerFactory, [], false))]).

jmethod('JcIconLayerFactory', i, jinit_JcIconLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcIconLayerFactory', s, jm_getInstance, [l_animationInterface, l_width, l_height],
    [nop,
        ret(new('JcIconLayer', [l_animationInterface, l_width, l_height]))]).

