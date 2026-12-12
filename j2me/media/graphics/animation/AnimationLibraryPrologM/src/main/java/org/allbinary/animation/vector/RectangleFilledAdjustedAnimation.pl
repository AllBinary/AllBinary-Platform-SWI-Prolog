% Generated Code Do Not Modify

jclass('JcRectangleFilledAdjustedAnimation', 'JcRectangleFilledAnimation', ['JcColorCompositeInterface'], [f_offsetX = 0, f_offsetY = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcRectangleFilledAdjustedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRectangleFilledAnimation', jclinit, []))]).

    
jmethod('JcRectangleFilledAdjustedAnimation', s, jnew, [l_width, l_height, l_offsetX, l_offsetY, l_basicColor],
    [ret(alloc('JcRectangleFilledAdjustedAnimation', jinit_JcRectangleFilledAdjustedAnimation, [l_width, l_height, l_offsetX, l_offsetY, l_basicColor], false))]).

jmethod('JcRectangleFilledAdjustedAnimation', i, jinit_JcRectangleFilledAdjustedAnimation, [l_width, l_height, l_offsetX, l_offsetY, l_basicColor],
    [nop,
        do(nv(this, 'JcRectangleFilledAnimation', jinit_JcRectangleFilledAnimation, [l_width, l_height, l_basicColor])),
        set(fld(this, f_offsetX), l_offsetX),
        set(fld(this, f_offsetY), l_offsetY),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcRectangleFilledAdjustedAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcRectangleFilledAdjustedAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcRectangleFilledAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        do(sup(this, 'JcRectangleFilledAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_offsetX)), bin(i, add, l_y, fld(this, f_offsetY))]))]).

    
jmethod('JcRectangleFilledAdjustedAnimation', i, jm_setOffsetX, [l_offsetX],
    [nop,
        set(fld(this, f_offsetX), l_offsetX)]).

    
jmethod('JcRectangleFilledAdjustedAnimation', i, jm_setOffsetY, [l_offsetY],
    [nop,
        set(fld(this, f_offsetY), l_offsetY)]).

    
jmethod('JcRectangleFilledAdjustedAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcRectangleFilledAnimation', jm_getBasicColorP, []))]).

    
jmethod('JcRectangleFilledAdjustedAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcRectangleFilledAnimation', jm_setBasicColorP, [l_basicColor]))], []),
        do(sup(this, 'JcRectangleFilledAnimation', jm_setBasicColorP, [l_basicColor]))]).

