% Generated Code Do Not Modify

jclass('JcCollidableCompositeLayer', 'JcAllBinaryGameLayer', ['JcCollidableInterfaceCompositeInterface'], [f_collidableInferface = null], ['NULL_COLLIDABLE_COMPOSITE_LAYER' = null], 'org.allbinary.game.layer', class).

jmethod('JcCollidableCompositeLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryGameLayer', jclinit, [])),
        set(sf('JcCollidableCompositeLayer', 'NULL_COLLIDABLE_COMPOSITE_LAYER'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcCollidableCompositeLayer', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcCollidableCompositeLayer', 'NULL_COLLIDABLE_COMPOSITE_LAYER'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcCollidableCompositeLayer', 'NULL_COLLIDABLE_COMPOSITE_LAYER'), new('JcCollidableCompositeLayer', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcRectangleFactory', 'SINGLETON'), sf('JcViewPositionBase', 'NULL_VIEW_POSITION'), scall('JcCollidableNeverCollideBehaviorFactory', jm_getInstance, [])]))], []),
        ret(sf('JcCollidableCompositeLayer', 'NULL_COLLIDABLE_COMPOSITE_LAYER'))]).

    
jmethod('JcCollidableCompositeLayer', s, jnew, [l_name, l_layerInfo, l_viewPosition, l_collidableBaseBehaviorFactory],
    [ret(alloc('JcCollidableCompositeLayer', jinit_JcCollidableCompositeLayer, [l_name, l_layerInfo, l_viewPosition, l_collidableBaseBehaviorFactory], false))]).

jmethod('JcCollidableCompositeLayer', i, jinit_JcCollidableCompositeLayer, [l_name, l_layerInfo, l_viewPosition, l_collidableBaseBehaviorFactory],
    [nop,
        do(nv(this, 'JcAllBinaryGameLayer', jinit_JcAllBinaryGameLayer, [l_name, l_layerInfo, l_viewPosition])),
        set(fld(this, f_collidableInferface), send(scall('JcCollidableNeverCollideBehaviorFactory', jm_getInstance, []), jm_createBehavior, [])),
        if(ne(l_collidableBaseBehaviorFactory, scall('JcCollidableNeverCollideBehaviorFactory', jm_getInstance, [])), [
            do(send(this, jm_setCollidableInferface, [send(l_collidableBaseBehaviorFactory, jm_createBehavior, [])]))], [])]).

    
jmethod('JcCollidableCompositeLayer', i, jm_getArtificialIntelligenceInterface, [],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this])),
        ret(scall('JcArtificialIntelligence', jm_getInstance, []))]).

    
jmethod('JcCollidableCompositeLayer', i, jm_getCollidableInferface, [],
    [nop,
        ret(fld(this, f_collidableInferface))]).

    
jmethod('JcCollidableCompositeLayer', i, jm_setCollidableInferface, [l_collidableInferface],
    [nop,
        set(fld(this, f_collidableInferface), l_collidableInferface)]).

    
jmethod('JcCollidableCompositeLayer', i, jm_implmentsCollidableInterface, [],
    [nop,
        ret(true)]).

    
jmethod('JcCollidableCompositeLayer', i, jm_toStringAppend, [l_stringBuffer],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        do(sup(this, 'JcAllBinaryGameLayer', jm_toStringAppend, [l_stringBuffer])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getCollidableInferface, []), jm_toString, [])]))]).

    
jmethod('JcCollidableCompositeLayer', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(this, jm_toStringAppend, [l_stringBuffer])),
        ret(send(l_stringBuffer, jm_toString, []))]).

