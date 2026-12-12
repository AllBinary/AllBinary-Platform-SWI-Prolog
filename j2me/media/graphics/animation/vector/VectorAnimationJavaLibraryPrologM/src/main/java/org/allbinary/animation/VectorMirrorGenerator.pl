% Generated Code Do Not Modify

jclass('JcVectorMirrorGenerator', 'JObject', [], [f_logUtil = null, f_vectorAnimationUtil = null], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcVectorMirrorGenerator', s, jclinit, [],
    [nop,
        set(sf('JcVectorMirrorGenerator', 'instance'), new('JcVectorMirrorGenerator', []))]).

    
jmethod('JcVectorMirrorGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVectorMirrorGenerator', 'instance'))]).

    
jmethod('JcVectorMirrorGenerator', s, jnew, [],
    [ret(alloc('JcVectorMirrorGenerator', jinit_JcVectorMirrorGenerator, [], false))]).

jmethod('JcVectorMirrorGenerator', i, jinit_JcVectorMirrorGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_vectorAnimationUtil), scall('JcVectorAnimationUtil', jm_getInstance, []))]).

    
jmethod('JcVectorMirrorGenerator', i, jm_getInstance, [l_points, l_width],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['[', 'I'], ['L:JcBasicArrayList', 'I']], [l_points, l_width]))]).

jmethod('JcVectorMirrorGenerator', i, jm_getInstance__1, [l_points, l_width],
    [nop,
        try([
            local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
            local(l_pointBasicArrayList, null),
            local(l_nextPoints, null),
            local(l_size2, 0),
            local(l_size, alen(l_points)),
            local(l_pointsBasicArrayList, new('JcBasicArrayListS', [l_size])),
            for([local(l_frame, 0)], cmp(lt, l_frame, l_size), [do(pre(l_frame, i, 1))], [
                set(l_nextPoints, idx(l_points, l_frame)),
                set(l_size2, alen(l_nextPoints)),
                set(l_pointBasicArrayList, new('JcBasicArrayListS', [l_size2])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
                    do(send(l_pointBasicArrayList, jm_add, [send(l_pointFactory, jm_createXY, [idx(idx(l_nextPoints, l_index), 0), idx(idx(l_nextPoints, l_index), 1)])]))]),
                do(send(l_pointsBasicArrayList, jm_add, [l_pointBasicArrayList]))]),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_points)), [do(pre(l_index, i, 1))], [
                do(send(l_pointsBasicArrayList, jm_add, [send(this, jm_getInstance, [idx(fld(l_pointsBasicArrayList, f_objectArray), l_index), l_width])]))]),
            local(l_newPoints, send(fld(this, f_vectorAnimationUtil), jm_toAnimationArrayFromListOfPointList, [l_pointsBasicArrayList])),
            ret(l_newPoints)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY_ARRAY))])], none)]).

    
jmethod('JcVectorMirrorGenerator', i, jm_getInstance__2, [l_pointBasicArrayList, l_width],
    [nop,
        local(l_graphicsPipe, new('JcBasicGraphicsPipeline', [l_pointBasicArrayList])),
        do(send(l_graphicsPipe, jm_createMatrix, [])),
        do(send(l_graphicsPipe, jm_mirror, [l_width])),
        ret(send(l_graphicsPipe, jm_getMatrix, []))]).

