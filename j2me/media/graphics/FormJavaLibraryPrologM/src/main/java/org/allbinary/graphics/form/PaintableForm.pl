% Generated Code Do Not Modify

jclass('JcPaintableForm', 'JcABCustomForm', [], [f_canvasStrings = null, f_rectangle = null, f_x = 0, f_y = 0, f_formType = null], ['NULL_PAINTABLE_FORM' = null], 'org.allbinary.graphics.form', class).

jmethod('JcPaintableForm', s, jclinit, [],
    [nop,
        do(scall('JcABCustomForm', jclinit, [])),
        set(sf('JcPaintableForm', 'NULL_PAINTABLE_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcPaintableForm', s, jm_getNullPaintableForm, [],
    [nop,
        if(eq(sf('JcPaintableForm', 'NULL_PAINTABLE_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcPaintableForm', 'NULL_PAINTABLE_FORM'), new('JcPaintableForm', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), newarr([0], null), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))], []),
        ret(sf('JcPaintableForm', 'NULL_PAINTABLE_FORM'))]).

    
jmethod('JcPaintableForm', s, jnew, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcPaintableForm', jinit_JcPaintableForm, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcPaintableForm', i, jinit_JcPaintableForm, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcABCustomForm', jinit_JcABCustomForm, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_canvasStrings), scall('JcCanvasStrings', jm_getInstance, [])),
        set(fld(this, f_rectangle), sf('JcRectangleFactory', 'SINGLETON')),
        set(fld(this, f_formType), fld(scall('JcFormTypeFactory', jm_getInstance, []), f_NULL_FORM_TYPE)),
        do(send(this, jm_setSelectedIndex, [0]))]).

    
jmethod('JcPaintableForm', i, jm_init, [l_rectangle, l_formType],
    [nop,
        set(fld(this, f_rectangle), l_rectangle),
        local(l_point, send(fld(this, f_rectangle), jm_getPoint, [])),
        set(fld(this, f_x), send(l_point, jm_getX, [])),
        set(fld(this, f_y), send(l_point, jm_getY, [])),
        set(fld(this, f_formType), l_formType)]).

    
jmethod('JcPaintableForm', i, jm_getWidth, [],
    [nop,
        ret(send(fld(this, f_rectangle), jm_getWidth, []))]).

