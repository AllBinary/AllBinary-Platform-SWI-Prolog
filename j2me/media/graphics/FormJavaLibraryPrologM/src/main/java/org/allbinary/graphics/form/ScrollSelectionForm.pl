% Generated Code Do Not Modify

jclass('JcScrollSelectionForm', 'JcPaintableForm', [], [f_rectangleCollisionUtil = null, f_border = 0, f_halfBorder = 0, f_buttonBasicColor = null, f_scrollSelectionFormFormTypeItemIndexPaintable = null, f_formTypeItemIndexDx = null, f_paintable = null, f_adjustedExtraBorder = 0], ['NULL_SCROLL_SELECTION_FORM' = null, 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM' = null, 'INSIDE_FORM' = null, 'IS_IN_FORM' = null, 'GET_SELECTED_INDEX' = null], 'org.allbinary.graphics.form', class).

jmethod('JcScrollSelectionForm', s, jclinit, [],
    [nop,
        do(scall('JcPaintableForm', jclinit, [])),
        set(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(sf('JcScrollSelectionForm', 'INSIDE_FORM'), " inside form"),
        set(sf('JcScrollSelectionForm', 'IS_IN_FORM'), "isInForm"),
        set(sf('JcScrollSelectionForm', 'GET_SELECTED_INDEX'), "getSelectedIndexForPoint")]).

    
jmethod('JcScrollSelectionForm', s, jm_createForm, [l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        try([
            if(eq(l_formPaintableFactory, scall('JcItemPaintableFactory', jm_getInstance, [])), [
                ret(new('JcScrollSelectionForm', [l_title, l_items, l_formPaintableFactory, l_border, neg(i, 3), l_backgroundBasicColor, l_foregroundBasicColor]))], [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_EXCEPTION), l_logUtil, fld(l_commonStrings, f_EXCEPTION)])),
                ret(scall('JcPaintableForm', jm_getNullPaintableForm, []))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_logUtil, fld(l_commonStrings, f_EXCEPTION), l_e])),
            ret(scall('JcPaintableForm', jm_getNullPaintableForm, []))])], none)]).

    
