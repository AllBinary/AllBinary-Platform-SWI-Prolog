% Generated Code Do Not Modify

jclass('JcMultipleScrollSelectionHorizontalForm', 'JcScrollSelectionForm', ['JcUpdateMyFontInterface'], [f_rectPaintable = null, f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = null, f_backgroundColor = 0, f_myFontProcessor = null, f_logged = false, f_fontHeight = 0], [], 'org.allbinary.graphics.form', class).

jmethod('JcMultipleScrollSelectionHorizontalForm', s, jclinit, [],
    [nop,
        do(scall('JcScrollSelectionForm', jclinit, []))]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', s, jm_createForm, [l_title, l_items, l_rectangle, l_formType, l_border, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        local(l_scrollSelectionForm, new('JcMultipleScrollSelectionHorizontalForm', [l_title, l_items, scall('JcItemPaintableFactory', jm_getInstance, []), l_border, l_backgroundBasicColor, l_foregroundBasicColor])),
        do(send(l_scrollSelectionForm, jm_init, [l_rectangle, l_formType])),
        ret(l_scrollSelectionForm)]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', s, jnew, [l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcMultipleScrollSelectionHorizontalForm', jinit_JcMultipleScrollSelectionHorizontalForm, [l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcMultipleScrollSelectionHorizontalForm', i, jinit_JcMultipleScrollSelectionHorizontalForm, [l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcScrollSelectionForm', jinit_JcScrollSelectionForm, [l_title, l_items, l_formPaintableFactory, l_border, 3, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_rectPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable), scall('JcItemIndexPaintable', jm_getInstance, [])),
        set(fld(this, f_backgroundColor), send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_TRANSPARENT_GREY), jm_intValue, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_logged), false),
        set(fld(this, f_fontHeight), 0),
        if(or(scall('JcJ2MEUtil', jm_isJ2ME, []), scall('JcJ2MEUtil', jm_isHTML, [])), [], [
            set(fld(this, f_rectPaintable), new('JcMultipleScrollSelectionFormRectPaintable', [this]))])]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', i, jm_fillRect, [l_graphics],
    [nop,
        do(send(l_graphics, jm_setColor, [fld(this, f_backgroundColor)])),
        do(send(l_graphics, jm_fillRect, [fld(this, f_x), fld(this, f_y), send(fld(this, f_rectangle), jm_getWidth, []), send(fld(this, f_rectangle), jm_getHeight, [])]))]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', i, jm_init, [l_rectangle, l_formType],
    [nop,
        if(any([and(ne(l_rectangle, null), not(inst(l_rectangle, 'JcRectangle'))), and(ne(l_formType, null), not(inst(l_formType, 'JcFormType')))]), [ret(sup(this, 'JcScrollSelectionForm', jm_init, [l_rectangle, l_formType]))], []),
        do(sup(this, 'JcScrollSelectionForm', jm_init, [l_rectangle, l_formType])),
        local(l_formTypeFactory, scall('JcFormTypeFactory', jm_getInstance, [])),
        if(eq(l_formType, fld(l_formTypeFactory, f_HORIZONTAL_FORM)), [
            set(fld(this, f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable), new('JcMultipleScrollSelectionFormHorizontalPaintable', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_VERTICAL_CENTER_FORM)), [
            set(fld(this, f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable), new('JcMultipleScrollSelectionFormVerticalPaintable', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_NULL_FORM_TYPE)), [], [
            throw(new('JcException', [fld(l_formTypeFactory, f_UNK)]))])])])]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', i, jm_paintHorizontal, [l_graphics, l_index, l_item, l_dx, l_dy],
    [nop,
        local(l_dx2, bin(i, add, send(this, jm_paintItem, [l_graphics, l_index, l_item, l_dx, l_dy]), fld(this, f_border))),
        do(send(fld(this, f_paintable), jm_paint, [l_graphics, l_index, l_dx, l_dy])),
        set(l_dx, l_dx2),
        ret(l_dx)]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', i, jm_paintVertical, [l_graphics, l_index, l_item, l_dx, l_dy],
    [nop,
        do(send(this, jm_paintItem, [l_graphics, l_index, l_item, l_dx, l_dy])),
        do(send(fld(this, f_paintable), jm_paint, [l_graphics, l_index, l_dx, l_dy])),
        ret(l_dx)]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', i, jm_getStartIndex, [],
    [nop,
        ret(send(this, jm_getSelectedIndex, []))]).

    
jmethod('JcMultipleScrollSelectionHorizontalForm', i, jm_paint, [l_graphics],
    [nop,
        try([
            do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
            local(l_start, send(this, jm_getStartIndex, [])),
            local(l_size, send(this, jm_size, [])),
            local(l_dx, fld(this, f_x)),
            local(l_dy, fld(this, f_y)),
            do(send(fld(this, f_rectPaintable), jm_paint, [l_graphics])),
            do(send(l_graphics, jm_drawString, [send(this, jm_getTitle, []), fld(this, f_x), bin(i, sub, fld(this, f_y), fld(this, f_fontHeight)), 0])),
            local(l_item, null),
            for([local(l_index, l_start)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_item, send(this, jm_get, [l_index])),
                if(cmp(ge, l_dx, send(fld(this, f_rectangle), jm_getMaxX, [])), [
                    if(fld(this, f_logged), [], [
                        set(fld(this, f_logged), true),
                        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["painting beyond maxx: "]), jm_appendint, [send(fld(this, f_rectangle), jm_getMaxX, [])]), jm_toString, []), this, fld(fld(this, f_canvasStrings), f_PAINT)]))])], []),
                set(l_dx, send(fld(this, f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable), jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy]))])], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_PAINT)]))])], none)]).

