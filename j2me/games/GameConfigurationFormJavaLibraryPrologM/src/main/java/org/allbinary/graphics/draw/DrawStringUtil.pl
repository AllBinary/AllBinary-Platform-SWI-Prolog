% Generated Code Do Not Modify

jclass('JcDrawStringUtil', 'JObject', [], [f_EMPTY_STRING = null, f_anchor = 0], ['instance' = null], 'org.allbinary.graphics.draw', class).

jmethod('JcDrawStringUtil', s, jclinit, [],
    [nop,
        set(sf('JcDrawStringUtil', 'instance'), new('JcDrawStringUtil', []))]).

jmethod('JcDrawStringUtil', s, jnew, [],
    [ret(alloc('JcDrawStringUtil', jinit_JcDrawStringUtil, [], false))]).

jmethod('JcDrawStringUtil', i, jinit_JcDrawStringUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcDrawStringUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDrawStringUtil', 'instance'))]).

    
jmethod('JcDrawStringUtil', i, jm_drawCenterString, [l_graphics, l_string, l_offset, l_length, l_x, l_y],
    [nop,
        local(l_width, bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_substringWidth, [l_string, l_offset, l_length]), 1)),
        try([
            do(send(l_graphics, jm_drawSubstring, [l_string, l_offset, l_length, bin(i, sub, l_x, l_width), l_y, fld(this, f_anchor)]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Exception: stringLength: "]), jm_appendint, [send(l_string, jm_length, [])]), jm_append, [" offset: "]), jm_appendint, [l_offset]), jm_append, [" currentLength: "]), jm_appendint, [l_length]), jm_toString, []), this, "drawCenterString"]))])], none)]).

    
jmethod('JcDrawStringUtil', i, jm_drawCenterStrings, [l_graphics, l_stringArray, l_maxWidth, l_charHeight, l_x, l_y],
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
                    do(send(this, jm_drawCenterString, [l_graphics, l_string, l_offset, l_currentLength, l_x, bin(i, add, l_y, bin(i, mul, bin(i, add, l_index, post(l_extraLines, i, 1)), l_charHeight))])),
                    set(l_offset, bin(i, add, l_offset, l_currentLength)),
                    set(l_currentLength, l_linePortion)]),
                do(pre(l_extraLines, i, -1))], [])])]).

