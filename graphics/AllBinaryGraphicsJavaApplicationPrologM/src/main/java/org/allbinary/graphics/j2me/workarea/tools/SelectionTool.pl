% Generated Code Do Not Modify

jclass('JcSelectionTool', 'JObject', ['JcGraphicItemInterface'], [f_logUtil = null, f_commonStrings = null, f_canvasJPanel = null, f_active = false, f_controlIdDown = false, f_rectColor = null, f_startPoint = null, f_endPoint = null], ['NAME' = null], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcSelectionTool', s, jclinit, [],
    [nop,
        set(sf('JcSelectionTool', 'NAME'), "Selection Tool")]).

    
jmethod('JcSelectionTool', s, jnew, [l_canvasJPanel],
    [ret(alloc('JcSelectionTool', jinit_JcSelectionTool, [l_canvasJPanel], false))]).

jmethod('JcSelectionTool', i, jinit_JcSelectionTool, [l_canvasJPanel],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_active), true),
        set(fld(this, f_rectColor), new('JcColor', [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), jm_intValue, [])])),
        set(fld(this, f_startPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        set(fld(this, f_endPoint), fld(this, f_startPoint)),
        set(fld(this, f_canvasJPanel), l_canvasJPanel)]).

    
jmethod('JcSelectionTool', i, jm_setColor, [l_color],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_getTreeNode, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectionTool', i, jm_getPointsInterface, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectionTool', i, jm_setPointsInterface, [l_points],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcSelectionTool', i, jm_isActive, [],
    [nop,
        ret(fld(this, f_active))]).

    
jmethod('JcSelectionTool', i, jm_deactivate, [],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_activate, [],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_setFulcrumPoint, [l_point],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_translate, [l_x, l_y],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_setRotate, [l_theta],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_addRotate, [l_theta],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_setAngle, [l_angle],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_addAngle, [l_angle],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_getAngle, [],
    [nop,
        ret(0.0)]).

    
jmethod('JcSelectionTool', i, jm_makeSelection, [],
    [nop,
        local(l_xRect, send(this, jm_getXRect, [])),
        local(l_xRect2, bin(i, add, rt(math_abs, [bin(i, sub, send(fld(this, f_endPoint), jm_getX, []), send(fld(this, f_startPoint), jm_getX, []))]), l_xRect)),
        local(l_yRect, send(this, jm_getYRect, [])),
        local(l_yRect2, bin(i, add, rt(math_abs, [bin(i, sub, send(fld(this, f_endPoint), jm_getY, []), send(fld(this, f_startPoint), jm_getY, []))]), l_yRect)),
        local(l_hashMap, send(fld(this, f_canvasJPanel), jm_getGraphicItemHashMap, [])),
        local(l_graphicItemArray, send(send(l_hashMap, jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(l_hashMap, jm_get, [idx(l_graphicItemArray, l_index)])),
            if(eq(send(l_item, jm_getName, []), scall('JcLinesGraphicItem', jm_getStaticName, [])), [
                if(scall('JcRectangleCollisionPointUtil', jm_allPointsInsideCell, [l_xRect, l_yRect, l_xRect2, l_yRect2, send(send(l_item, jm_getPointsInterface, []), jm_getPoints, []), send(fld(this, f_canvasJPanel), jm_getXPixelsPerWorkAreaPixel, []), send(fld(this, f_canvasJPanel), jm_getYPixelsPerWorkAreaPixel, [])]), [
                    do(send(l_item, jm_setColor, [sf('JcColor', 'YELLOW')])),
                    do(send(l_item, jm_activate, []))], [
                    if(not(fld(this, f_controlIdDown)), [
                    do(send(l_item, jm_setColor, [sf('JcColor', 'WHITE')])),
                    do(send(l_item, jm_deactivate, []))], [])])], [])])]).

    
