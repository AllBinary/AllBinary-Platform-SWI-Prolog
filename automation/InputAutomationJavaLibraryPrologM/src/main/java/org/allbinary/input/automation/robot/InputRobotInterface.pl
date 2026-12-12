% Generated Code Do Not Modify

jclass('JcInputRobotInterface', 'JObject', [], [], [], 'org.allbinary.input.automation.robot', interface).

jmethod('JcInputRobotInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcInputRobotInterface', i, jm_getName, [],
    [abstract('JcInputRobotInterface.getName')]).

    
jmethod('JcInputRobotInterface', i, jm_getHelpSet, [],
    [abstract('JcInputRobotInterface.getHelpSet')]).

    
jmethod('JcInputRobotInterface', i, jm_createScreenCapture, [l_screenRect],
    [abstract('JcInputRobotInterface.createScreenCapture')]).

    
jmethod('JcInputRobotInterface', i, jm_delay, [l_ms],
    [abstract('JcInputRobotInterface.delay')]).

    
jmethod('JcInputRobotInterface', i, jm_getAutoDelay, [],
    [abstract('JcInputRobotInterface.getAutoDelay')]).

    
jmethod('JcInputRobotInterface', i, jm_getPixelColor, [l_x, l_y],
    [abstract('JcInputRobotInterface.getPixelColor')]).

    
jmethod('JcInputRobotInterface', i, jm_isAutoWaitForIdle, [],
    [abstract('JcInputRobotInterface.isAutoWaitForIdle')]).

    
jmethod('JcInputRobotInterface', i, jm_keyPress, [l_keycode],
    [abstract('JcInputRobotInterface.keyPress')]).

    
jmethod('JcInputRobotInterface', i, jm_keyRelease, [l_keycode],
    [abstract('JcInputRobotInterface.keyRelease')]).

    
jmethod('JcInputRobotInterface', i, jm_getMousePoint, [],
    [abstract('JcInputRobotInterface.getMousePoint')]).

    
jmethod('JcInputRobotInterface', i, jm_mouseMove, [l_x, l_y],
    [abstract('JcInputRobotInterface.mouseMove')]).

    
jmethod('JcInputRobotInterface', i, jm_mousePress, [l_buttons],
    [abstract('JcInputRobotInterface.mousePress')]).

    
jmethod('JcInputRobotInterface', i, jm_mouseRelease, [l_buttons],
    [abstract('JcInputRobotInterface.mouseRelease')]).

    
jmethod('JcInputRobotInterface', i, jm_mouseWheel, [l_wheelAmt],
    [abstract('JcInputRobotInterface.mouseWheel')]).

    
jmethod('JcInputRobotInterface', i, jm_setAutoDelay, [l_ms],
    [abstract('JcInputRobotInterface.setAutoDelay')]).

    
jmethod('JcInputRobotInterface', i, jm_setAutoWaitForIdle, [l_isOn],
    [abstract('JcInputRobotInterface.setAutoWaitForIdle')]).

    
jmethod('JcInputRobotInterface', i, jm_toString, [],
    [abstract('JcInputRobotInterface.toString')]).

    
jmethod('JcInputRobotInterface', i, jm_waitForIdle, [],
    [abstract('JcInputRobotInterface.waitForIdle')]).

    
jmethod('JcInputRobotInterface', i, jm_mouseMove, [l_point],
    [abstract('JcInputRobotInterface.mouseMove')]).

    
jmethod('JcInputRobotInterface', i, jm_mouseMoveToTarget, [l_rectangle],
    [abstract('JcInputRobotInterface.mouseMoveToTarget')]).

    
jmethod('JcInputRobotInterface', i, jm_mouseMoveToTarget, [l_rectangle, l_x, l_y],
    [abstract('JcInputRobotInterface.mouseMoveToTarget')]).

