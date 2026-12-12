% Generated Code Do Not Modify

jclass('JcDestroyedEvent', 'JcAllBinaryEventObject', [], [f_allBinaryGameCanvas = null, f_allBinaryLayerInterface = null], [], 'org.allbinary.game.combat.destroy.event', class).

jmethod('JcDestroyedEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcDestroyedEvent', s, jnew, [l_combatGameCanvas],
    [ret(alloc('JcDestroyedEvent', jinit_JcDestroyedEvent, [l_combatGameCanvas], false))]).

jmethod('JcDestroyedEvent', i, jinit_JcDestroyedEvent, [l_combatGameCanvas],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [scall('JcDestroyedEventHandler', jm_getInstance, [])])),
        set(fld(this, f_allBinaryGameCanvas), scall('JcNullGameCanvas', jm_getInstance, [])),
        set(fld(this, f_allBinaryLayerInterface), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        do(send(this, jm_setAllBinaryGameCanvas, [l_combatGameCanvas]))]).

    
jmethod('JcDestroyedEvent', i, jm_getAllBinaryGameCanvas, [],
    [nop,
        ret(fld(this, f_allBinaryGameCanvas))]).

    
jmethod('JcDestroyedEvent', i, jm_getLayerInterface, [],
    [nop,
        ret(fld(this, f_allBinaryLayerInterface))]).

    
jmethod('JcDestroyedEvent', i, jm_setAllBinaryGameCanvas, [l_allBinaryGameCanvas],
    [nop,
        set(fld(this, f_allBinaryGameCanvas), l_allBinaryGameCanvas)]).

    
jmethod('JcDestroyedEvent', i, jm_setLayerInterfaceForCircularStaticPool, [l_allBinaryLayerInterface],
    [nop,
        set(fld(this, f_allBinaryLayerInterface), l_allBinaryLayerInterface)]).

    
jmethod('JcDestroyedEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("DestroyedEvent: \\n")])),
        do(send(l_stringBuffer, jm_append, ["AllBinaryLayerInterface: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_allBinaryLayerInterface), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nAllBinaryGameCanvas: ")])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getAllBinaryGameCanvas, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

