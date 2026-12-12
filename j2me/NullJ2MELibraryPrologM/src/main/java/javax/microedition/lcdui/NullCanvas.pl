% Generated Code Do Not Modify

jclass('JcNullCanvas', 'JcCanvas', [], [], ['NULL_CANVAS' = null], 'javax.microedition.lcdui', class).

jmethod('JcNullCanvas', s, jclinit, [],
    [nop,
        do(scall('JcCanvas', jclinit, [])),
        set(sf('JcNullCanvas', 'NULL_CANVAS'), new('JcNullCanvas', []))]).

    
jmethod('JcNullCanvas', s, jnew, [],
    [ret(alloc('JcNullCanvas', jinit_JcNullCanvas, [], false))]).

jmethod('JcNullCanvas', i, jinit_JcNullCanvas, [],
    [nop,
        do(nv(this, 'JcCanvas', jinit_JcCanvas, []))]).

    
jmethod('JcNullCanvas', i, jm_setFullScreenMode, [l_mode],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_sizeChanged, [l_w, l_h],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_getCommandStack, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullCanvas', i, jm_isCommand, [l_command],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullCanvas', i, jm_addCommand, [l_command],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_removeCommand, [l_command],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_removeAllCommands, [],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_setCommandListener, [l_l],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_getCustomCommandListener, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullCanvas', i, jm_isPaused, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullCanvas', i, jm_removePauseCommand, [],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_pause, [],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_unPause, [],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_process, [],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCanvas', jm_paint, [l_graphics]))], [])]).

    
jmethod('JcNullCanvas', i, jm_destroy, [],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_setPaused, [l_isPaused],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullCanvas', i, jm_pointerDragged, [l_x, l_y],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_pointerPressed, [l_x, l_y],
    [nop]).

    
jmethod('JcNullCanvas', i, jm_pointerReleased, [l_x, l_y],
    [nop]).

