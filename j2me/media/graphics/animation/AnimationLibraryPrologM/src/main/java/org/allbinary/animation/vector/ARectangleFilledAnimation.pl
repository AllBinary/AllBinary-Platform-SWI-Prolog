% Generated Code Do Not Modify

jclass('JcARectangleFilledAnimation', 'JcRectangleFilledAnimation', [], [f_x = 0, f_y = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcARectangleFilledAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRectangleFilledAnimation', jclinit, []))]).

    
jmethod('JcARectangleFilledAnimation', s, jnew, [],
    [ret(alloc('JcARectangleFilledAnimation', jinit_JcARectangleFilledAnimation, [], false))]).

jmethod('JcARectangleFilledAnimation', i, jinit_JcARectangleFilledAnimation, [],
    [nop,
        do(nv(this, 'JcRectangleFilledAnimation', jinit_JcRectangleFilledAnimation, [0, 0, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK)]))]).

    
jmethod('JcARectangleFilledAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcARectangleFilledAnimation', i, jm_paintXY, [l_graphics, l_unusedX, l_unusedY],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcRectangleFilledAnimation', jm_paintXY, [l_graphics, l_unusedX, l_unusedY]))], []),
        do(sup(this, 'JcRectangleFilledAnimation', jm_paintXY, [l_graphics, fld(this, f_x), fld(this, f_y)]))]).

