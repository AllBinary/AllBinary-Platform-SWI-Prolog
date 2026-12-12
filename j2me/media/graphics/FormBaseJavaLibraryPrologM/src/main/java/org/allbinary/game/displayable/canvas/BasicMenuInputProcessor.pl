% Generated Code Do Not Modify

jclass('JcBasicMenuInputProcessor', 'JcPlayerGameInput', ['JcBaseMotionGestureEventListener'], [f_motionGestureEventList = null, f_canvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcBasicMenuInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, []))]).

    
jmethod('JcBasicMenuInputProcessor', s, jnew, [l_gameKeyEventList, l_playerInputId, l_gameCanvas],
    [ret(alloc('JcBasicMenuInputProcessor', jinit_JcBasicMenuInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas], false))]).

jmethod('JcBasicMenuInputProcessor', i, jinit_JcBasicMenuInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [l_gameKeyEventList, new('JcBasicArrayListD', []), l_playerInputId])),
        set(fld(this, f_motionGestureEventList), new('JcBasicArrayListD', [])),
        set(fld(this, f_canvas), sf('JcNullCanvas', 'NULL_CANVAS')),
        set(fld(this, f_canvas), l_gameCanvas)]).

    
jmethod('JcBasicMenuInputProcessor', i, jm_onMotionGestureEvent, [l_motionGestureEvent],
    [nop,
        do(send(fld(this, f_motionGestureEventList), jm_add, [l_motionGestureEvent]))]).

    
jmethod('JcBasicMenuInputProcessor', i, jm_onScrolledMotionGestureEvent, [l_motionGestureEvent],
    [nop]).

    
jmethod('JcBasicMenuInputProcessor', i, jm_setCanvas, [l_canvas],
    [nop,
        set(fld(this, f_canvas), l_canvas)]).

    
jmethod('JcBasicMenuInputProcessor', i, jm_getCanvas, [],
    [nop,
        ret(fld(this, f_canvas))]).

    
jmethod('JcBasicMenuInputProcessor', i, jm_processInputList, [],
    [nop,
        ret(neg(i, 1))]).

