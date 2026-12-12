% Generated Code Do Not Modify

jclass('JcNullInputRobot', 'JcAbstractInputRobot', ['JcInputRobotInterface'], [f_logUtil_NullInputRobot = null], ['LIBRARY_NAME' = null, 'NAME' = null], 'org.allbinary.input.automation.robot', class).

jmethod('JcNullInputRobot', s, jclinit, [],
    [nop,
        do(scall('JcAbstractInputRobot', jclinit, [])),
        set(sf('JcNullInputRobot', 'LIBRARY_NAME'), "null"),
        set(sf('JcNullInputRobot', 'NAME'), "NULL")]).

    
jmethod('JcNullInputRobot', s, jnew, [],
    [ret(alloc('JcNullInputRobot', jinit_JcNullInputRobot, [], false))]).

jmethod('JcNullInputRobot', i, jinit_JcNullInputRobot, [],
    [nop,
        do(nv(this, 'JcAbstractInputRobot', jinit_JcAbstractInputRobot, [null])),
        set(fld(this, f_logUtil_NullInputRobot), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNullInputRobot', i, jm_getName, [],
    [nop,
        ret(sf('JcNullInputRobot', 'NAME'))]).

    
jmethod('JcNullInputRobot', i, jm_getHelpSet, [],
    [nop,
        ret(null)]).

    
jmethod('JcNullInputRobot', i, jm_getMousePoint, [],
    [nop,
        ret(scall('JcPointFactory', jm_getInstance, [0, 0]))]).

    
jmethod('JcNullInputRobot', i, jm_keyPress, [l_keycode],
    [nop,
        do(send(fld(this, f_logUtil_NullInputRobot), jm_putF, [cat(str("KeyCode: "), str(l_keycode)), this, "keyPress"]))]).

    
jmethod('JcNullInputRobot', i, jm_keyRelease, [l_keycode],
    [nop,
        do(send(fld(this, f_logUtil_NullInputRobot), jm_putF, [cat(str("KeyCode: "), str(l_keycode)), this, "keyRelease"]))]).

    
jmethod('JcNullInputRobot', i, jm_mouseMove, [l_x, l_y],
    [nop,
        if(any([and(ne(l_x, null), not(inst(l_x, 'JcInteger'))), and(ne(l_y, null), not(inst(l_y, 'JcInteger')))]), [ret(sup(this, 'JcAbstractInputRobot', jm_mouseMove, [l_x, l_y]))], []),
        do(send(fld(this, f_logUtil_NullInputRobot), jm_putF, [cat(str(cat(str(cat(str("X: "), str(l_x))), str(" Y: "))), str(l_y)), this, "mouseMove"]))]).

    
jmethod('JcNullInputRobot', i, jm_mousePress, [l_buttons],
    [nop,
        do(send(fld(this, f_logUtil_NullInputRobot), jm_putF, [cat(str("Buttons: "), str(l_buttons)), this, "mousePress"]))]).

    
jmethod('JcNullInputRobot', i, jm_mouseRelease, [l_buttons],
    [nop,
        do(send(fld(this, f_logUtil_NullInputRobot), jm_putF, [cat(str("Buttons: "), str(l_buttons)), this, "mouseRelease"]))]).

    
jmethod('JcNullInputRobot', i, jm_createScreenCapture, [l_screenRect],
    [nop,
        ret(null)]).

    
jmethod('JcNullInputRobot', i, jm_delay, [l_ms],
    [nop]).

    
jmethod('JcNullInputRobot', i, jm_getAutoDelay, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcNullInputRobot', i, jm_getPixelColor, [l_x, l_y],
    [nop,
        ret(null)]).

    
jmethod('JcNullInputRobot', i, jm_isAutoWaitForIdle, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullInputRobot', i, jm_mouseWheel, [l_wheelAmt],
    [nop]).

    
jmethod('JcNullInputRobot', i, jm_setAutoDelay, [l_ms],
    [nop]).

    
jmethod('JcNullInputRobot', i, jm_setAutoWaitForIdle, [l_isOn],
    [nop]).

    
jmethod('JcNullInputRobot', i, jm_toString, [],
    [nop,
        ret("DirectXWindowsInputRobot")]).

    
jmethod('JcNullInputRobot', i, jm_waitForIdle, [],
    [nop]).

    
jmethod('JcNullInputRobot', i, jm_mouseMove, [l_point],
    [nop,
        if(any([and(ne(l_point, null), not(inst(l_point, 'JcPoint')))]), [ret(sup(this, 'JcAbstractInputRobot', jm_mouseMove, [l_point]))], []),
        do(sup(this, 'JcAbstractInputRobot', jm_mouseMove, [l_point]))]).

    
jmethod('JcNullInputRobot', i, jm_mouseMoveToTarget, [l_rectangle],
    [nop,
        if(any([and(ne(l_rectangle, null), not(inst(l_rectangle, 'JcRectangle')))]), [ret(sup(this, 'JcAbstractInputRobot', jm_mouseMoveToTarget, [l_rectangle]))], []),
        do(sup(this, 'JcAbstractInputRobot', jm_mouseMoveToTarget, [l_rectangle]))]).

    
jmethod('JcNullInputRobot', i, jm_mouseMoveToTarget, [l_rectangle, l_x, l_y],
    [nop,
        if(any([and(ne(l_rectangle, null), not(inst(l_rectangle, 'JcRectangle'))), and(ne(l_x, null), not(inst(l_x, 'JcInteger'))), and(ne(l_y, null), not(inst(l_y, 'JcInteger')))]), [ret(sup(this, 'JcAbstractInputRobot', jm_mouseMoveToTarget, [l_rectangle, l_x, l_y]))], []),
        do(sup(this, 'JcAbstractInputRobot', jm_mouseMoveToTarget, [l_rectangle, l_x, l_y]))]).

