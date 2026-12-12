% Generated Code Do Not Modify

jclass('JcCommandCurrentSelectionForm', 'JcScrollCurrentSelectionForm', ['JcUpdateMyFontInterface'], [f_selectedAnimationArray = null, f_unSelectedAnimationArray = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcCommandCurrentSelectionForm', s, jclinit, [],
    [nop,
        do(scall('JcScrollCurrentSelectionForm', jclinit, []))]).

    
jmethod('JcCommandCurrentSelectionForm', s, jnew, [l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcCommandCurrentSelectionForm', jinit_JcCommandCurrentSelectionForm, [l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcCommandCurrentSelectionForm', i, jinit_JcCommandCurrentSelectionForm, [l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcScrollCurrentSelectionForm', jinit_JcScrollCurrentSelectionForm, [l_title, l_items, scall('JcItemPaintableFactory', jm_getInstance, []), l_border, neg(i, 3), l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_selectedAnimationArray), newarr([16], null)),
        set(fld(this, f_unSelectedAnimationArray), newarr([16], null)),
        do(send(this, jm_initAnimations, [])),
        do(send(this, jm_addAll, [l_items]))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcScrollCurrentSelectionForm', jm_updateMeasurement, [l_graphics]))], []),
        do(send(this, jm_updateAll, [l_graphics, send(this, jm_getAllitems, [])])),
        do(sup(this, 'JcScrollCurrentSelectionForm', jm_updateMeasurement, [l_graphics]))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_initAnimations, [],
    [nop,
        local(l_nullAnimation, send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        for([local(l_index, alen(fld(this, f_selectedAnimationArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(idx(fld(this, f_selectedAnimationArray), l_index), l_nullAnimation)]),
        for([local(l_index, alen(fld(this, f_unSelectedAnimationArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(idx(fld(this, f_unSelectedAnimationArray), l_index), l_nullAnimation)])]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_addAll, [l_items],
    [nop,
        for([local(l_index, alen(l_items))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(this, jm_addAt, [l_index, idx(l_items, l_index)]))])]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_addAt, [l_index, l_item],
    [nop,
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        local(l_buttonColor, fld(l_basicColorFactory, f_TRANSPARENT_GREY)),
        local(l_selectedButtonColor, fld(l_basicColorFactory, f_TRANSPARENT_RED)),
        local(l_width, send(l_item, jm_getMinimumWidth, [])),
        local(l_height, send(l_item, jm_getMinimumHeight, [])),
        local(l_adjustedBorder, 3),
        local(l_offset, neg(i, bin(i, add, fld(this, f_halfBorder), l_adjustedBorder))),
        local(l_rectWidth, bin(i, sub, bin(i, add, l_width, fld(this, f_border)), l_adjustedBorder)),
        local(l_rectHeight, bin(i, sub, bin(i, add, l_height, fld(this, f_border)), l_adjustedBorder)),
        if(or(scall('JcJ2MEUtil', jm_isJ2ME, []), scall('JcJ2MEUtil', jm_isHTML, [])), [
            set(idx(fld(this, f_selectedAnimationArray), l_index), new('JcRectangleAdjustedAnimation', [l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor]))], [
            set(idx(fld(this, f_selectedAnimationArray), l_index), new('JcRectangleFilledAdjustedAnimation', [l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor]))]),
        set(l_adjustedBorder, 4),
        if(or(scall('JcJ2MEUtil', jm_isJ2ME, []), scall('JcJ2MEUtil', jm_isHTML, [])), [
            set(idx(fld(this, f_unSelectedAnimationArray), l_index), new('JcRectangleAdjustedAnimation', [l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor]))], [
            set(idx(fld(this, f_unSelectedAnimationArray), l_index), new('JcRectangleFilledAdjustedAnimation', [l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor]))])]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_updateAll, [l_graphics, l_items],
    [nop,
        for([local(l_index, alen(l_items))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(l_items, l_index), jm_preMeasurement, [l_graphics])),
            do(send(this, jm_updateAt, [l_index, idx(l_items, l_index)]))])]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_updateAt, [l_index, l_item],
    [nop,
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        local(l_buttonColor, fld(l_basicColorFactory, f_TRANSPARENT_GREY)),
        local(l_selectedButtonColor, fld(l_basicColorFactory, f_TRANSPARENT_RED)),
        local(l_width, send(l_item, jm_getMinimumWidth, [])),
        local(l_height, send(l_item, jm_getMinimumHeight, [])),
        local(l_adjustedBorder, 3),
        local(l_offset, neg(i, bin(i, add, fld(this, f_halfBorder), l_adjustedBorder))),
        local(l_rectWidth, bin(i, sub, bin(i, add, l_width, fld(this, f_border)), l_adjustedBorder)),
        local(l_rectHeight, bin(i, sub, bin(i, add, l_height, fld(this, f_border)), l_adjustedBorder)),
        if(or(scall('JcJ2MEUtil', jm_isJ2ME, []), scall('JcJ2MEUtil', jm_isHTML, [])), [
            local(l_rectangleAdjustedAnimation, idx(fld(this, f_selectedAnimationArray), l_index)),
            do(send(l_rectangleAdjustedAnimation, jm_setWidth, [l_rectWidth])),
            do(send(l_rectangleAdjustedAnimation, jm_setHeight, [l_rectHeight])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetX, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetY, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setBasicColorP, [l_selectedButtonColor]))], [
            local(l_rectangleAdjustedAnimation, idx(fld(this, f_selectedAnimationArray), l_index)),
            do(send(l_rectangleAdjustedAnimation, jm_setWidth, [l_rectWidth])),
            do(send(l_rectangleAdjustedAnimation, jm_setHeight, [l_rectHeight])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetX, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetY, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setBasicColorP, [l_selectedButtonColor]))]),
        set(l_adjustedBorder, 4),
        if(or(scall('JcJ2MEUtil', jm_isJ2ME, []), scall('JcJ2MEUtil', jm_isHTML, [])), [
            local(l_rectangleAdjustedAnimation, idx(fld(this, f_unSelectedAnimationArray), l_index)),
            do(send(l_rectangleAdjustedAnimation, jm_setWidth, [l_rectWidth])),
            do(send(l_rectangleAdjustedAnimation, jm_setHeight, [l_rectHeight])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetX, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetY, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setBasicColorP, [l_buttonColor]))], [
            local(l_rectangleAdjustedAnimation, idx(fld(this, f_unSelectedAnimationArray), l_index)),
            do(send(l_rectangleAdjustedAnimation, jm_setWidth, [l_rectWidth])),
            do(send(l_rectangleAdjustedAnimation, jm_setHeight, [l_rectHeight])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetX, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setOffsetY, [l_offset])),
            do(send(l_rectangleAdjustedAnimation, jm_setBasicColorP, [l_buttonColor]))])]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_getSelectedCommand, [],
    [nop,
        local(l_index, sup(this, 'JcScrollCurrentSelectionForm', jm_getSelectedIndex, [])),
        local(l_commandTextItem, send(this, jm_get, [l_index])),
        ret(send(l_commandTextItem, jm_getCommand, []))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_append, [l_item],
    [nop,
        local(l_result, sup(this, 'JcScrollCurrentSelectionForm', jm_append, [l_item])),
        do(send(this, jm_addAt, [l_result, l_item])),
        ret(l_result)]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_delete, [l_itemNum],
    [nop,
        do(sup(this, 'JcScrollCurrentSelectionForm', jm_delete, [l_itemNum]))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_deleteAll, [],
    [nop,
        do(send(this, jm_initAnimations, [])),
        do(sup(this, 'JcScrollCurrentSelectionForm', jm_deleteAll, []))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_insert, [l_itemNum, l_item],
    [nop,
        do(sup(this, 'JcScrollCurrentSelectionForm', jm_insert, [l_itemNum, l_item]))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_set, [l_itemNum, l_item],
    [nop,
        do(sup(this, 'JcScrollCurrentSelectionForm', jm_set, [l_itemNum, l_item]))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcScrollCurrentSelectionForm', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(sup(this, 'JcScrollCurrentSelectionForm', jm_paint, [l_graphics]))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_paintItem, [l_graphics, l_index, l_item, l_x, l_y],
    [nop,
        do(send(idx(fld(this, f_selectedAnimationArray), l_index), jm_paintXY, [l_graphics, l_x, l_y])),
        ret(sup(this, 'JcScrollCurrentSelectionForm', jm_paintItem, [l_graphics, l_index, l_item, l_x, l_y]))]).

    
jmethod('JcCommandCurrentSelectionForm', i, jm_paintUnselectedItem, [l_graphics, l_index, l_item, l_x, l_y],
    [nop,
        do(send(idx(fld(this, f_unSelectedAnimationArray), l_index), jm_paintXY, [l_graphics, l_x, l_y])),
        ret(sup(this, 'JcScrollCurrentSelectionForm', jm_paintUnselectedItem, [l_graphics, l_index, l_item, l_x, l_y]))]).

