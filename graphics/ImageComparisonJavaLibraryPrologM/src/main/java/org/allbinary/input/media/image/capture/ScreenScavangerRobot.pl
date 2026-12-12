% Generated Code Do Not Modify

jclass('JcScreenScavangerRobot', 'JObject', [], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.input.media.image.capture', class).

jmethod('JcScreenScavangerRobot', s, jclinit, [],
    [nop]).

    
jmethod('JcScreenScavangerRobot', s, jnew, [],
    [ret(alloc('JcScreenScavangerRobot', jinit_JcScreenScavangerRobot, [], false))]).

jmethod('JcScreenScavangerRobot', i, jinit_JcScreenScavangerRobot, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcScreenScavangerRobot', i, jm_getScreenAsBufferedImages, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getScreenAsBufferedImages"])),
        local(l_dimScreenSize, send(scall('JcToolkit', jm_getDefaultToolkit, []), jm_getScreenSize, [])),
        local(l_rectScreenSize, new('JcRectangle', [l_dimScreenSize])),
        local(l_robotHashtable, send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, [])),
        local(l_bufferedImageArray, newarr([1], null)),
        local(l_index, 0),
        local(l_inputRobotInterface, send(l_robotHashtable, jm_get, ["Java Robot"])),
        set(idx(l_bufferedImageArray, l_index), send(l_inputRobotInterface, jm_createScreenCapture, [l_rectScreenSize])),
        do(send(fld(this, f_logUtil), jm_putF, ["Finish", this, "getScreenAsBufferedImages"])),
        ret(l_bufferedImageArray)]).

