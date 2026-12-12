% Generated Code Do Not Modify

jclass('JcGeologicalResourceInfoHudPaintableSingleton', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcGeologicalResourceInfoHudPaintableSingleton', s, jclinit, [],
    [nop,
        set(sf('JcGeologicalResourceInfoHudPaintableSingleton', 'instance'), new('JcGeologicalResourceInfoHudPaintable', []))]).

jmethod('JcGeologicalResourceInfoHudPaintableSingleton', s, jnew, [],
    [ret(alloc('JcGeologicalResourceInfoHudPaintableSingleton', jinit_JcGeologicalResourceInfoHudPaintableSingleton, [], false))]).

jmethod('JcGeologicalResourceInfoHudPaintableSingleton', i, jinit_JcGeologicalResourceInfoHudPaintableSingleton, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGeologicalResourceInfoHudPaintableSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGeologicalResourceInfoHudPaintableSingleton', 'instance'))]).

