% Generated Code Do Not Modify

jclass('JcLayerPlacementType', 'JObject', [], [f_type = 0], [], 'org.allbinary.game.layer', class).

jmethod('JcLayerPlacementType', s, jclinit, [],
    [nop]).

    
jmethod('JcLayerPlacementType', s, jnew, [l_type],
    [ret(alloc('JcLayerPlacementType', jinit_JcLayerPlacementType, [l_type], false))]).

jmethod('JcLayerPlacementType', i, jinit_JcLayerPlacementType, [l_type],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_type), l_type)]).

    
jmethod('JcLayerPlacementType', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcLayerPlacementType', i, jm_setType, [l_type],
    [nop,
        set(fld(this, f_type), l_type)]).

