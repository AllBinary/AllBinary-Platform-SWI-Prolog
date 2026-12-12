% Generated Code Do Not Modify

jclass('JcABToGBUtil', 'JObject', [], [f_abCanvas = null, f_allBinaryGameLayerManager = null], ['instance' = null], 'org.allbinary.game.canvas', class).

jmethod('JcABToGBUtil', s, jclinit, [],
    [nop,
        set(sf('JcABToGBUtil', 'instance'), new('JcABToGBUtil', []))]).

jmethod('JcABToGBUtil', s, jnew, [],
    [ret(alloc('JcABToGBUtil', jinit_JcABToGBUtil, [], false))]).

jmethod('JcABToGBUtil', i, jinit_JcABToGBUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_abCanvas), sf('JcNullCanvas', 'NULL_CANVAS')),
        set(fld(this, f_allBinaryGameLayerManager), scall('JcAllBinaryGameLayerManager', jm_getNullInstance, []))]).

    
jmethod('JcABToGBUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcABToGBUtil', 'instance'))]).

