% Generated Code Do Not Modify

jclass('JcAbstractInputRobot', 'JObject', [], [f_logUtil = null, f_helpSet = null], [], 'org.allbinary.input.automation', class).

jmethod('JcAbstractInputRobot', s, jclinit, [],
    [nop]).

    
jmethod('JcAbstractInputRobot', s, jnew, [l_helpSet],
    [ret(alloc('JcAbstractInputRobot', jinit_JcAbstractInputRobot, [l_helpSet], false))]).

jmethod('JcAbstractInputRobot', i, jinit_JcAbstractInputRobot, [l_helpSet],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setHelpSet, [l_helpSet]))]).

    
jmethod('JcAbstractInputRobot', i, jm_getHelpSet, [],
    [nop,
        ret(fld(this, f_helpSet))]).

    
jmethod('JcAbstractInputRobot', i, jm_mouseMove, [l_point],
    [nop,
        do(send(this, jm_mouseMove, [fld(l_point, f_x), fld(l_point, f_y)])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Moved Mouse To: x: "), str(fld(l_point, f_x)))), str(" y: "))), str(fld(l_point, f_y))), this, "moveMouse"]))]).

    
jmethod('JcAbstractInputRobot', i, jm_mouseMoveToTarget, [l_rectangle, l_x, l_y],
    [nop,
        local(l_point, scall('JcPointHelper', jm_getCenterPoint, [l_rectangle])),
        do(send(this, jm_mouseMove, [bin(i, add, fld(l_point, f_x), l_x), bin(i, add, fld(l_point, f_y), l_y)])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str("Moved Mouse To: x: "), str(fld(l_point, f_x)))), str(" y: "))), str(fld(l_point, f_y)))), str(" in the middle of: "))), str(l_rectangle)), this, "moveMouseToTarget"]))]).

    
jmethod('JcAbstractInputRobot', i, jm_mouseMoveToTarget, [l_rectangle],
    [nop,
        do(send(this, jm_mouseMoveToTarget, [l_rectangle, 0, 0]))]).

    
jmethod('JcAbstractInputRobot', i, jm_mouseMove, [l_x, l_y],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcAbstractInputRobot', i, jm_setHelpSet, [l_helpSet],
    [nop,
        set(fld(this, f_helpSet), l_helpSet)]).

