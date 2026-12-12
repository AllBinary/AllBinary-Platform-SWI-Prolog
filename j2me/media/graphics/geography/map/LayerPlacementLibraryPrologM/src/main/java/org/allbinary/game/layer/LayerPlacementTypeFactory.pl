% Generated Code Do Not Modify

jclass('JcLayerPlacementTypeFactory', 'JObject', [], [f_MAP = null, f_LEFT = null, f_DOWN = null, f_UP = null, f_RIGHT = null], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcLayerPlacementTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcLayerPlacementTypeFactory', 'instance'), new('JcLayerPlacementTypeFactory', []))]).

jmethod('JcLayerPlacementTypeFactory', s, jnew, [],
    [ret(alloc('JcLayerPlacementTypeFactory', jinit_JcLayerPlacementTypeFactory, [], false))]).

jmethod('JcLayerPlacementTypeFactory', i, jinit_JcLayerPlacementTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAP), new('JcLayerPlacementType', [sf('JcInteger', 'MAX_VALUE')])),
        set(fld(this, f_LEFT), new('JcLayerPlacementType', [send(fld(scall('JcDirectionFactory', jm_getInstance, []), f_LEFT), jm_getValue, [])])),
        set(fld(this, f_DOWN), new('JcLayerPlacementType', [send(fld(scall('JcDirectionFactory', jm_getInstance, []), f_DOWN), jm_getValue, [])])),
        set(fld(this, f_UP), new('JcLayerPlacementType', [send(fld(scall('JcDirectionFactory', jm_getInstance, []), f_UP), jm_getValue, [])])),
        set(fld(this, f_RIGHT), new('JcLayerPlacementType', [send(fld(scall('JcDirectionFactory', jm_getInstance, []), f_RIGHT), jm_getValue, [])]))]).

    
jmethod('JcLayerPlacementTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerPlacementTypeFactory', 'instance'))]).

