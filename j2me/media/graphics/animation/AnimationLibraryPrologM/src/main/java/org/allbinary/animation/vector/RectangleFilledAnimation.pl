% Generated Code Do Not Modify

jclass('JcRectangleFilledAnimation', 'JcAnimation', ['JcColorCompositeInterface'], [f_widthP = 0, f_heightP = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcRectangleFilledAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcRectangleFilledAnimation', s, jnew, [l_width, l_height, l_basicColor],
    [ret(alloc('JcRectangleFilledAnimation', jinit_JcRectangleFilledAnimation, [l_width, l_height, l_basicColor], false))]).

jmethod('JcRectangleFilledAnimation', i, jinit_JcRectangleFilledAnimation, [l_width, l_height, l_basicColor],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_widthP), l_width),
        set(fld(this, f_heightP), l_height),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcRectangleFilledAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcRectangleFilledAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_fillRect, [l_x, l_y, fld(this, f_widthP), fld(this, f_heightP)]))]).

    
jmethod('JcRectangleFilledAnimation', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_widthP), l_width)]).

    
jmethod('JcRectangleFilledAnimation', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_heightP), l_height)]).

    
jmethod('JcRectangleFilledAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcAnimation', jm_getBasicColorP, []))]).

    
jmethod('JcRectangleFilledAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))], []),
        do(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))]).