jmethod('JcScrollSelectionForm', s, jm_getNullScrollSelectionForm, [],
    [nop,
        if(eq(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_FORM'), scall('JcScrollSelectionForm', jm_createForm, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), newarr([0], null), scall('JcItemPaintableFactory', jm_getInstance, []), 0, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))], []),
        ret(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_FORM'))]).

    
jmethod('JcScrollSelectionForm', s, jm_getNullScrollSelectionFormHorizontal, [],
    [nop,
        if(eq(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM'), scall('JcScrollSelectionForm', jm_createForm, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), newarr([0], null), scall('JcItemPaintableFactory', jm_getInstance, []), 0, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))], []),
        ret(sf('JcScrollSelectionForm', 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM'))]).

    
jmethod('JcScrollSelectionForm', s, jnew, [l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcScrollSelectionForm', jinit_JcScrollSelectionForm, [l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcScrollSelectionForm', i, jinit_JcScrollSelectionForm, [l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcPaintableForm', jinit_JcPaintableForm, [l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_rectangleCollisionUtil), scall('JcRectangleCollisionUtil', jm_getInstance, [])),
        set(fld(this, f_scrollSelectionFormFormTypeItemIndexPaintable), scall('JcItemIndexPaintable', jm_getInstance, [])),
        set(fld(this, f_formTypeItemIndexDx), scall('JcItemIndexDx', jm_getInstance, [])),
        set(fld(this, f_paintable), scall('JcItemPaintableFactory', jm_getInstance, [])),
        set(fld(this, f_adjustedExtraBorder), l_adjustedExtraBorder),
        set(fld(this, f_buttonBasicColor), l_foregroundBasicColor),
        set(fld(this, f_border), l_border),
        set(fld(this, f_halfBorder), bin(i, shr, l_border, 1)),
        set(fld(this, f_paintable), send(l_formPaintableFactory, jm_getInstanceItemPaintable, [this]))]).

    
jmethod('JcScrollSelectionForm', i, jm_init, [l_rectangle, l_formType],
    [nop,
        if(any([and(ne(l_rectangle, null), not(inst(l_rectangle, 'JcRectangle'))), and(ne(l_formType, null), not(inst(l_formType, 'JcFormType')))]), [ret(sup(this, 'JcPaintableForm', jm_init, [l_rectangle, l_formType]))], []),
        do(sup(this, 'JcPaintableForm', jm_init, [l_rectangle, l_formType])),
        local(l_formTypeFactory, scall('JcFormTypeFactory', jm_getInstance, [])),
        if(eq(l_formType, fld(l_formTypeFactory, f_HORIZONTAL_FORM)), [
            set(fld(this, f_scrollSelectionFormFormTypeItemIndexPaintable), new('JcScrollSelectionFormHorizontalPaintable', [this])),
            set(fld(this, f_formTypeItemIndexDx), new('JcScrollSelectionFormHorizontalDx', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_VERTICAL_CENTER_FORM)), [
            set(fld(this, f_scrollSelectionFormFormTypeItemIndexPaintable), new('JcScrollSelectionFormVerticalPaintable', [this])),
            set(fld(this, f_formTypeItemIndexDx), new('JcScrollSelectionFormVericalDx', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_TEMP_HORIZONTAL_FORM)), [
            set(fld(this, f_scrollSelectionFormFormTypeItemIndexPaintable), new('JcScrollSelectionFormTempHorizontalPaintable', [this])),
            set(fld(this, f_formTypeItemIndexDx), new('JcScrollSelectionFormTempHorizontalDx', [this]))], [
            if(eq(l_formType, fld(l_formTypeFactory, f_NULL_FORM_TYPE)), [], [
            throw(new('JcException', [fld(l_formTypeFactory, f_UNK)]))])])])])]).

    
jmethod('JcScrollSelectionForm', i, jm_paintItemHorizontal, [l_graphics, l_index, l_item, l_x, l_y],
    [nop,
        local(l_width, send(l_item, jm_getMinimumWidth, [])),
        ret(bin(i, add, bin(i, add, l_x, l_width), fld(this, f_border)))]).

    
jmethod('JcScrollSelectionForm', i, jm_paintItemVertical, [l_graphics, l_index, l_item, l_x, l_y],
    [nop,
        local(l_height, send(l_item, jm_getMinimumHeight, [])),
        ret(bin(i, add, bin(i, add, l_y, l_height), fld(this, f_border)))]).

    
jmethod('JcScrollSelectionForm', i, jm_paintItemTempHorizontal, [l_graphics, l_index, l_item, l_x, l_y],
    [nop,
        ret(0)]).

    
jmethod('JcScrollSelectionForm', i, jm_getSelectedIndexForPointHorizontalDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        ret(bin(i, sub, l_dx, fld(this, f_halfBorder)))]).

    
jmethod('JcScrollSelectionForm', i, jm_getSelectedIndexForPointVerticalDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        ret(bin(i, add, l_dx, send(this, jm_getDiffX, [l_item])))]).

    
jmethod('JcScrollSelectionForm', i, jm_getSelectedIndexForPointTempHorizontalDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        ret(bin(i, add, l_dx, send(this, jm_getDiffX, [l_item])))]).

    
jmethod('JcScrollSelectionForm', i, jm_append, [l_item],
    [nop,
        ret(sup(this, 'JcPaintableForm', jm_append, [l_item]))]).

    
jmethod('JcScrollSelectionForm', i, jm_getSelectedItem, [l_point],
    [nop,
        local(l_index, send(this, jm_getSelectedIndexForPoint, [l_point])),
        if(ne(l_index, neg(i, 1)), [
            ret(send(this, jm_get, [l_index]))], [
            ret(scall('JcABCustomItem', jm_getNullInstance, []))])]).

    
jmethod('JcScrollSelectionForm', i, jm_getItemIndex, [l_item],
    [nop,
        local(l_nextItem, null),
        local(l_size, send(this, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextItem, send(this, jm_get, [l_index])),
            if(eq(l_nextItem, l_item), [
                ret(l_index)], [])]),
        ret(neg(i, 1))]).

    
jmethod('JcScrollSelectionForm', i, jm_getStartIndex, [],
    [nop,
        ret(0)]).

    
jmethod('JcScrollSelectionForm', i, jm_getSelectedIndexForPoint, [l_point],
    [nop,
        local(l_start, send(this, jm_getStartIndex, [])),
        local(l_size, send(this, jm_size, [])),
        local(l_dx, send(this, jm_getDx, [])),
        local(l_dy, send(this, jm_getDy, [])),
        local(l_formTypeFactory, scall('JcFormTypeFactory', jm_getInstance, [])),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_START_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_start])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_TOTAL_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_size])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, sf('JcScrollSelectionForm', 'GET_SELECTED_INDEX')])),
        local(l_item, null),
        local(l_width, 0),
        local(l_height, 0),
        local(l_diffX, 0),
        for([local(l_index, l_start)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_item, send(this, jm_get, [l_index])),
            set(l_width, send(l_item, jm_getMinimumWidth, [])),
            set(l_height, send(l_item, jm_getMinimumHeight, [])),
            set(l_diffX, send(fld(this, f_formTypeItemIndexDx), jm_getDx, [l_index, l_item, l_dx, l_dy])),
            if(send(fld(this, f_rectangleCollisionUtil), jm_isInside, [l_diffX, bin(i, sub, l_dy, fld(this, f_halfBorder)), bin(i, add, bin(i, add, l_diffX, l_width), fld(this, f_border)), bin(i, add, bin(i, add, bin(i, add, l_dy, l_height), fld(this, f_halfBorder)), 1), send(l_point, jm_getX, []), send(l_point, jm_getY, [])]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_ITEM_LABEL)])),
                do(send(l_stringBuffer, jm_append, [send(l_item, jm_getLabel, [])])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
                do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_INDEX_LABEL)])),
                do(send(l_stringBuffer, jm_appendint, [l_index])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, sf('JcScrollSelectionForm', 'GET_SELECTED_INDEX')])),
                ret(l_index)], []),
            if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_HORIZONTAL_FORM)), [
                set(l_dx, bin(i, add, bin(i, add, l_dx, l_width), fld(this, f_border))),
                if(cmp(gt, l_dx, send(fld(this, f_rectangle), jm_getMaxX, [])), [
                    break], [])], [
                if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_VERTICAL_CENTER_FORM)), [
                set(l_dy, bin(i, add, bin(i, add, l_dy, l_height), fld(this, f_border))),
                if(cmp(gt, l_dy, send(fld(this, f_rectangle), jm_getMaxY, [])), [
                    break], [])], [
                if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_NULL_FORM_TYPE)), [], [
                throw(new('JcException', [fld(l_formTypeFactory, f_UNK)]))])])])]),
        ret(neg(i, 1))]).

    
