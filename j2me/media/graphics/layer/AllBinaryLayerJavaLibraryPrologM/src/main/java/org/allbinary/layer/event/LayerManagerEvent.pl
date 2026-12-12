% Generated Code Do Not Modify

jclass('JcLayerManagerEvent', 'JcAllBinaryEventObject', [], [f_layerInterface = null, f_crud = null], [], 'org.allbinary.layer.event', class).

jmethod('JcLayerManagerEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcLayerManagerEvent', s, jnew, [l_layerManager, l_crud],
    [ret(alloc('JcLayerManagerEvent', jinit_JcLayerManagerEvent, [l_layerManager, l_crud], false))]).

jmethod('JcLayerManagerEvent', i, jinit_JcLayerManagerEvent, [l_layerManager, l_crud],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_layerManager])),
        set(fld(this, f_layerInterface), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        set(fld(this, f_crud), l_crud)]).

    
jmethod('JcLayerManagerEvent', i, jm_getLayerInterface, [],
    [nop,
        ret(fld(this, f_layerInterface))]).

    
jmethod('JcLayerManagerEvent', i, jm_setLayerInterface, [l_layerInterface],
    [nop,
        set(fld(this, f_layerInterface), l_layerInterface)]).

    
jmethod('JcLayerManagerEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("LayerManagerEvent: \\n")])),
        do(send(l_stringBuffer, jm_append, ["LayerInterface: "])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getLayerInterface, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nCRUD: ")])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_crud)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

