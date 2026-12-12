% Generated Code Do Not Modify

jclass('JcRectangleCollisionUtil', 'JObject', [], [], [], 'org.allbinary.collision', class).

jmethod('JcRectangleCollisionUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcRectangleCollisionUtil', s, jnew, [],
    [ret(alloc('JcRectangleCollisionUtil', jinit_JcRectangleCollisionUtil, [], false))]).

jmethod('JcRectangleCollisionUtil', i, jinit_JcRectangleCollisionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRectangleCollisionUtil', s, jm_isCollision, [l_rectangle, l_point],
    [ret(overload(static('JcRectangleCollisionUtil'), [jm_isCollision__1, jm_isCollision__2], [['L:JcRectangle', 'L:JcGPoint'], ['L:JcRectangle', 'L:JcRectangle']], [l_rectangle, l_point]))]).

jmethod('JcRectangleCollisionUtil', s, jm_isCollision__1, [l_rectangle, l_point],
    [nop,
        if(or(or(or(cmp(gt, send(l_point, jm_getX, []), bin(i, add, fld(l_rectangle, f_x), send(l_rectangle, jm_getWidth, []))), cmp(gt, send(l_point, jm_getY, []), bin(i, add, fld(l_rectangle, f_y), send(l_rectangle, jm_getHeight, [])))), cmp(lt, send(l_point, jm_getX, []), fld(l_rectangle, f_x))), cmp(lt, send(l_point, jm_getY, []), fld(l_rectangle, f_y))), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcRectangleCollisionUtil', s, jm_isCollision__2, [l_rectangle1, l_rectangle2],
    [nop,
        ret(scall('JcRectangleCollisionUtil', jm_isCollision, [fld(l_rectangle1, f_x), fld(l_rectangle1, f_y), bin(i, add, fld(l_rectangle1, f_x), fld(l_rectangle1, f_width)), bin(i, add, fld(l_rectangle1, f_y), fld(l_rectangle1, f_height)), fld(l_rectangle2, f_x), fld(l_rectangle2, f_y), bin(i, add, fld(l_rectangle2, f_x), fld(l_rectangle2, f_width)), bin(i, add, fld(l_rectangle2, f_y), fld(l_rectangle2, f_height))]))]).

    
jmethod('JcRectangleCollisionUtil', s, jm_isCollision, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2],
    [nop,
        if(or(or(or(cmp(ge, l_rect2X1, l_rectX2), cmp(ge, l_rect2Y1, l_rectY2)), cmp(le, l_rect2X2, l_rectX1)), cmp(le, l_rect2Y2, l_rectY1)), [
            ret(false)], [
            ret(true)])]).

