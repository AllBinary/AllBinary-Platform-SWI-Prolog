% Generated Code Do Not Modify

jclass('JcCurrentDisplayableFactory', 'JObject', [], [f_commonStrings = null, f_canvasStrings = null, f_stringUtil = null, f_SET_DISPLAYABLE = null, f_SET_RUNNABLE = null, f_CLEAR_RUNNABLE = null, f_SET_USED_RUNNABLE = null, f_RUNNABLE = null, f_RUNNABLE_WAS_ALREADY_IN_USE = null, f_DEFAULT_CHILD_NAME_LIST = null, f_displayable = null, f_openGlReadydisplayable = null, f_runnable = null, f_usedRunnable = null], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcCurrentDisplayableFactory', s, jclinit, [],
    [nop,
        set(sf('JcCurrentDisplayableFactory', 'instance'), new('JcCurrentDisplayableFactory', []))]).

    
jmethod('JcCurrentDisplayableFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCurrentDisplayableFactory', 'instance'))]).

    
jmethod('JcCurrentDisplayableFactory', s, jnew, [],
    [ret(alloc('JcCurrentDisplayableFactory', jinit_JcCurrentDisplayableFactory, [], false))]).

jmethod('JcCurrentDisplayableFactory', i, jinit_JcCurrentDisplayableFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_canvasStrings), scall('JcCanvasStrings', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_SET_DISPLAYABLE), "setDisplayable"),
        set(fld(this, f_SET_RUNNABLE), "setRunnable"),
        set(fld(this, f_CLEAR_RUNNABLE), "clearRunnable"),
        set(fld(this, f_SET_USED_RUNNABLE), "setUsedRunnable"),
        set(fld(this, f_RUNNABLE), "Runnable: "),
        set(fld(this, f_RUNNABLE_WAS_ALREADY_IN_USE), "Runnable was already in use: "),
        set(fld(this, f_DEFAULT_CHILD_NAME_LIST), new('JcBasicArrayListD', [])),
        set(fld(this, f_displayable), scall('JcNullDisplayable', jm_getInstance, [])),
        set(fld(this, f_openGlReadydisplayable), scall('JcNullDisplayable', jm_getInstance, [])),
        set(fld(this, f_runnable), scall('JcNullWaitGameRunnable', jm_getInstance, [])),
        set(fld(this, f_usedRunnable), scall('JcNullWaitGameRunnable', jm_getInstance, [])),
        do(send(fld(this, f_DEFAULT_CHILD_NAME_LIST), jm_add, [fld(fld(this, f_canvasStrings), f_ABOUT)])),
        do(send(fld(this, f_DEFAULT_CHILD_NAME_LIST), jm_add, [fld(fld(this, f_canvasStrings), f_OPTIONS)])),
        do(send(fld(this, f_DEFAULT_CHILD_NAME_LIST), jm_add, [sf('JcGameInputMappingCanvas', 'NAME')])),
        do(send(fld(this, f_DEFAULT_CHILD_NAME_LIST), jm_add, [sf('JcGameInputMappingInstructionsCanvas', 'NAME')])),
        do(send(fld(this, f_DEFAULT_CHILD_NAME_LIST), jm_add, [sf('JcHighScoresCanvas', 'NAME')]))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_setMyCanvas, [l_displayable],
    [nop,
        if(inst(fld(this, f_displayable), 'JcMyCanvas'), [
            if(send(l_displayable, jm_hasChild, [fld(this, f_displayable)]), [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Child Displayable is already set for: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_displayable])]), jm_toString, []), this, fld(this, f_SET_DISPLAYABLE)])),
                ret], [])], []),
        do(send(this, jm_setDisplayable, [l_displayable]))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_setDisplayable, [l_displayable],
    [nop,
        set(fld(this, f_displayable), l_displayable),
        do(send(this, jm_setOpenGlReadydisplayable, [l_displayable]))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_setOpenGlReadydisplayable, [l_openGlReadydisplayable],
    [nop,
        set(fld(this, f_openGlReadydisplayable), l_openGlReadydisplayable),
        do(send(this, jm_update, []))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_getOpenGlReadydisplayable, [],
    [nop,
        ret(fld(this, f_openGlReadydisplayable))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_setRunnable, [l_runnable],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_RUNNABLE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_runnable])]), jm_toString, []), this, fld(this, f_SET_RUNNABLE)])),
        set(fld(this, f_runnable), l_runnable),
        if(ne(fld(this, f_usedRunnable), fld(this, f_runnable)), [
            do(send(this, jm_update, []))], [
            do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_RUNNABLE_WAS_ALREADY_IN_USE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_runnable])]), jm_toString, []), this, fld(this, f_SET_RUNNABLE)]))])]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_clearRunnable, [],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_RUNNABLE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [scall('JcNullRunnable', jm_getInstance, [])])]), jm_toString, []), this, fld(this, f_CLEAR_RUNNABLE)])),
        do(send(this, jm_setUsedRunnable, [scall('JcNullWaitGameRunnable', jm_getInstance, [])]))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_update, [],
    [nop,
        block([do(this), 
            local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_stringMaker, new('JcStringMaker', [])),
            do(send(l_stringMaker, jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_openGlReadydisplayable)])])),
            if(and(sf('JcSWTUtil', 'isSWT'), not(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]))), [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [sf('JcSWTUtil', 'SWT')]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [fld(this, f_RUNNABLE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [scall('JcNullRunnable', jm_getInstance, [])])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                do(send(this, jm_setUsedRunnable, [scall('JcNullWaitGameRunnable', jm_getInstance, [])]))], [
                if(scall('JcJ2MEUtil', jm_isHTML, []), [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [fld(scall('JcGraphicsStrings', jm_getInstance, []), f_HTML)]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [fld(this, f_RUNNABLE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_runnable)])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                do(send(this, jm_setUsedRunnable, [fld(this, f_runnable)]))], [
                if(or(or(inst(fld(this, f_openGlReadydisplayable), 'JcDemoCanvas'), inst(fld(this, f_openGlReadydisplayable), 'JcAllBinaryGameCanvas')), send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])), [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [send(fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL), jm_toString, [])]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [fld(this, f_RUNNABLE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_runnable)])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                do(send(this, jm_setUsedRunnable, [fld(this, f_runnable)]))], [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(l_stringMaker, jm_append, [fld(this, f_RUNNABLE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [scall('JcNullRunnable', jm_getInstance, [])])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
                do(send(this, jm_setUsedRunnable, [scall('JcNullWaitGameRunnable', jm_getInstance, [])]))])])])])]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_getDisplayable, [],
    [nop,
        ret(fld(this, f_displayable))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_getUsedRunnable, [],
    [nop,
        ret(fld(this, f_usedRunnable))]).

    
jmethod('JcCurrentDisplayableFactory', i, jm_setUsedRunnable, [l_usedRunnable],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_RUNNABLE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_runnable)])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_usedRunnable])]), jm_toString, []), this, fld(this, f_SET_USED_RUNNABLE)])),
        set(fld(this, f_usedRunnable), l_usedRunnable)]).

