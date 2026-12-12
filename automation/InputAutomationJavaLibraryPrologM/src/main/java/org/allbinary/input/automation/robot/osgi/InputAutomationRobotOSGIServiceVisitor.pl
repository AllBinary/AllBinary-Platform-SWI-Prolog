% Generated Code Do Not Modify

jclass('JcInputAutomationRobotOSGIServiceVisitor', 'JObject', ['JcOSGIServiceVisitorInterface'], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.input.automation.robot.osgi', class).

jmethod('JcInputAutomationRobotOSGIServiceVisitor', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationRobotOSGIServiceVisitor', s, jnew, [],
    [ret(alloc('JcInputAutomationRobotOSGIServiceVisitor', jinit_JcInputAutomationRobotOSGIServiceVisitor, [], false))]).

jmethod('JcInputAutomationRobotOSGIServiceVisitor', i, jinit_JcInputAutomationRobotOSGIServiceVisitor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcInputAutomationRobotOSGIServiceVisitor', i, jm_visit, [l_anyType],
    [ret(overload(this, [jm_visit__1, jm_visit__2], [['?'], ['L:JcOSGIServiceInterface']], [l_anyType]))]).

jmethod('JcInputAutomationRobotOSGIServiceVisitor', i, jm_visit__1, [l_anyType],
    [nop,
        ret(send(this, jm_visit, [l_anyType]))]).

    
jmethod('JcInputAutomationRobotOSGIServiceVisitor', i, jm_visit__2, [l_osgiServiceInterface],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "visit"])),
            local(l_inputAutomationRobotServiceInterface, l_osgiServiceInterface),
            local(l_inputRobotInterfaceArray, send(l_inputAutomationRobotServiceInterface, jm_getInputRobotInterfaceArray, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_inputRobotInterfaceArray)), [do(pre(l_index, i, 1))], [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Adding: "), str(send(idx(l_inputRobotInterfaceArray, l_index), jm_getName, []))), this, "visit"])),
                do(send(scall('JcInputRobotFactory', jm_getInstance, []), jm_add, [idx(l_inputRobotInterfaceArray, l_index)]))]),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "visit", l_e])),
            ret(false)])], none)]).

