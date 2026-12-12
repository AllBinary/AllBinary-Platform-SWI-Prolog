% Generated Code Do Not Modify

jclass('JcTrackingEvent', 'JcAllBinaryEventObject', [], [f_layerInterface = null], [], 'org.allbinary.game.tracking', class).

jmethod('JcTrackingEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcTrackingEvent', s, jnew, [l_allBinaryLayerInterface],
    [ret(alloc('JcTrackingEvent', jinit_JcTrackingEvent, [l_allBinaryLayerInterface], false))]).

jmethod('JcTrackingEvent', i, jinit_JcTrackingEvent, [l_allBinaryLayerInterface],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_allBinaryLayerInterface])),
        set(fld(this, f_layerInterface), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        if(ne(l_allBinaryLayerInterface, scall('JcTrackingEventHandler', jm_getInstance, [])), [
            do(send(this, jm_setLayerInterface, [l_allBinaryLayerInterface]))], [])]).

    
jmethod('JcTrackingEvent', i, jm_init, [l_anyType],
    [nop,
        do(send(this, jm_setSource, [l_anyType]))]).

    
jmethod('JcTrackingEvent', i, jm_getLayerInterface, [],
    [nop,
        ret(fld(this, f_layerInterface))]).

    
jmethod('JcTrackingEvent', i, jm_setLayerInterface, [l_layerInterface],
    [nop,
        set(fld(this, f_layerInterface), l_layerInterface)]).

    
jmethod('JcTrackingEvent', i, jm_setLayerInterfaceForCircularStaticPool, [l_layerInterface],
    [nop,
        set(fld(this, f_layerInterface), l_layerInterface)]).

    
jmethod('JcTrackingEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("TrackingEvent: \\n")])),
        do(send(l_stringBuffer, jm_append, ["LayerInterface: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_layerInterface), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

