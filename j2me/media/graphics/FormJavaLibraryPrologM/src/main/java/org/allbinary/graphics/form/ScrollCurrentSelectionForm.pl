% Generated Code Do Not Modify

jclass('JcScrollCurrentSelectionForm', 'JcScrollSelectionForm', ['JcUpdateMyFontInterface'], [f_moveForSmallScreen = false, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_processor = null, f_preItemIndexDx = null, f_dx = 0, f_dy = 0, f_maxWidth = 0], [], 'org.allbinary.graphics.form', class).

jmethod('JcScrollCurrentSelectionForm', s, jclinit, [],
    [nop,
        do(scall('JcScrollSelectionForm', jclinit, []))]).

    
jmethod('JcScrollCurrentSelectionForm', s, jnew, [l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcScrollCurrentSelectionForm', jinit_JcScrollCurrentSelectionForm, [l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcScrollCurrentSelectionForm', i, jinit_JcScrollCurrentSelectionForm, [l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcScrollSelectionForm', jinit_JcScrollSelectionForm, [l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_processor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_preItemIndexDx), scall('JcItemIndexDx', jm_getInstance, [])),
        set(fld(this, f_maxWidth), 0),
        set(fld(this, f_moveForSmallScreen), l_moveForSmallScreen)]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_init, [l_rectangle, l_formType],
    [nop,
        if(any([and(ne(l_rectangle, null), not(inst(l_rectangle, 'JcRectangle'))), and(ne(l_formType, null), not(inst(l_formType, 'JcFormType')))]), [ret(sup(this, 'JcScrollSelectionForm', jm_init, [l_rectangle, l_formType]))], []),
        do(sup(this, 'JcScrollSelectionForm', jm_init, [l_rectangle, l_formType])),
        local(l_formTypeFactory, scall('JcFormTypeFactory', jm_getInstance, [])),
        if(eq(l_formType, fld(l_formTypeFactory, f_TEMP_HORIZONTAL_FORM)), [
            set(fld(this, f_processor), new('JcTempHorizontalFormProcessor', [this])),
            set(fld(this, f_preItemIndexDx), new('JcTempHorizontalItemIndexDx', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_HORIZONTAL_FORM)), [
            set(fld(this, f_processor), new('JcHorizontalFormProcessor', [this])),
            set(fld(this, f_preItemIndexDx), new('JcHorizontalItemIndexDx', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_VERTICAL_CENTER_FORM)), [
            set(fld(this, f_processor), new('JcVerticalFormProcessor', [this])),
            set(fld(this, f_preItemIndexDx), new('JcVerticalItemIndexDx', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_NULL_FORM_TYPE)), [], [
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_formTypeFactory, f_UNK), this, fld(fld(this, f_commonStrings), f_INIT)]))])])])]),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_updateMeasurement, [l_graphics],
    [nop,
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_processTempHorizontalForm, [],
    [nop,
        set(fld(this, f_dx), bin(i, add, bin(i, sub, fld(this, f_x), 30), bin(i, shr, send(fld(this, f_rectangle), jm_getWidth, []), 1))),
        set(fld(this, f_dy), fld(this, f_y))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_processHorizontalForm, [],
    [nop,
        local(l_size, send(this, jm_size, [])),
        local(l_totalWidth, 0),
        local(l_item, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_item, send(this, jm_get, [l_index])),
            set(l_totalWidth, bin(i, add, l_totalWidth, bin(i, add, send(l_item, jm_getMinimumWidth, []), fld(this, f_border))))]),
        set(fld(this, f_dx), bin(i, sub, bin(i, add, fld(this, f_x), bin(i, shr, send(fld(this, f_rectangle), jm_getWidth, []), 1)), bin(i, shr, l_totalWidth, 1))),
        set(fld(this, f_dy), bin(i, add, fld(this, f_y), bin(i, shr, send(fld(this, f_rectangle), jm_getHeight, []), 1))),
        if(fld(this, f_moveForSmallScreen), [
            local(l_maxTitleHeight, 175),
            if(cmp(lt, fld(this, f_dy), l_maxTitleHeight), [
                set(fld(this, f_dy), l_maxTitleHeight)], [])], [])]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_processVerticalForm, [],
    [nop,
        local(l_totalHeight, 0),
        local(l_size, send(this, jm_size, [])),
        local(l_item2, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_item2, send(this, jm_get, [l_index])),
            if(cmp(lt, fld(this, f_maxWidth), send(l_item2, jm_getMinimumWidth, [])), [
                set(fld(this, f_maxWidth), send(l_item2, jm_getMinimumWidth, []))], []),
            set(l_totalHeight, bin(i, add, l_totalHeight, bin(i, add, send(l_item2, jm_getMinimumHeight, []), fld(this, f_border))))]),
        set(fld(this, f_dx), bin(i, div, bin(i, sub, send(fld(this, f_rectangle), jm_getWidth, []), fld(this, f_maxWidth)), 2)),
        if(cmp(gt, send(this, jm_size, []), 0), [
            set(fld(this, f_dy), bin(i, add, fld(this, f_y), bin(i, div, bin(i, sub, send(fld(this, f_rectangle), jm_getHeight, []), l_totalHeight), 2))),
            if(fld(this, f_moveForSmallScreen), [
                local(l_maxTitleHeight, 175),
                if(cmp(lt, fld(this, f_dy), l_maxTitleHeight), [
                    set(fld(this, f_dy), l_maxTitleHeight)], [])], [])], [
            set(fld(this, f_dy), fld(this, f_y))])]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_getXTempHorizontalForm, [l_index, l_item, l_dx, l_dy],
    [nop,
        ret(send(this, jm_getDiffX, [l_item]))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_getXHorizontalForm, [l_index, l_item, l_dx, l_dy],
    [nop,
        ret(0)]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_getXVerticalForm, [l_index, l_item, l_dx, l_dy],
    [nop,
        ret(bin(i, add, send(this, jm_getDiffX, [l_item]), fld(this, f_halfBorder)))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_getDiffX, [l_item],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcScrollSelectionForm', jm_getDiffX, [l_item]))], []),
        ret(bin(i, shr, bin(i, sub, fld(this, f_maxWidth), send(l_item, jm_getMinimumWidth, [])), 1))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

    
jmethod('JcScrollCurrentSelectionForm', i, jm_paint, [l_graphics],
    [nop,
        try([
            do(send(fld(this, f_processor), jm_process, [])),
            local(l_delta, 0),
            local(l_deltaX, send(this, jm_getDx, [])),
            local(l_deltaY, send(this, jm_getDy, [])),
            local(l_size, send(this, jm_size, [])),
            local(l_formTypeFactory, scall('JcFormTypeFactory', jm_getInstance, [])),
            local(l_item, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_item, send(this, jm_get, [l_index])),
                local(l_diffX, send(fld(this, f_preItemIndexDx), jm_getDx, [l_index, l_item, fld(this, f_dx), fld(this, f_dy)])),
                if(eq(l_index, send(this, jm_getSelectedIndex, [])), [
                    set(l_delta, send(this, jm_paintItem, [l_graphics, l_index, l_item, bin(i, add, l_deltaX, l_diffX), l_deltaY])),
                    do(send(fld(this, f_paintable), jm_paint, [l_graphics, l_index, bin(i, add, l_deltaX, l_diffX), l_deltaY]))], [
                    set(l_delta, send(this, jm_paintUnselectedItem, [l_graphics, l_index, l_item, bin(i, add, l_deltaX, l_diffX), l_deltaY])),
                    do(send(fld(this, f_paintable), jm_paint, [l_graphics, l_index, bin(i, add, l_deltaX, l_diffX), l_deltaY]))]),
                if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_TEMP_HORIZONTAL_FORM)), [], [
                    if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_HORIZONTAL_FORM)), [
                    set(l_deltaX, l_delta)], [
                    if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_VERTICAL_CENTER_FORM)), [
                    set(l_deltaY, l_delta)], [
                    throw(new('JcException', [fld(l_formTypeFactory, f_UNK)]))])])])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_PAINT), l_e]))])], none)]).