jmethod('JcSelectionTool', i, jm_getXRect, [],
    [nop,
        local(l_xDiff, bin(i, sub, send(fld(this, f_endPoint), jm_getX, []), send(fld(this, f_startPoint), jm_getX, []))),
        local(l_xRect, send(fld(this, f_startPoint), jm_getX, [])),
        if(cmp(lt, l_xDiff, 0), [
            set(l_xRect, send(fld(this, f_endPoint), jm_getX, []))], []),
        ret(l_xRect)]).

    
jmethod('JcSelectionTool', i, jm_getYRect, [],
    [nop,
        local(l_yDiff, bin(i, sub, send(fld(this, f_endPoint), jm_getY, []), send(fld(this, f_startPoint), jm_getY, []))),
        local(l_yRect, send(fld(this, f_startPoint), jm_getY, [])),
        if(cmp(lt, l_yDiff, 0), [
            set(l_yRect, send(fld(this, f_endPoint), jm_getY, []))], []),
        ret(l_yRect)]).

    
jmethod('JcSelectionTool', i, jm_paint, [l_g, l_canvasAngle, l_dimension, l_x, l_y],
    [nop,
        do(send(l_g, jm_setColor, [fld(this, f_rectColor)])),
        local(l_xRect, send(this, jm_getXRect, [])),
        local(l_width, rt(math_abs, [bin(i, sub, send(fld(this, f_endPoint), jm_getX, []), send(fld(this, f_startPoint), jm_getX, []))])),
        local(l_yRect, send(this, jm_getYRect, [])),
        local(l_height, rt(math_abs, [bin(i, sub, send(fld(this, f_endPoint), jm_getY, []), send(fld(this, f_startPoint), jm_getY, []))])),
        do(send(l_g, jm_drawRect, [l_xRect, l_yRect, l_width, l_height]))]).

    
jmethod('JcSelectionTool', i, jm_toDom, [l_canvasDom],
    [nop,
        ret(null)]).

    
jmethod('JcSelectionTool', i, jm_removePoint, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectionTool', i, jm_addPoint, [l_point],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_getName, [],
    [nop,
        ret(sf('JcSelectionTool', 'NAME'))]).

    
jmethod('JcSelectionTool', s, jm_getStaticName, [],
    [nop,
        ret(sf('JcSelectionTool', 'NAME'))]).

    
jmethod('JcSelectionTool', i, jm_mouseClicked, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_mouseMoved, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_mouseEntered, [l_mouseEvent],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_mouseExited, [l_mouseEvent],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_mousePressed, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(scall('JcMouseStrings', jm_getInstance, []), f_MOUSE_PRESSED)])),
        set(fld(this, f_startPoint), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_mouseEvent, jm_getX, []), send(l_mouseEvent, jm_getY, [])])),
        set(fld(this, f_endPoint), fld(this, f_startPoint))]).

    
jmethod('JcSelectionTool', i, jm_mouseReleased, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(scall('JcMouseStrings', jm_getInstance, []), f_MOUSE_RELEASED)])),
        set(fld(this, f_endPoint), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_mouseEvent, jm_getX, []), send(l_mouseEvent, jm_getY, [])])),
        set(fld(this, f_active), false),
        do(send(this, jm_makeSelection, []))]).

    
jmethod('JcSelectionTool', i, jm_mouseDragged, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop,
        set(fld(this, f_endPoint), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_mouseEvent, jm_getX, []), send(l_mouseEvent, jm_getY, [])]))]).

    
jmethod('JcSelectionTool', i, jm_keyPressed, [l_keyEvent],
    [nop,
        if(eq(send(l_keyEvent, jm_getKeyCode, []), fld(l_keyEvent, f_VK_CONTROL)), [
            set(fld(this, f_controlIdDown), true)], [])]).

    
jmethod('JcSelectionTool', i, jm_keyReleased, [l_keyEvent],
    [nop,
        if(eq(send(l_keyEvent, jm_getKeyCode, []), fld(l_keyEvent, f_VK_CONTROL)), [
            set(fld(this, f_controlIdDown), false)], [])]).

    
jmethod('JcSelectionTool', i, jm_keyTyped, [l_keyEvent],
    [nop]).

    
jmethod('JcSelectionTool', i, jm_duplicate, [],
    [nop,
        ret(null)]).

