% Generated Code Do Not Modify

jclass('JcHighScoresCanvasInputProcessor', 'JcPlayerGameInput', [], [f_highScoresCanvas = null], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresCanvasInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, []))]).

    
jmethod('JcHighScoresCanvasInputProcessor', s, jnew, [l_highScoresCanvas],
    [ret(alloc('JcHighScoresCanvasInputProcessor', jinit_JcHighScoresCanvasInputProcessor, [l_highScoresCanvas], false))]).

jmethod('JcHighScoresCanvasInputProcessor', i, jinit_JcHighScoresCanvasInputProcessor, [l_highScoresCanvas],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [new('JcBasicArrayListD', []), new('JcBasicArrayListD', []), neg(i, 1)])),
        set(fld(this, f_highScoresCanvas), l_highScoresCanvas)]).

    
jmethod('JcHighScoresCanvasInputProcessor', i, jm_open, [],
    [nop]).

    
jmethod('JcHighScoresCanvasInputProcessor', i, jm_close, [],
    [nop]).

    
jmethod('JcHighScoresCanvasInputProcessor', i, jm_onPressGameKeyEvent, [l_gameKeyEvent],
    [nop,
        if(any([and(ne(l_gameKeyEvent, null), not(inst(l_gameKeyEvent, 'JcGameKeyEvent')))]), [ret(sup(this, 'JcPlayerGameInput', jm_onPressGameKeyEvent, [l_gameKeyEvent]))], []),
        do(sup(this, 'JcPlayerGameInput', jm_onPressGameKeyEvent, [l_gameKeyEvent])),
        do(send(this, jm_update, []))]).

    
jmethod('JcHighScoresCanvasInputProcessor', i, jm_onDownGameKeyEvent, [l_gameKeyEvent],
    [nop,
        if(any([and(ne(l_gameKeyEvent, null), not(inst(l_gameKeyEvent, 'JcGameKeyEvent')))]), [ret(sup(this, 'JcPlayerGameInput', jm_onDownGameKeyEvent, [l_gameKeyEvent]))], []),
        do(sup(this, 'JcPlayerGameInput', jm_onDownGameKeyEvent, [l_gameKeyEvent])),
        do(send(this, jm_update, []))]).

    
jmethod('JcHighScoresCanvasInputProcessor', i, jm_onUpGameKeyEvent, [l_gameKeyEvent],
    [nop,
        if(any([and(ne(l_gameKeyEvent, null), not(inst(l_gameKeyEvent, 'JcGameKeyEvent')))]), [ret(sup(this, 'JcPlayerGameInput', jm_onUpGameKeyEvent, [l_gameKeyEvent]))], []),
        do(sup(this, 'JcPlayerGameInput', jm_onUpGameKeyEvent, [l_gameKeyEvent])),
        do(send(this, jm_update, []))]).

    
jmethod('JcHighScoresCanvasInputProcessor', i, jm_paint, [l_graphics],
    [nop]).

    
jmethod('JcHighScoresCanvasInputProcessor', i, jm_getHighScoresCanvas, [],
    [nop,
        ret(fld(this, f_highScoresCanvas))]).

