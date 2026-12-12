% Generated Code Do Not Modify

jclass('JcABCustomForm', 'JcAllBinaryCustomScreen', [], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcABCustomForm', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryCustomScreen', jclinit, []))]).

    
jmethod('JcABCustomForm', s, jnew, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcABCustomForm', jinit_JcABCustomForm, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcABCustomForm', i, jinit_JcABCustomForm, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcAllBinaryCustomScreen', jinit_JcAllBinaryCustomScreen, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcABCustomForm', i, jm_getAllitems, [],
    [nop,
        ret(newarr([0], null))]).

    
jmethod('JcABCustomForm', i, jm_size, [],
    [nop,
        ret(0)]).

    
jmethod('JcABCustomForm', i, jm_setSelectedIndex, [l_index],
    [nop]).

    
jmethod('JcABCustomForm', i, jm_getSelectedIndex, [],
    [nop,
        ret(0)]).

    
jmethod('JcABCustomForm', i, jm_deleteAll, [],
    [nop]).

    
jmethod('JcABCustomForm', i, jm_delete, [l_itemNum],
    [nop]).

    
jmethod('JcABCustomForm', i, jm_append, [l_item],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcABCustomForm', i, jm_insert, [l_itemNum, l_item],
    [nop]).

    
jmethod('JcABCustomForm', i, jm_set, [l_itemNum, l_item],
    [nop]).

    
jmethod('JcABCustomForm', i, jm_get, [l_itemNum],
    [nop,
        ret(scall('JcABCustomItem', jm_getNullInstance, []))]).

    
jmethod('JcABCustomForm', i, jm_getWidth, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcABCustomForm', i, jm_paint, [l_graphics],
    [nop]).

    
jmethod('JcABCustomForm', i, jm_getTitle, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

