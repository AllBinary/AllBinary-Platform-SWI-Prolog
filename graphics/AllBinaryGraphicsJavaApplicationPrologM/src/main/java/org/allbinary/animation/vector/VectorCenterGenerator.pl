% Generated Code Do Not Modify

jclass('JcVectorCenterGenerator', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_minX = 0, f_minY = 0, f_maxX = 0, f_maxY = 0, f_dx = 0, f_dy = 0, f_width = 0, f_height = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcVectorCenterGenerator', s, jclinit, [],
    [nop]).

    
jmethod('JcVectorCenterGenerator', s, jnew, [],
    [ret(alloc('JcVectorCenterGenerator', jinit_JcVectorCenterGenerator, [], false))]).

jmethod('JcVectorCenterGenerator', i, jinit_JcVectorCenterGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_minX), sf('JcInteger', 'MAX_VALUE')),
        set(fld(this, f_minY), sf('JcInteger', 'MAX_VALUE')),
        set(fld(this, f_maxX), sf('JcInteger', 'MIN_VALUE')),
        set(fld(this, f_maxY), sf('JcInteger', 'MIN_VALUE')),
        set(fld(this, f_dx), 0),
        set(fld(this, f_dy), 0)]).

    
jmethod('JcVectorCenterGenerator', i, jm_calculate, [l_hashMap],
    [nop,
        local(l_graphicItemArray, send(send(l_hashMap, jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(l_hashMap, jm_get, [idx(l_graphicItemArray, l_index)])),
            if(eq(send(l_item, jm_getName, []), scall('JcLinesGraphicItem', jm_getStaticName, [])), [
                do(send(this, jm_getInstance, [send(send(l_item, jm_getPointsInterface, []), jm_getPoints, [])]))], [])]),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str("minX: "), str(fld(this, f_minX)))), str(" minY: "))), str(fld(this, f_minY)))), str(" maxX: "))), str(fld(this, f_maxX)))), str(" maxY: "))), str(fld(this, f_maxY))), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)])),
        do(send(this, jm_setWidth, [bin(i, sub, fld(this, f_maxX), fld(this, f_minX))])),
        do(send(this, jm_setHeight, [bin(i, sub, fld(this, f_maxY), fld(this, f_minY))])),
        local(l_max, send(this, jm_getWidth, [])),
        if(cmp(gt, send(this, jm_getHeight, []), l_max), [
            set(l_max, send(this, jm_getHeight, []))], []),
        local(l_middle, bin(i, div, l_max, 2)),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_s, send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)]), jm_appendint, [send(this, jm_getWidth, [])]), jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)]), jm_appendint, [send(this, jm_getHeight, [])]), jm_append, [" max: "]), jm_appendint, [l_max]), jm_append, [" middle: "]), jm_appendint, [l_middle]), jm_toString, [])),
        do(send(fld(this, f_logUtil), jm_putF, [l_s, this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)])),
        local(l_currentMiddleX, bin(i, add, fld(this, f_minX), bin(i, div, send(this, jm_getWidth, []), 2))),
        local(l_currentMiddleY, bin(i, add, fld(this, f_minY), bin(i, div, send(this, jm_getHeight, []), 2))),
        set(fld(this, f_dx), bin(i, sub, l_middle, l_currentMiddleX)),
        set(fld(this, f_dy), bin(i, sub, l_middle, l_currentMiddleY))]).

    
jmethod('JcVectorCenterGenerator', i, jm_transform, [l_hashMap],
    [nop,
        do(send(this, jm_calculate, [l_hashMap])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [" dx: "]), jm_appendint, [fld(this, f_dx)]), jm_append, [" dy: "]), jm_appendint, [fld(this, f_dy)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)])),
        local(l_graphicItemArray, send(send(l_hashMap, jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(l_hashMap, jm_get, [idx(l_graphicItemArray, l_index)])),
            local(l_list, scall('JcVectorCenterGenerator', jm_translate, [send(send(l_item, jm_getPointsInterface, []), jm_getPoints, []), fld(this, f_dx), fld(this, f_dy)])),
            local(l_newPoints, new('JcPoints', [])),
            do(send(l_newPoints, jm_addPoints, [l_list])),
            do(send(l_item, jm_setPointsInterface, [l_newPoints]))])]).

    
jmethod('JcVectorCenterGenerator', i, jm_getInstance, [l_pointVector],
    [nop,
        try([
            local(l_size, send(l_pointVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_point, send(l_pointVector, jm_get, [l_index])),
                if(cmp(lt, send(l_point, jm_getX, []), fld(this, f_minX)), [
                    set(fld(this, f_minX), send(l_point, jm_getX, []))], []),
                if(cmp(gt, send(l_point, jm_getX, []), fld(this, f_maxX)), [
                    set(fld(this, f_maxX), send(l_point, jm_getX, []))], []),
                if(cmp(lt, send(l_point, jm_getY, []), fld(this, f_minY)), [
                    set(fld(this, f_minY), send(l_point, jm_getY, []))], []),
                if(cmp(gt, send(l_point, jm_getY, []), fld(this, f_maxY)), [
                    set(fld(this, f_maxY), send(l_point, jm_getY, []))], [])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e])),
            throw(l_e)])], none)]).

    
jmethod('JcVectorCenterGenerator', s, jm_translate, [l_list, l_x, l_y],
    [nop,
        local(l_graphicsPipe, new('JcBasicGraphicsPipeline', [l_list])),
        do(send(l_graphicsPipe, jm_createMatrix, [])),
        do(send(l_graphicsPipe, jm_translate, [l_x, l_y])),
        ret(send(l_graphicsPipe, jm_getMatrix, []))]).

    
jmethod('JcVectorCenterGenerator', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcVectorCenterGenerator', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcVectorCenterGenerator', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcVectorCenterGenerator', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

