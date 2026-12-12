% Generated Code Do Not Modify

jclass('JcCircleAnimation', 'JcAnimation', ['JcColorCompositeInterface'], [f_TOTAL_ANGLE = 0, f_width = 0, f_height = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcCircleAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcCircleAnimation', s, jnew, [l_width, l_height, l_basicColor],
    [ret(alloc('JcCircleAnimation', jinit_JcCircleAnimation, [l_width, l_height, l_basicColor], false))]).

jmethod('JcCircleAnimation', i, jinit_JcCircleAnimation, [l_width, l_height, l_basicColor],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_TOTAL_ANGLE), conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE))),
        set(fld(this, f_width), l_width),
        set(fld(this, f_height), l_height),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcCircleAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcCircleAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawArc, [l_x, l_y, fld(this, f_width), fld(this, f_height), 0, fld(this, f_TOTAL_ANGLE)]))]).

    
jmethod('JcCircleAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcAnimation', jm_getBasicColorP, []))]).

    
jmethod('JcCircleAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))], []),
        do(sup(this, 'JcAnimation', jm_setBasicColorP, [l_basicColor]))]).

