% Generated Code Do Not Modify

jclass('JcPGUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcPGUtil', s, jclinit, [],
    [nop,
        set(sf('JcPGUtil', 'instance'), new('JcPGUtil', []))]).

jmethod('JcPGUtil', s, jnew, [],
    [ret(alloc('JcPGUtil', jinit_JcPGUtil, [], false))]).

jmethod('JcPGUtil', i, jinit_JcPGUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPGUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPGUtil', 'instance'))]).

    
jmethod('JcPGUtil', i, jm_flattenCubicBezier, [l_x0, l_y0, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints],
    [nop,
        local(l_fixedPoint, scall('JcFixedPoint', jm_getInstance, [])),
        local(l_steps, 10),
        for([local(l_i, 1)], cmp(le, l_i, l_steps), [do(pre(l_i, i, 1))], [
            local(l_t, send(l_fixedPoint, jm_div, [send(l_fixedPoint, jm_toFixed, [conv(d, l_i)]), send(l_fixedPoint, jm_toFixed, [l_steps])])),
            local(l_mt, bin(i, sub, fld(l_fixedPoint, f_ONE), l_t)),
            local(l_mt3, send(l_fixedPoint, jm_mul, [send(l_fixedPoint, jm_mul, [l_mt, l_mt]), l_mt])),
            local(l_mt2t3, bin(i, mul, 3, send(l_fixedPoint, jm_mul, [send(l_fixedPoint, jm_mul, [l_mt, l_mt]), l_t]))),
            local(l_mtt23, bin(i, mul, 3, send(l_fixedPoint, jm_mul, [send(l_fixedPoint, jm_mul, [l_mt, l_t]), l_t]))),
            local(l_t3, send(l_fixedPoint, jm_mul, [send(l_fixedPoint, jm_mul, [l_t, l_t]), l_t])),
            local(l_x, bin(i, add, bin(i, add, bin(i, add, send(l_fixedPoint, jm_mul, [l_mt3, l_x0]), send(l_fixedPoint, jm_mul, [l_mt2t3, l_x1])), send(l_fixedPoint, jm_mul, [l_mtt23, l_x2])), send(l_fixedPoint, jm_mul, [l_t3, l_x3]))),
            local(l_y, bin(i, add, bin(i, add, bin(i, add, send(l_fixedPoint, jm_mul, [l_mt3, l_y0]), send(l_fixedPoint, jm_mul, [l_mt2t3, l_y1])), send(l_fixedPoint, jm_mul, [l_mtt23, l_y2])), send(l_fixedPoint, jm_mul, [l_t3, l_y3]))),
            if(cmp(lt, idx(l_count, 0), l_maxPoints), [
                set(idx(l_outX, idx(l_count, 0)), l_x),
                set(idx(l_outY, idx(l_count, 0)), l_y),
                do(pre(idx(l_count, 0), i, 1))], [])])]).

