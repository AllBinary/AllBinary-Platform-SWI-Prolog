% Generated Code Do Not Modify

jclass('JcDrawVerticalStringUtil', 'JObject', [], [f_EMPTY_STRING = null, f_anchor = 0, f_charHeight = 0, f_offsetY = 0, f_offsetXArray = null], ['instance' = null], 'org.allbinary.graphics.draw', class).

jmethod('JcDrawVerticalStringUtil', s, jclinit, [],
    [nop,
        set(sf('JcDrawVerticalStringUtil', 'instance'), new('JcDrawVerticalStringUtil', []))]).

jmethod('JcDrawVerticalStringUtil', s, jnew, [],
    [ret(alloc('JcDrawVerticalStringUtil', jinit_JcDrawVerticalStringUtil, [], false))]).

jmethod('JcDrawVerticalStringUtil', i, jinit_JcDrawVerticalStringUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_offsetXArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY))]).

    
jmethod('JcDrawVerticalStringUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDrawVerticalStringUtil', 'instance'))]).

    
jmethod('JcDrawVerticalStringUtil', i, jm_updateMeasurement, [l_graphics, l_string],
    [nop,
        local(l_openGLFeatureUtil, scall('JcOpenGLFeatureUtil', jm_getInstance, [])),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_charHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_offsetY), 0),
        if(scall('JcJ2MEUtil', jm_isHTML, []), [
            set(fld(this, f_charHeight), bin(i, add, fld(this, f_charHeight), 1))], [
            if(send(l_openGLFeatureUtil, jm_isAnyThreed, []), [
            set(fld(this, f_charHeight), bin(i, add, fld(this, f_charHeight), 2)),
            if(scall('JcAndroidUtil', jm_isAndroid, []), [], [
                set(fld(this, f_offsetY), bin(i, add, 2, bin(i, div, bin(i, mul, fld(this, f_charHeight), 2), 3)))])], [])]),
        local(l_size, send(l_string, jm_length, [])),
        local(l_aChar, 0),
        local(l_offsetXArray, newarr([l_size], 0)),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_aChar, send(l_string, jm_charAt, [l_index])),
            if(send(l_openGLFeatureUtil, jm_isAnyThreed, []), [
                set(idx(l_offsetXArray, l_index), bin(i, div, sendh(l_font, jm_charWidth, [l_aChar], ['C']), 2))], [])]),
        set(fld(this, f_offsetXArray), l_offsetXArray)]).

    
jmethod('JcDrawVerticalStringUtil', i, jm_paintVerticle, [l_graphics, l_string, l_x, l_y, l_anchor],
    [nop,
        local(l_size, send(l_string, jm_length, [])),
        local(l_aChar, 0),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_aChar, send(l_string, jm_charAt, [l_index])),
            do(sendh(l_graphics, jm_drawChar, [l_aChar, bin(i, add, l_x, idx(fld(this, f_offsetXArray), l_index)), bin(i, add, bin(i, add, l_y, bin(i, mul, fld(this, f_charHeight), l_index)), fld(this, f_offsetY)), l_anchor], ['C', '_', '_', '_']))])]).

    
jmethod('JcDrawVerticalStringUtil', i, jm_drawCenterString, [l_graphics, l_string, l_offset, l_length, l_x, l_y],
    [nop,
        local(l_width, bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_substringWidth, [l_string, l_offset, l_length]), 1)),
        try([
            do(send(l_graphics, jm_drawSubstring, [l_string, l_offset, l_length, bin(i, sub, l_x, l_width), l_y, fld(this, f_anchor)]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Exception: stringLength: "]), jm_appendint, [send(l_string, jm_length, [])]), jm_append, [" offset: "]), jm_appendint, [l_offset]), jm_append, [" currentLength: "]), jm_appendint, [l_length]), jm_toString, []), this, "drawCenterString"]))])], none)]).

    
jmethod('JcDrawVerticalStringUtil', i, jm_drawCenterStrings, [l_graphics, l_stringArray, l_maxWidth, l_x, l_y],
    [nop,
        local(l_extraLines, 0),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_stringArray)), [do(pre(l_index, i, 1))], [
            local(l_string, idx(l_stringArray, l_index)),
            if(ne(l_string, fld(this, f_EMPTY_STRING)), [
                local(l_width, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [l_string])),
                local(l_minTotalLines, 1),
                if(cmp(gt, l_width, l_maxWidth), [
                    set(l_minTotalLines, bin(i, add, bin(i, div, l_width, l_maxWidth), 1))], []),
                local(l_linePortion, bin(i, div, send(l_string, jm_length, []), l_minTotalLines)),
                local(l_offset, 0),
                local(l_currentLength, l_linePortion),
                local(l_size, send(l_string, jm_length, [])),
                while(cmp(lt, l_offset, l_size), [
                    if(cmp(gt, bin(i, add, l_offset, l_currentLength), l_size), [
                        set(l_currentLength, bin(i, sub, l_size, l_offset))], []),
                    if(ne(bin(i, add, l_offset, l_currentLength), l_size), [
                        while(and(cmp(gt, l_currentLength, 0), ne(send(idx(l_stringArray, l_index), jm_charAt, [bin(i, add, l_offset, l_currentLength)]), 32)), [
                            do(pre(l_currentLength, i, -1))]),
                        if(cmp(le, l_currentLength, 4), [
                            set(l_currentLength, l_linePortion)], [])], []),
                    do(send(this, jm_drawCenterString, [l_graphics, l_string, l_offset, l_currentLength, l_x, bin(i, add, l_y, bin(i, mul, bin(i, add, l_index, post(l_extraLines, i, 1)), fld(this, f_charHeight)))])),
                    set(l_offset, bin(i, add, l_offset, l_currentLength)),
                    set(l_currentLength, l_linePortion)]),
                do(pre(l_extraLines, i, -1))], [])])]).