jmethod('JcScrollSelectionForm', i, jm_processInputKey, [l_gameKeyCode],
    [nop,
        local(l_formTypeFactory, scall('JcFormTypeFactory', jm_getInstance, [])),
        if(eq(send(this, jm_size, []), 0), [
            ret(neg(i, 1))], []),
        local(l_index, send(this, jm_getSelectedIndex, [])),
        if(or(eq(fld(this, f_formType), fld(l_formTypeFactory, f_HORIZONTAL_FORM)), eq(fld(this, f_formType), fld(l_formTypeFactory, f_TEMP_HORIZONTAL_FORM))), [
            if(eq(l_gameKeyCode, sf('JcCanvas', 'RIGHT')), [
                do(pre(l_index, i, 1))], [
                if(eq(l_gameKeyCode, sf('JcCanvas', 'LEFT')), [
                do(pre(l_index, i, -1))], [])])], [
            if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_VERTICAL_CENTER_FORM)), [
            if(eq(l_gameKeyCode, sf('JcCanvas', 'DOWN')), [
                do(pre(l_index, i, 1))], [
                if(eq(l_gameKeyCode, sf('JcCanvas', 'UP')), [
                do(pre(l_index, i, -1))], [])])], [
            if(eq(fld(this, f_formType), fld(l_formTypeFactory, f_NULL_FORM_TYPE)), [], [
            throw(new('JcException', [fld(l_formTypeFactory, f_UNK)]))])])]),
        local(l_max, bin(i, sub, send(this, jm_size, []), 1)),
        if(cmp(lt, l_index, 0), [
            do(send(this, jm_setSelectedIndex, [0]))], [
            if(cmp(gt, l_index, l_max), [
            do(send(this, jm_setSelectedIndex, [l_max]))], [
            do(send(this, jm_setSelectedIndex, [l_index]))])]),
        ret(neg(i, 1))]).

    
