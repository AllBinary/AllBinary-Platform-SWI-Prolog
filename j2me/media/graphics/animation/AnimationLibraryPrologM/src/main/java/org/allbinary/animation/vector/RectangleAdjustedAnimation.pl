% Generated Code Do Not Modify

jclass('JcRectangleAdjustedAnimation', 'JcAnimation', ['JcColorCompositeInterface'], [f_width = 0, f_height = 0, f_offsetX = 0, f_offsetY = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcRectangleAdjustedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcRectangleAdjustedAnimation', s, jnew, [l_width, l_height, l_offsetX, l_offsetY, l_basicColor],
    [ret(alloc('JcRectangleAdjustedAnimation', jinit_JcRectangleAdjustedAnimation, [l_width, l_height, l_offsetX, l_offsetY, l_basicColor], false))]).

jmethod('JcRectangleAdjustedAnimation', i, jinit_JcRectangleAdjustedAnimation, [l_width, l_height, l_offsetX, l_offsetY, l_basicColor],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_width), l_width),
        set(fld(this, f_height), l_height),
        set(fld(this, f_offsetX), l_offsetX),
        set(fld(this, f_offsetY), l_offsetY),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawRect, [bin(i, add, l_x, fld(this, f_offsetX)), bin(i, add, l_y, fld(this, f_offsetY)), fld(this, f_width), fld(this, f_height)]))]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_setOffsetX, [l_offsetX],
    [nop,
        set(fld(this, f_offsetX), l_offsetX)]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_setOffsetY, [l_offsetY],
    [nop,
        set(fld(this, f_offsetY), l_offsetY)]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcAnimation', jm_getBasicColorP, []))]).

    
jmethod('JcRectangleAdjustedAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))], []),
        do(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))]).

