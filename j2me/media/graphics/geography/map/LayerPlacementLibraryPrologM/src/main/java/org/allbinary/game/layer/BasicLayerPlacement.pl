% Generated Code Do Not Modify

jclass('JcBasicLayerPlacement', 'JObject', [], [f_layerType = null, f_width = 0, f_height = 0], [], 'org.allbinary.game.layer', class).

jmethod('JcBasicLayerPlacement', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicLayerPlacement', s, jnew, [l_layerType, l_width, l_height],
    [ret(alloc('JcBasicLayerPlacement', jinit_JcBasicLayerPlacement, [l_layerType, l_width, l_height], false))]).

jmethod('JcBasicLayerPlacement', i, jinit_JcBasicLayerPlacement, [l_layerType, l_width, l_height],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_layerType), l_layerType),
        set(fld(this, f_width), l_width),
        set(fld(this, f_height), l_height)]).

    
jmethod('JcBasicLayerPlacement', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcBasicLayerPlacement', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcBasicLayerPlacement', i, jm_getLayerType, [],
    [nop,
        ret(fld(this, f_layerType))]).

    
jmethod('JcBasicLayerPlacement', i, jm_setLayerType, [l_layerType],
    [nop,
        set(fld(this, f_layerType), l_layerType)]).

