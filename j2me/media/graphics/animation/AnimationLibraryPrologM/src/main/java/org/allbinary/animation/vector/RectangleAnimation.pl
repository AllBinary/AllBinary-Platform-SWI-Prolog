% Generated Code Do Not Modify

jclass('JcRectangleAnimation', 'JcAnimation', ['JcColorCompositeInterface'], [f_width = 0, f_height = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcRectangleAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcRectangleAnimation', s, jnew, [l_width, l_height, l_basicColor],
    [ret(alloc('JcRectangleAnimation', jinit_JcRectangleAnimation, [l_width, l_height, l_basicColor], false))]).

jmethod('JcRectangleAnimation', i, jinit_JcRectangleAnimation, [l_width, l_height, l_basicColor],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_width), l_width),
        set(fld(this, f_height), l_height),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcRectangleAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcRectangleAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawRect, [l_x, l_y, fld(this, f_width), fld(this, f_height)]))]).

    
jmethod('JcRectangleAnimation', i, jm_setWidth, [l_width],
    [nop,
        set(fld(this, f_width), l_width)]).

    
jmethod('JcRectangleAnimation', i, jm_setHeight, [l_height],
    [nop,
        set(fld(this, f_height), l_height)]).

    
jmethod('JcRectangleAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcAnimation', jm_getBasicColorP, []))]).

    
jmethod('JcRectangleAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))], []),
        do(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))]).