jmethod('JcScrollSelectionForm', i, jm_isInForm, [l_point],
    [nop,
        if(send(fld(this, f_rectangleCollisionUtil), jm_isInside, [fld(this, f_x), bin(i, sub, fld(this, f_y), fld(this, f_halfBorder)), bin(i, add, send(fld(this, f_rectangle), jm_getMaxX, []), fld(this, f_border)), bin(i, add, send(fld(this, f_rectangle), jm_getMaxY, []), fld(this, f_border)), send(l_point, jm_getX, []), send(l_point, jm_getY, [])]), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_point])]), jm_append, [sf('JcScrollSelectionForm', 'INSIDE_FORM')]), jm_toString, []), this, sf('JcScrollSelectionForm', 'IS_IN_FORM')])),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcScrollSelectionForm', i, jm_paintItem, [l_graphics, l_index, l_item, l_x, l_y],
    [nop,
        do(send(l_item, jm_paintXY, [l_graphics, l_x, l_y])),
        local(l_width, send(l_item, jm_getMinimumWidth, [])),
        local(l_height, send(l_item, jm_getMinimumHeight, [])),
        do(send(l_graphics, jm_setColor, [send(send(this, jm_getButtonBasicColor, []), jm_intValue, [])])),
        local(l_adjustedBorder, 3),
        do(send(l_graphics, jm_drawRect, [bin(i, sub, bin(i, sub, l_x, fld(this, f_halfBorder)), l_adjustedBorder), bin(i, sub, bin(i, sub, l_y, fld(this, f_halfBorder)), l_adjustedBorder), bin(i, add, bin(i, add, l_width, fld(this, f_border)), fld(this, f_adjustedExtraBorder)), bin(i, add, bin(i, add, l_height, fld(this, f_border)), fld(this, f_adjustedExtraBorder))])),
        ret(send(fld(this, f_scrollSelectionFormFormTypeItemIndexPaintable), jm_paint, [l_graphics, l_index, l_item, l_x, l_y]))]).

    
jmethod('JcScrollSelectionForm', i, jm_paintUnselectedItem, [l_graphics, l_index, l_item, l_x, l_y],
    [nop,
        do(send(l_graphics, jm_setColor, [send(send(this, jm_getButtonBasicColor, []), jm_intValue, [])])),
        do(send(l_item, jm_paintUnselected, [l_graphics, l_x, l_y])),
        ret(send(fld(this, f_scrollSelectionFormFormTypeItemIndexPaintable), jm_paint, [l_graphics, l_index, l_item, l_x, l_y]))]).

    
jmethod('JcScrollSelectionForm', i, jm_getDiffX, [l_item],
    [nop,
        ret(0)]).

    
jmethod('JcScrollSelectionForm', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_x))]).

    
jmethod('JcScrollSelectionForm', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_y))]).

    
jmethod('JcScrollSelectionForm', i, jm_setButtonBasicColor, [l_buttonBasicColor],
    [nop,
        set(fld(this, f_buttonBasicColor), l_buttonBasicColor)]).

    
jmethod('JcScrollSelectionForm', i, jm_getButtonBasicColor, [],
    [nop,
        ret(fld(this, f_buttonBasicColor))]).

