% Generated Code Do Not Modify

jclass('JcPathParser', 'JObject', [], [], [], 'org.allbinary.animation', class).

jmethod('JcPathParser', s, jclinit, [],
    [nop]).

jmethod('JcPathParser', s, jnew, [],
    [ret(alloc('JcPathParser', jinit_JcPathParser, [], false))]).

jmethod('JcPathParser', i, jinit_JcPathParser, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPathParser', s, jm_tokenize, [l_d],
    [nop,
        local(l_tokens, new('JcBasicArrayListD', [])),
        local(l_sb, new('JcStringBuffer', [])),
        for([local(l_i, 0)], cmp(lt, l_i, send(l_d, jm_length, [])), [do(pre(l_i, i, 1))], [
            local(l_c, send(l_d, jm_charAt, [l_i])),
            if(or(or(or(or(eq(l_c, 32), eq(l_c, 44)), eq(l_c, 9)), eq(l_c, 10)), eq(l_c, 13)), [
                if(cmp(gt, send(l_sb, jm_length, []), 0), [
                    do(send(l_tokens, jm_add, [send(l_sb, jm_toString, [])])),
                    do(send(l_sb, jm_setLength, [0]))], [])], [
                if(or(or(or(or(or(or(or(or(or(eq(l_c, 77), eq(l_c, 109)), eq(l_c, 76)), eq(l_c, 108)), eq(l_c, 86)), eq(l_c, 118)), eq(l_c, 67)), eq(l_c, 99)), eq(l_c, 90)), eq(l_c, 122)), [
                if(cmp(gt, send(l_sb, jm_length, []), 0), [
                    do(send(l_tokens, jm_add, [send(l_sb, jm_toString, [])])),
                    do(send(l_sb, jm_setLength, [0]))], []),
                do(send(l_tokens, jm_add, [chs(l_c)]))], [
                do(send(l_sb, jm_append, [chs(l_c)]))])])]),
        if(cmp(gt, send(l_sb, jm_length, []), 0), [
            do(send(l_tokens, jm_add, [send(l_sb, jm_toString, [])]))], []),
        local(l_res, newarr([send(l_tokens, jm_size, [])], null)),
        do(send(l_tokens, jm_toArrayType, [l_res])),
        ret(l_res)]).

    
jmethod('JcPathParser', s, jm_parsePath, [l_d, l_outX, l_outY, l_maxPoints],
    [nop,
        local(l_tokens, scall('JcPathParser', jm_tokenize, [l_d])),
        local(l_count, arr([0])),
        local(l_fixedPoint, scall('JcFixedPoint', jm_getInstance, [])),
        local(l_curX, 0),
        local(l_curY, 0),
        local(l_startX, 0),
        local(l_startY, 0),
        local(l_idx, 0),
        while(cmp(lt, l_idx, alen(l_tokens)), [
            local(l_tok, idx(l_tokens, post(l_idx, i, 1))),
            local(l_cmd, send(l_tok, jm_charAt, [0])),
            if(or(eq(l_cmd, 77), eq(l_cmd, 109)), [
                local(l_x, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                local(l_y, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                if(eq(l_cmd, 109), [
                    set(l_x, bin(i, add, l_x, l_curX)),
                    set(l_y, bin(i, add, l_y, l_curY))], []),
                set(l_curX, l_x),
                set(l_curY, l_y),
                set(l_startX, l_x),
                set(l_startY, l_y),
                set(idx(l_outX, idx(l_count, 0)), l_curX),
                set(idx(l_outY, idx(l_count, 0)), l_curY),
                do(pre(idx(l_count, 0), i, 1))], [
                if(or(eq(l_cmd, 76), eq(l_cmd, 108)), [
                local(l_x, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                local(l_y, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                if(eq(l_cmd, 108), [
                    set(l_x, bin(i, add, l_x, l_curX)),
                    set(l_y, bin(i, add, l_y, l_curY))], []),
                set(l_curX, l_x),
                set(l_curY, l_y),
                set(idx(l_outX, idx(l_count, 0)), l_curX),
                set(idx(l_outY, idx(l_count, 0)), l_curY),
                do(pre(idx(l_count, 0), i, 1))], [
                if(or(eq(l_cmd, 86), eq(l_cmd, 118)), [
                local(l_y, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                if(eq(l_cmd, 118), [
                    set(l_y, bin(i, add, l_y, l_curY))], []),
                set(l_curY, l_y),
                set(idx(l_outX, idx(l_count, 0)), l_curX),
                set(idx(l_outY, idx(l_count, 0)), l_curY),
                do(pre(idx(l_count, 0), i, 1))], [
                if(or(eq(l_cmd, 67), eq(l_cmd, 99)), [
                local(l_x1, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                local(l_y1, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                local(l_x2, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                local(l_y2, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                local(l_x3, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                local(l_y3, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                if(eq(l_cmd, 99), [
                    set(l_x1, bin(i, add, l_x1, l_curX)),
                    set(l_y1, bin(i, add, l_y1, l_curY)),
                    set(l_x2, bin(i, add, l_x2, l_curX)),
                    set(l_y2, bin(i, add, l_y2, l_curY)),
                    set(l_x3, bin(i, add, l_x3, l_curX)),
                    set(l_y3, bin(i, add, l_y3, l_curY))], []),
                do(send(scall('JcPGUtil', jm_getInstance, []), jm_flattenCubicBezier, [l_curX, l_curY, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints])),
                set(l_curX, l_x3),
                set(l_curY, l_y3)], [
                if(or(eq(l_cmd, 90), eq(l_cmd, 122)), [
                set(l_curX, l_startX),
                set(l_curY, l_startY),
                set(idx(l_outX, idx(l_count, 0)), l_curX),
                set(idx(l_outY, idx(l_count, 0)), l_curY),
                do(pre(idx(l_count, 0), i, 1))], [])])])])]),
            while(and(cmp(lt, l_idx, alen(l_tokens)), not(scall('JcPathParser', jm_isCommand, [idx(l_tokens, l_idx)]))), [
                if(or(or(or(eq(l_cmd, 77), eq(l_cmd, 109)), eq(l_cmd, 76)), eq(l_cmd, 108)), [
                    local(l_x, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                    local(l_y, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                    if(or(eq(l_cmd, 109), eq(l_cmd, 108)), [
                        set(l_x, bin(i, add, l_x, l_curX)),
                        set(l_y, bin(i, add, l_y, l_curY))], []),
                    set(l_curX, l_x),
                    set(l_curY, l_y),
                    set(idx(l_outX, idx(l_count, 0)), l_curX),
                    set(idx(l_outY, idx(l_count, 0)), l_curY),
                    do(pre(idx(l_count, 0), i, 1))], [
                    if(or(eq(l_cmd, 86), eq(l_cmd, 118)), [
                    local(l_y, send(l_fixedPoint, jm_toFixed, [scall('JcDouble', jm_parseDouble, [idx(l_tokens, post(l_idx, i, 1))])])),
                    if(eq(l_cmd, 118), [
                        set(l_y, bin(i, add, l_y, l_curY))], []),
                    set(l_curY, l_y),
                    set(idx(l_outX, idx(l_count, 0)), l_curX),
                    set(idx(l_outY, idx(l_count, 0)), l_curY),
                    do(pre(idx(l_count, 0), i, 1))], [])])])]),
        ret(idx(l_count, 0))]).

    
jmethod('JcPathParser', s, jm_isCommand, [l_tok],
    [nop,
        local(l_c, send(l_tok, jm_charAt, [0])),
        ret(cmp(ge, sendh("MmLlVvCcZz", jm_indexOf, [l_c], ['C']), 0))]).

