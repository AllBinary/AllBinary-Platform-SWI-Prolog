% Generated Code Do Not Modify

jclass('JcVectorAnimationUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcVectorAnimationUtil', s, jclinit, [],
    [nop,
        set(sf('JcVectorAnimationUtil', 'instance'), new('JcVectorAnimationUtil', []))]).

    
jmethod('JcVectorAnimationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVectorAnimationUtil', 'instance'))]).

    
jmethod('JcVectorAnimationUtil', s, jnew, [],
    [ret(alloc('JcVectorAnimationUtil', jinit_JcVectorAnimationUtil, [], false))]).

jmethod('JcVectorAnimationUtil', i, jinit_JcVectorAnimationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcVectorAnimationUtil', i, jm_toAnimationArrayFromListOfPointListWithPointsPerFrame, [l_vector, l_pointsPerFrame],
    [nop,
        local(l_size, send(l_vector, jm_size, [])),
        local(l_points, newarr([l_size, l_pointsPerFrame, 2], 0)),
        local(l_nextBasicArrayList, null),
        local(l_framePoints, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextBasicArrayList, idx(fld(l_vector, f_objectArray), l_index)),
            set(l_framePoints, send(this, jm_toFrameArrayFromPointBasicArrayList, [l_nextBasicArrayList])),
            for([local(l_pointIndex, 0)], cmp(lt, l_pointIndex, alen(l_framePoints)), [do(pre(l_pointIndex, i, 1))], [
                set(idx(idx(idx(l_points, l_index), l_pointIndex), 0), idx(idx(l_framePoints, l_pointIndex), 0)),
                set(idx(idx(idx(l_points, l_index), l_pointIndex), 1), idx(idx(l_framePoints, l_pointIndex), 1))])]),
        ret(l_points)]).

    
jmethod('JcVectorAnimationUtil', i, jm_toAnimationArrayFromListOfPointList, [l_vector],
    [nop,
        local(l_size, send(l_vector, jm_size, [])),
        local(l_points, newarr([l_size, 0, 0], 0)),
        local(l_nextBasicArrayList, null),
        local(l_framePoints, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextBasicArrayList, idx(fld(l_vector, f_objectArray), l_index)),
            set(l_framePoints, send(this, jm_toFrameArrayFromPointBasicArrayList, [l_nextBasicArrayList])),
            set(idx(l_points, l_index), newarr([alen(l_framePoints), 2], 0)),
            for([local(l_pointIndex, 0)], cmp(lt, l_pointIndex, alen(l_framePoints)), [do(pre(l_pointIndex, i, 1))], [
                set(idx(idx(idx(l_points, l_index), l_pointIndex), 0), idx(idx(l_framePoints, l_pointIndex), 0)),
                set(idx(idx(idx(l_points, l_index), l_pointIndex), 1), idx(idx(l_framePoints, l_pointIndex), 1))])]),
        ret(l_points)]).

    
jmethod('JcVectorAnimationUtil', i, jm_toFrameArrayFromPointBasicArrayList, [l_list],
    [nop,
        local(l_points, newarr([send(l_list, jm_size, []), 2], 0)),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextPoint, idx(fld(l_list, f_objectArray), l_index)),
            set(idx(idx(l_points, l_index), 0), send(l_nextPoint, jm_getX, [])),
            set(idx(idx(l_points, l_index), 1), send(l_nextPoint, jm_getY, []))]),
        ret(l_points)]).

