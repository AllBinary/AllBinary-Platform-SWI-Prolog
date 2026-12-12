% Generated Code Do Not Modify

jclass('JcBasicAI', 'JcArtificialIntelligence', ['JcGameKeyEventSourceInterface'], [f_logUtil = null, f_commonStrings = null, f_gameKeyEventFactory = null, f_ownerLayerInterface = null, f_gameInput = null, f_lastKey = 0], ['AI_VISITOR' = null, 'ID' = null], 'org.allbinary.game.ai', class).

jmethod('JcBasicAI', s, jclinit, [],
    [nop,
        do(scall('JcArtificialIntelligence', jclinit, [])),
        set(sf('JcBasicAI', 'AI_VISITOR'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [2])),
        set(sf('JcBasicAI', 'ID'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [1]))]).

    
jmethod('JcBasicAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcBasicAI', i, jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcArtificialIntelligence', jinit_JcArtificialIntelligence, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_lastKey), neg(i, 1)),
        set(fld(this, f_ownerLayerInterface), l_ownerLayerInterface),
        set(fld(this, f_gameInput), l_gameInput)]).

    
jmethod('JcBasicAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcArtificialIntelligence', jm_processAI, [l_allBinaryLayerManager]))], []),
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcBasicAI', i, jm_processKeyAI, [l_key],
    [nop,
        if(ne(l_key, neg(i, 1)), [
            do(send(fld(this, f_gameInput), jm_add, [send(fld(this, f_gameKeyEventFactory), jm_getInstanceForKey, [this, l_key])]))], [])]).

    
jmethod('JcBasicAI', i, jm_setLastKey, [l_lastKey],
    [nop,
        set(fld(this, f_lastKey), l_lastKey)]).

    
jmethod('JcBasicAI', i, jm_getLastKey, [],
    [nop,
        ret(fld(this, f_lastKey))]).

    
jmethod('JcBasicAI', i, jm_getOwnerLayerInterface, [],
    [nop,
        ret(fld(this, f_ownerLayerInterface))]).

    
jmethod('JcBasicAI', i, jm_getGameInput, [],
    [nop,
        ret(fld(this, f_gameInput))]).

    
jmethod('JcBasicAI', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

    
jmethod('JcBasicAI', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" LastKey: "])),
        do(send(l_stringBuffer, jm_append, [scall('JcCanvasUtil', jm_getKeyName, [send(this, jm_getLastKey, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBasicAI', i, jm_getSourceId, [],
    [nop,
        ret(1)]).

