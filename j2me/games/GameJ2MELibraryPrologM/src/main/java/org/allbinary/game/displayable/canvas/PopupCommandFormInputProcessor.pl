% Generated Code Do Not Modify

jclass('JcPopupCommandFormInputProcessor', 'JcCommandFormInputProcessor', [], [], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcPopupCommandFormInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcCommandFormInputProcessor', jclinit, []))]).

    
jmethod('JcPopupCommandFormInputProcessor', s, jnew, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form, l_popupMenuInputProcessor],
    [ret(alloc('JcPopupCommandFormInputProcessor', jinit_JcPopupCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form, l_popupMenuInputProcessor], false))]).

jmethod('JcPopupCommandFormInputProcessor', i, jinit_JcPopupCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form, l_popupMenuInputProcessor],
    [nop,
        do(nv(this, 'JcCommandFormInputProcessor', jinit_JcCommandFormInputProcessor, [l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form]))]).

    
jmethod('JcPopupCommandFormInputProcessor', i, jm_processInput, [l_key],
    [nop,
        ret(sup(this, 'JcCommandFormInputProcessor', jm_processInput, [l_key]))]).

    
jmethod('JcPopupCommandFormInputProcessor', i, jm_processMotionInput, [l_motionGestureEvent],
    [nop,
        if(any([and(ne(l_motionGestureEvent, null), not(inst(l_motionGestureEvent, 'JcMotionGestureEvent')))]), [ret(sup(this, 'JcCommandFormInputProcessor', jm_processMotionInput, [l_motionGestureEvent]))], []),
        do(sup(this, 'JcCommandFormInputProcessor', jm_processMotionInput, [l_motionGestureEvent]))]).

