% Generated Code Do Not Modify

jclass('JcMotionGestureConfiguration', 'JObject', [], [f_diagonalMotionGestureAllowed = false, f_diagonalTolerance = 0, f_minimumMotionGesture = 0, f_button = null, f_color = null, f_executingActions = false, f_mouseButtonMask = 0, f_activeCommands = null], [], 'org.allbinary.input.motion.gesture.configuration', class).

jmethod('JcMotionGestureConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionGestureConfiguration', s, jnew, [],
    [ret(alloc('JcMotionGestureConfiguration', jinit_JcMotionGestureConfiguration, [], false))]).

jmethod('JcMotionGestureConfiguration', i, jinit_JcMotionGestureConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_diagonalMotionGestureAllowed), true),
        set(fld(this, f_diagonalTolerance), 7),
        set(fld(this, f_minimumMotionGesture), 9),
        set(fld(this, f_button), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_color), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLUE)),
        set(fld(this, f_executingActions), true),
        set(fld(this, f_mouseButtonMask), 0),
        set(fld(this, f_activeCommands), new('JcBasicArrayListD', []))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_addMotionGestureAction, [l_list, l_commandAction],
    [nop,
        do(send(fld(this, f_activeCommands), jm_add, [new('JcMotionGestureToMotionGestureActionAssociation', [l_list, l_commandAction])]))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_clearMotionGestureAction, [],
    [nop,
        do(send(fld(this, f_activeCommands), jm_clear, []))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_getAssociateCommandActionsList, [],
    [nop,
        ret(fld(this, f_activeCommands))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_isDiagonalMotionGestureAllowed, [],
    [nop,
        ret(fld(this, f_diagonalMotionGestureAllowed))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_isExecutingActionsAllowed, [],
    [nop,
        ret(fld(this, f_executingActions))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_setExecutingActionsAllowed, [l_executingActionAllowed],
    [nop,
        set(fld(this, f_executingActions), l_executingActionAllowed)]).

    
jmethod('JcMotionGestureConfiguration', i, jm_setDiagonalMotionGestureAllowed, [l_diagonalMotionGestureAllowed],
    [nop,
        set(fld(this, f_diagonalMotionGestureAllowed), l_diagonalMotionGestureAllowed)]).

    
jmethod('JcMotionGestureConfiguration', i, jm_getDiagonalTolerance, [],
    [nop,
        ret(fld(this, f_diagonalTolerance))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_setDiagonalTolerance, [l_diagonalTolerance],
    [nop,
        set(fld(this, f_diagonalTolerance), l_diagonalTolerance)]).

    
jmethod('JcMotionGestureConfiguration', i, jm_getMinimumMotionGesture, [],
    [nop,
        ret(fld(this, f_minimumMotionGesture))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_setMinimumMotionGesture, [l_minimumMotionGesture],
    [nop,
        set(fld(this, f_minimumMotionGesture), l_minimumMotionGesture)]).

    
jmethod('JcMotionGestureConfiguration', i, jm_getButton, [],
    [nop,
        ret(fld(this, f_button))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_setButton, [l_button],
    [nop,
        set(fld(this, f_button), l_button)]).

    
jmethod('JcMotionGestureConfiguration', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_color))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_setColor, [l_color],
    [nop,
        set(fld(this, f_color), l_color)]).

    
jmethod('JcMotionGestureConfiguration', i, jm_getMouseButtonMask, [],
    [nop,
        ret(fld(this, f_mouseButtonMask))]).

    
jmethod('JcMotionGestureConfiguration', i, jm_setMouseButtonMask, [l_mouseButtonMask],
    [nop,
        set(fld(this, f_mouseButtonMask), l_mouseButtonMask)]).

