% Generated Code Do Not Modify

jclass('JcRTSLayerEvent', 'JcAllBinaryEventObject', [], [f_rtsLayer = null], [], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayerEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcRTSLayerEvent', s, jnew, [l_rtsLayer],
    [ret(alloc('JcRTSLayerEvent', jinit_JcRTSLayerEvent, [l_rtsLayer], false))]).

jmethod('JcRTSLayerEvent', i, jinit_JcRTSLayerEvent, [l_rtsLayer],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_rtsLayer])),
        set(fld(this, f_rtsLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))]).

    
jmethod('JcRTSLayerEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("RTSLayerEvent: \\n")])),
        do(send(l_stringBuffer, jm_append, ["RTSLayer: "])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getRtsLayer, []), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcRTSLayerEvent', i, jm_getRtsLayer, [],
    [nop,
        ret(fld(this, f_rtsLayer))]).

    
jmethod('JcRTSLayerEvent', i, jm_setRtsLayer, [l_rtsLayer],
    [nop,
        set(fld(this, f_rtsLayer), l_rtsLayer)]).

