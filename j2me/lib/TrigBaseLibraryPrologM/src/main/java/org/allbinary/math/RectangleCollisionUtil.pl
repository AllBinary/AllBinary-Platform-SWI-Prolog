% Generated Code Do Not Modify

jclass('JcRectangleCollisionUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.math', class).

jmethod('JcRectangleCollisionUtil', s, jclinit, [],
    [nop,
        set(sf('JcRectangleCollisionUtil', 'instance'), new('JcRectangleCollisionUtil', []))]).

    
jmethod('JcRectangleCollisionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRectangleCollisionUtil', 'instance'))]).

    
jmethod('JcRectangleCollisionUtil', s, jnew, [],
    [ret(alloc('JcRectangleCollisionUtil', jinit_JcRectangleCollisionUtil, [], false))]).

jmethod('JcRectangleCollisionUtil', i, jinit_JcRectangleCollisionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRectangleCollisionUtil', i, jm_isCollision, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2],
    [nop,
        if(or(or(or(cmp(ge, l_rect2X1, l_rectX2), cmp(ge, l_rect2Y1, l_rectY2)), cmp(le, l_rect2X2, l_rectX1)), cmp(le, l_rect2Y2, l_rectY1)), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcRectangleCollisionUtil', i, jm_isInside, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_x, l_y],
    [nop,
        if(or(or(or(cmp(ge, l_x, l_rectX2), cmp(ge, l_y, l_rectY2)), cmp(le, l_x, l_rectX1)), cmp(le, l_y, l_rectY1)), [
            ret(false)], [
            ret(true)])]).

