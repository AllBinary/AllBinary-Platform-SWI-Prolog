% Generated Code Do Not Modify

jclass('JcPointsUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.vector', class).

jmethod('JcPointsUtil', s, jclinit, [],
    [nop,
        set(sf('JcPointsUtil', 'instance'), new('JcPointsUtil', []))]).

jmethod('JcPointsUtil', s, jnew, [],
    [ret(alloc('JcPointsUtil', jinit_JcPointsUtil, [], false))]).

jmethod('JcPointsUtil', i, jinit_JcPointsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPointsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPointsUtil', 'instance'))]).

    
jmethod('JcPointsUtil', i, jm_adjustXY, [l_points, l_x, l_y],
    [nop,
        local(l_size, alen(l_points)),
        local(l_newPoints, newarr([l_size, 0, 0], 0)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_size2, alen(idx(l_points, l_index))),
            set(idx(l_newPoints, l_index), newarr([l_size2, 2], 0)),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                if(ne(idx(idx(idx(l_points, l_index), l_index2), 0), 1000), [
                    set(idx(idx(idx(l_newPoints, l_index), l_index2), 0), bin(i, add, idx(idx(idx(l_points, l_index), l_index2), 0), l_x)),
                    set(idx(idx(idx(l_newPoints, l_index), l_index2), 1), bin(i, add, idx(idx(idx(l_points, l_index), l_index2), 1), l_y))], [
                    set(idx(idx(idx(l_newPoints, l_index), l_index2), 0), 1000),
                    set(idx(idx(idx(l_newPoints, l_index), l_index2), 1), 1000)])])]),
        ret(l_newPoints)]).

    
jmethod('JcPointsUtil', i, jm_adjust, [l_points, l_both],
    [nop,
        ret(send(this, jm_adjust, [l_points, l_both, l_both]))]).

    
jmethod('JcPointsUtil', i, jm_adjust, [l_points, l_x, l_y],
    [nop,
        local(l_newPoints, newarr([alen(l_points), 2], 0)),
        for([local(l_index2, 0)], cmp(lt, l_index2, alen(l_points)), [do(pre(l_index2, i, 1))], [
            if(ne(idx(idx(l_points, l_index2), 0), 1000), [
                set(idx(idx(l_newPoints, l_index2), 0), bin(i, add, idx(idx(l_points, l_index2), 0), l_x)),
                set(idx(idx(l_newPoints, l_index2), 1), bin(i, add, idx(idx(l_points, l_index2), 1), l_y))], [
                set(idx(idx(l_newPoints, l_index2), 0), 1000),
                set(idx(idx(l_newPoints, l_index2), 1), 1000)])]),
        ret(l_newPoints)]).

