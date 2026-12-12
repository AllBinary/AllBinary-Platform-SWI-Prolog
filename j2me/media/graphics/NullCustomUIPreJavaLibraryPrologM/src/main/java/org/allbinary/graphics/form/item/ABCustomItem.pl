% Generated Code Do Not Modify

jclass('JcABCustomItem', 'JObject', [], [], ['NULL_CUSTOM_ITEM' = null], 'org.allbinary.graphics.form.item', class).

jmethod('JcABCustomItem', s, jclinit, [],
    [nop,
        set(sf('JcABCustomItem', 'NULL_CUSTOM_ITEM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcABCustomItem', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcABCustomItem', 'NULL_CUSTOM_ITEM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcABCustomItem', 'NULL_CUSTOM_ITEM'), new('JcABCustomItem', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))], []),
        ret(sf('JcABCustomItem', 'NULL_CUSTOM_ITEM'))]).

    
jmethod('JcABCustomItem', s, jnew, [l_label, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcABCustomItem', jinit_JcABCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcABCustomItem', i, jinit_JcABCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcABCustomItem', i, jm_setOwner, [l_owner],
    [nop]).

    
jmethod('JcABCustomItem', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop]).

    
jmethod('JcABCustomItem', i, jm_paintUnselected, [l_graphics, l_x, l_y],
    [nop]).

    
jmethod('JcABCustomItem', i, jm_isFocusable, [],
    [nop,
        ret(false)]).

    
jmethod('JcABCustomItem', i, jm_getLabel, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcABCustomItem', i, jm_setLabel, [l_label],
    [nop]).

    
jmethod('JcABCustomItem', i, jm_getHeight, [],
    [nop,
        ret(0)]).

    
jmethod('JcABCustomItem', i, jm_setHeight, [l_height],
    [nop]).

    
jmethod('JcABCustomItem', i, jm_getValue, [],
    [nop,
        ret(0.0)]).

    
jmethod('JcABCustomItem', i, jm_setValue, [l_value],
    [nop]).

    
jmethod('JcABCustomItem', i, jm_getMinimumWidth, [],
    [nop,
        ret(0)]).

    
jmethod('JcABCustomItem', i, jm_getMinimumHeight, [],
    [nop,
        ret(0)]).

    
jmethod('JcABCustomItem', i, jm_preMeasurement, [l_graphics],
    [nop]).

