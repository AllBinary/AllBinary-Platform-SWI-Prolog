% Generated Code Do Not Modify

jclass('JcVectorRotationGenerator', 'JObject', [], [f_logUtil = null, f_vectorAnimationUtil = null, f_angleFactory = null], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcVectorRotationGenerator', s, jclinit, [],
    [nop,
        set(sf('JcVectorRotationGenerator', 'instance'), new('JcVectorRotationGenerator', []))]).

    
jmethod('JcVectorRotationGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVectorRotationGenerator', 'instance'))]).

    
jmethod('JcVectorRotationGenerator', s, jnew, [],
    [ret(alloc('JcVectorRotationGenerator', jinit_JcVectorRotationGenerator, [], false))]).

jmethod('JcVectorRotationGenerator', i, jinit_JcVectorRotationGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_vectorAnimationUtil), scall('JcVectorAnimationUtil', jm_getInstance, [])),
        set(fld(this, f_angleFactory), scall('JcAngleFactory', jm_getInstance, []))]).

    
jmethod('JcVectorRotationGenerator', i, jm_getInstance, [l_vectorRotationInfo],
    [nop,
        ret(send(this, jm_getInstanceFrames, [send(l_vectorRotationInfo, jm_getWidth, []), send(l_vectorRotationInfo, jm_getHeight, []), send(l_vectorRotationInfo, jm_getPoints, []), send(l_vectorRotationInfo, jm_getTotalFrames, [])]))]).

    
jmethod('JcVectorRotationGenerator', i, jm_getInstanceFrames, [l_width, l_height, l_points, l_frames],
    [nop,
        try([
            local(l_totalAngle, fld(fld(this, f_angleFactory), f_TOTAL_ANGLE)),
            local(l_angleIncrement, bin(i, div, conv(i, l_totalAngle), l_frames)),
            local(l_pointsBasicArrayList, new('JcBasicArrayListS', [bin(i, div, conv(i, l_totalAngle), l_angleIncrement)])),
            local(l_pointBasicArrayList, new('JcBasicArrayListS', [alen(l_points)])),
            local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
            local(l_size, alen(l_points)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_pointBasicArrayList, jm_add, [send(l_pointFactory, jm_createXY, [idx(idx(l_points, l_index), 0), idx(idx(l_points, l_index), 1)])]))]),
            local(l_index, 0),
            while(cmp(lt, l_index, conv(i, l_totalAngle)), [
                do(send(l_pointsBasicArrayList, jm_add, [send(this, jm_getListAtAngle, [l_width, l_height, l_pointBasicArrayList, send(fld(this, f_angleFactory), jm_getAt, [l_index])])])),
                set(l_index, bin(i, add, l_index, l_angleIncrement))]),
            local(l_newPoints, send(fld(this, f_vectorAnimationUtil), jm_toAnimationArrayFromListOfPointListWithPointsPerFrame, [l_pointsBasicArrayList, send(l_pointBasicArrayList, jm_size, [])])),
            ret(l_newPoints)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY_ARRAY))])], none)]).

    
jmethod('JcVectorRotationGenerator', i, jm_getListAtAngle, [l_width, l_height, l_pointBasicArrayList, l_angle],
    [nop,
        local(l_graphicsPipe, new('JcBasicGraphicsPipeline', [l_pointBasicArrayList])),
        do(send(l_graphicsPipe, jm_createMatrix, [])),
        do(send(l_graphicsPipe, jm_translate, [neg(i, bin(i, shr, l_width, 1)), neg(i, bin(i, shr, l_height, 1))])),
        do(send(l_graphicsPipe, jm_rotateToAngle, [l_angle])),
        do(send(l_graphicsPipe, jm_translate, [bin(i, shr, l_width, 1), bin(i, shr, l_height, 1)])),
        ret(send(l_graphicsPipe, jm_getMatrix, []))]).

