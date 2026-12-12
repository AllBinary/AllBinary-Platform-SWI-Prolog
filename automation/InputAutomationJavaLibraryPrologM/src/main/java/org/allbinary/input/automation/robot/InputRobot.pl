% Generated Code Do Not Modify

jclass('JcInputRobot', 'JObject', ['JcInputRobotInterface'], [f_logUtil = null, f_robot = null], ['NAME' = null], 'org.allbinary.input.automation.robot', class).

jmethod('JcInputRobot', s, jclinit, [],
    [nop,
        set(sf('JcInputRobot', 'NAME'), "Java Robot")]).

    
jmethod('JcInputRobot', s, jnew, [l_graphicsDevice],
    [ret(alloc('JcInputRobot', jinit_JcInputRobot, [l_graphicsDevice], false))]).

jmethod('JcInputRobot', i, jinit_JcInputRobot, [l_graphicsDevice],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_robot), new('JcRobot', [l_graphicsDevice]))]).

    
jmethod('JcInputRobot', i, jm_getName, [],
    [nop,
        ret(sf('JcInputRobot', 'NAME'))]).

    
jmethod('JcInputRobot', i, jm_getHelpSet, [],
    [nop,
        ret(null)]).

    
jmethod('JcInputRobot', i, jm_getMousePoint, [],
    [nop,
        local(l_point, send(scall('JcMouseInfo', jm_getPointerInfo, []), jm_getLocation, [])),
        ret(l_point)]).

    
jmethod('JcInputRobot', i, jm_mouseMoveToTarget, [l_rectangle, l_x, l_y],
    [nop,
        local(l_point, scall('JcPointHelper', jm_getCenterPoint, [l_rectangle])),
        do(send(fld(this, f_robot), jm_mouseMove, [bin(i, add, fld(l_point, f_x), l_x), bin(i, add, fld(l_point, f_y), l_y)])),
        local(l_message, send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Moved Mouse To: x: "]), jm_appendint, [fld(l_point, f_x)]), jm_append, [" y: "]), jm_appendint, [fld(l_point, f_y)]), jm_append, [" in the middle of: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_rectangle])]), jm_toString, [])),
        do(send(fld(this, f_logUtil), jm_putF, [l_message, this, "moveMouseToTarget"]))]).

    
jmethod('JcInputRobot', i, jm_mouseMove, [l_point],
    [nop,
        do(send(this, jm_mouseMove, [fld(l_point, f_x), fld(l_point, f_y)]))]).

    
jmethod('JcInputRobot', i, jm_mouseMove, [l_x, l_y],
    [ret(overload(this, [jm_mouseMove__1, jm_mouseMove__2], [['I', 'I'], ['L:JcInteger', 'L:JcInteger']], [l_x, l_y]))]).

jmethod('JcInputRobot', i, jm_mouseMove__1, [l_x, l_y],
    [nop,
        do(send(fld(this, f_robot), jm_mouseMove, [l_x, l_y])),
        local(l_message, send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Moved Mouse To: x: "]), jm_appendint, [l_x]), jm_append, [" y: "]), jm_appendint, [l_y]), jm_toString, [])),
        do(send(fld(this, f_logUtil), jm_putF, [l_message, this, "moveMouse"]))]).

    
jmethod('JcInputRobot', i, jm_mouseMoveToTarget, [l_rectangle],
    [nop,
        do(send(this, jm_mouseMoveToTarget, [l_rectangle, 0, 0]))]).

    
jmethod('JcInputRobot', i, jm_createScreenCapture, [l_screenRect],
    [nop,
        ret(send(fld(this, f_robot), jm_createScreenCapture, [l_screenRect]))]).

    
jmethod('JcInputRobot', i, jm_delay, [l_ms],
    [nop,
        do(send(fld(this, f_robot), jm_delay, [l_ms]))]).

    
jmethod('JcInputRobot', i, jm_getAutoDelay, [],
    [nop,
        ret(send(fld(this, f_robot), jm_getAutoDelay, []))]).

    
jmethod('JcInputRobot', i, jm_getPixelColor, [l_x, l_y],
    [nop,
        ret(send(fld(this, f_robot), jm_getPixelColor, [l_x, l_y]))]).

    
jmethod('JcInputRobot', i, jm_isAutoWaitForIdle, [],
    [nop,
        ret(send(fld(this, f_robot), jm_isAutoWaitForIdle, []))]).

    
jmethod('JcInputRobot', i, jm_keyPress, [l_keycode],
    [nop,
        do(send(fld(this, f_robot), jm_keyPress, [l_keycode]))]).

    
jmethod('JcInputRobot', i, jm_keyRelease, [l_keycode],
    [nop,
        do(send(fld(this, f_robot), jm_keyRelease, [l_keycode]))]).

    
jmethod('JcInputRobot', i, jm_mouseMove__2, [l_x, l_y],
    [nop,
        do(send(fld(this, f_robot), jm_mouseMove, [l_x, l_y]))]).

    
jmethod('JcInputRobot', i, jm_mousePress, [l_buttons],
    [nop,
        do(send(fld(this, f_robot), jm_mousePress, [l_buttons]))]).

    
jmethod('JcInputRobot', i, jm_mouseRelease, [l_buttons],
    [nop,
        do(send(fld(this, f_robot), jm_mouseRelease, [l_buttons]))]).

    
jmethod('JcInputRobot', i, jm_mouseWheel, [l_wheelAmt],
    [nop,
        do(send(fld(this, f_robot), jm_mouseWheel, [l_wheelAmt]))]).

    
jmethod('JcInputRobot', i, jm_setAutoDelay, [l_ms],
    [nop,
        do(send(fld(this, f_robot), jm_setAutoDelay, [l_ms]))]).

    
jmethod('JcInputRobot', i, jm_setAutoWaitForIdle, [l_isOn],
    [nop,
        do(send(fld(this, f_robot), jm_setAutoWaitForIdle, [l_isOn]))]).

    
jmethod('JcInputRobot', i, jm_toString, [],
    [nop,
        ret(send(fld(this, f_robot), jm_toString, []))]).

    
jmethod('JcInputRobot', i, jm_waitForIdle, [],
    [nop,
        do(send(fld(this, f_robot), jm_waitForIdle, []))]).

    
jmethod('JcInputRobot', i, jm_on, [],
    [nop]).

    
jmethod('JcInputRobot', i, jm_off, [],
    [nop]).

