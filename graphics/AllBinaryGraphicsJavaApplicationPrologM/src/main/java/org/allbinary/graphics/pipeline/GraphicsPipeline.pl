% Generated Code Do Not Modify

jclass('JcGraphicsPipeline', 'JcBasicGraphicsPipeline', [], [], [], 'org.allbinary.graphics.pipeline', class).

jmethod('JcGraphicsPipeline', s, jclinit, [],
    [nop,
        do(scall('JcBasicGraphicsPipeline', jclinit, []))]).

    
jmethod('JcGraphicsPipeline', s, jnew, [l_points],
    [ret(alloc('JcGraphicsPipeline', jinit_JcGraphicsPipeline, [l_points], false))]).

jmethod('JcGraphicsPipeline', i, jinit_JcGraphicsPipeline, [l_points],
    [nop,
        do(nv(this, 'JcBasicGraphicsPipeline', jinit_JcBasicGraphicsPipeline, [l_points]))]).

    
jmethod('JcGraphicsPipeline', i, jm_rotateTheta, [l_aTheta],
    [nop,
        local(l_newVector, new('JcBasicArrayListD', [])),
        local(l_size, send(fld(this, f_pointBasicArrayList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_secondPoint, send(fld(this, f_pointBasicArrayList), jm_get, [l_index])),
            local(l_secondX, bin(d, sub, bin(d, mul, conv(d, send(l_secondPoint, jm_getX, [])), rt(math_cos, [l_aTheta])), bin(d, mul, conv(d, send(l_secondPoint, jm_getY, [])), rt(math_sin, [l_aTheta])))),
            local(l_secondY, bin(d, add, bin(d, mul, conv(d, send(l_secondPoint, jm_getX, [])), rt(math_sin, [l_aTheta])), bin(d, mul, conv(d, send(l_secondPoint, jm_getY, [])), rt(math_cos, [l_aTheta])))),
            local(l_point, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [conv(i, l_secondX), conv(i, l_secondY)])),
            do(send(l_newVector, jm_add, [l_point]))]),
        set(fld(this, f_pointBasicArrayList), l_newVector)]).

