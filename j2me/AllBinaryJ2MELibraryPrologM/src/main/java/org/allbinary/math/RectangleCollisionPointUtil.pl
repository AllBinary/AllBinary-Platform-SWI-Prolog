% Generated Code Do Not Modify

jclass('JcRectangleCollisionPointUtil', 'JObject', [], [], [], 'org.allbinary.math', class).

jmethod('JcRectangleCollisionPointUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcRectangleCollisionPointUtil', s, jnew, [],
    [ret(alloc('JcRectangleCollisionPointUtil', jinit_JcRectangleCollisionPointUtil, [], false))]).

jmethod('JcRectangleCollisionPointUtil', i, jinit_JcRectangleCollisionPointUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRectangleCollisionPointUtil', s, jm_allPointsInside, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list],
    [nop,
        local(l_rectangleCollisionUtil, scall('JcRectangleCollisionUtil', jm_getInstance, [])),
        local(l_point, null),
        for([local(l_index, send(l_list, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_point, idx(fld(l_list, f_objectArray), l_index)),
            if(not(send(l_rectangleCollisionUtil, jm_isInside, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, send(l_point, jm_getX, []), send(l_point, jm_getY, [])])), [
                ret(false)], [])]),
        ret(true)]).

    
jmethod('JcRectangleCollisionPointUtil', s, jm_allPointsInsideCell, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list, l_xCellSize, l_yCellSize],
    [nop,
        local(l_rectangleCollisionUtil, scall('JcRectangleCollisionUtil', jm_getInstance, [])),
        local(l_point, null),
        for([local(l_index, send(l_list, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_point, idx(fld(l_list, f_objectArray), l_index)),
            if(not(send(l_rectangleCollisionUtil, jm_isInside, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, bin(i, mul, send(l_point, jm_getX, []), l_xCellSize), bin(i, mul, send(l_point, jm_getY, []), l_yCellSize)])), [
                ret(false)], [])]),
        ret(true)]).

