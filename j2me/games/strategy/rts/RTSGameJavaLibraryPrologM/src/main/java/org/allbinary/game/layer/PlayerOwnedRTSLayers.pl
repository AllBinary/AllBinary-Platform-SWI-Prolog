% Generated Code Do Not Modify

jclass('JcPlayerOwnedRTSLayers', 'JObject', [], [f_rtsLayerList = null], [], 'org.allbinary.game.layer', class).

jmethod('JcPlayerOwnedRTSLayers', s, jclinit, [],
    [nop]).

jmethod('JcPlayerOwnedRTSLayers', s, jnew, [],
    [ret(alloc('JcPlayerOwnedRTSLayers', jinit_JcPlayerOwnedRTSLayers, [], false))]).

jmethod('JcPlayerOwnedRTSLayers', i, jinit_JcPlayerOwnedRTSLayers, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_rtsLayerList), new('JcBasicArrayListD', []))]).

    
jmethod('JcPlayerOwnedRTSLayers', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["All: "])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_rtsLayerList), jm_size, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

