% Generated Code Do Not Modify

jclass('JcBasicGraphicsPipeline', 'JObject', [], [f_pointBasicArrayList = null, f_noDecimalTrigTable = null], [], 'org.allbinary.graphics.pipeline', class).

jmethod('JcBasicGraphicsPipeline', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicGraphicsPipeline', s, jnew, [l_points],
    [ret(alloc('JcBasicGraphicsPipeline', jinit_JcBasicGraphicsPipeline, [l_points], false))]).

jmethod('JcBasicGraphicsPipeline', i, jinit_JcBasicGraphicsPipeline, [l_points],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_noDecimalTrigTable), scall('JcNoDecimalTrigTable', jm_getInstance, [])),
        set(fld(this, f_pointBasicArrayList), l_points)]).

    
jmethod('JcBasicGraphicsPipeline', i, jm_setInitMatrix, [l_points],
    [nop,
        set(fld(this, f_pointBasicArrayList), l_points)]).

    
jmethod('JcBasicGraphicsPipeline', i, jm_createMatrix, [],
    [nop]).

    
jmethod('JcBasicGraphicsPipeline', i, jm_translate, [l_x, l_y],
    [nop,
        local(l_newBasicArrayList, new('JcBasicArrayListD', [])),
        local(l_size, send(fld(this, f_pointBasicArrayList), jm_size, [])),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_secondPoint, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_secondPoint, idx(fld(fld(this, f_pointBasicArrayList), f_objectArray), l_index)),
            if(ne(send(l_secondPoint, jm_getX, []), 1000), [
                do(send(l_newBasicArrayList, jm_add, [send(l_pointFactory, jm_createXY, [bin(i, add, send(l_secondPoint, jm_getX, []), l_x), bin(i, add, send(l_secondPoint, jm_getY, []), l_y)])]))], [
                do(send(l_newBasicArrayList, jm_add, [l_secondPoint]))])]),
        set(fld(this, f_pointBasicArrayList), l_newBasicArrayList)]).

    
jmethod('JcBasicGraphicsPipeline', i, jm_rotateToAngle, [l_angle],
    [nop,
        do(send(this, jm_rotate, [conv(i, send(l_angle, jm_getValue, []))]))]).

    
jmethod('JcBasicGraphicsPipeline', i, jm_rotate, [l_angle],
    [nop,
        local(l_newBasicArrayList, new('JcBasicArrayListD', [])),
        local(l_secondPoint, null),
        local(l_y, 0),
        local(l_secondX, 0),
        local(l_secondY, 0),
        local(l_point, null),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_size, send(fld(this, f_pointBasicArrayList), jm_size, [])),
        local(l_sin, 0),
        local(l_cos, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_secondPoint, idx(fld(fld(this, f_pointBasicArrayList), f_objectArray), l_index)),
            if(ne(send(l_secondPoint, jm_getX, []), 1000), [
                set(l_sin, send(fld(this, f_noDecimalTrigTable), jm_sin, [l_angle])),
                set(l_cos, send(fld(this, f_noDecimalTrigTable), jm_cos, [l_angle])),
                set(l_y, bin(l, mul, conv(l, send(l_secondPoint, jm_getY, [])), l_sin)),
                set(l_secondX, bin(l, sub, bin(l, mul, conv(l, send(l_secondPoint, jm_getX, [])), l_cos), l_y)),
                set(l_secondY, bin(l, add, bin(l, mul, conv(l, send(l_secondPoint, jm_getX, [])), l_sin), bin(l, mul, conv(l, send(l_secondPoint, jm_getY, [])), l_cos))),
                set(l_point, send(l_pointFactory, jm_createXY, [bin(i, div, conv(i, l_secondX), 10000), bin(i, div, conv(i, l_secondY), 10000)])),
                do(send(l_newBasicArrayList, jm_add, [l_point]))], [
                do(send(l_newBasicArrayList, jm_add, [l_secondPoint]))])]),
        set(fld(this, f_pointBasicArrayList), l_newBasicArrayList)]).

    
jmethod('JcBasicGraphicsPipeline', i, jm_mirror, [l_width],
    [nop,
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_halfWidth, bin(i, shr, l_width, 1)),
        local(l_newBasicArrayList, new('JcBasicArrayListD', [])),
        local(l_secondPoint, null),
        local(l_newX, 0),
        local(l_point, null),
        local(l_size, send(fld(this, f_pointBasicArrayList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_secondPoint, idx(fld(fld(this, f_pointBasicArrayList), f_objectArray), l_index)),
            if(ne(send(l_secondPoint, jm_getX, []), 1000), [
                set(l_newX, 0),
                if(cmp(gt, send(l_secondPoint, jm_getX, []), l_halfWidth), [
                    set(l_newX, bin(i, sub, l_halfWidth, bin(i, sub, send(l_secondPoint, jm_getX, []), l_halfWidth)))], [
                    set(l_newX, bin(i, add, l_halfWidth, bin(i, sub, l_halfWidth, send(l_secondPoint, jm_getX, []))))]),
                set(l_point, send(l_pointFactory, jm_createXY, [l_newX, send(l_secondPoint, jm_getY, [])])),
                do(send(l_newBasicArrayList, jm_add, [l_point]))], [
                do(send(l_newBasicArrayList, jm_add, [l_secondPoint]))])]),
        set(fld(this, f_pointBasicArrayList), l_newBasicArrayList)]).

    
jmethod('JcBasicGraphicsPipeline', i, jm_getMatrix, [],
    [nop,
        ret(fld(this, f_pointBasicArrayList))]).

