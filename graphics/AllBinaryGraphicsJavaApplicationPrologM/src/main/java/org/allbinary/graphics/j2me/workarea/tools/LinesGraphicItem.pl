% Generated Code Do Not Modify

jclass('JcLinesGraphicItem', 'JObject', ['JcGraphicItemInterface'], [f_logUtil = null, f_commonStrings = null, f_gameInputStrings = null, f_treeNode = null, f_pointTreeNodeVector = null, f_currentMousePoint = null, f_fulcrumPoint = null, f_active = false, f_theta = 0.0, f_color = null, f_points = null], ['RECT' = null, 'ARC' = null, 'STRING' = null, 'CHAR' = null, 'IMAGE' = null, 'item' = 0, 'NAME' = null], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcLinesGraphicItem', s, jclinit, [],
    [nop,
        set(sf('JcLinesGraphicItem', 'RECT'), "rect"),
        set(sf('JcLinesGraphicItem', 'ARC'), "arc"),
        set(sf('JcLinesGraphicItem', 'STRING'), "string"),
        set(sf('JcLinesGraphicItem', 'CHAR'), "char"),
        set(sf('JcLinesGraphicItem', 'IMAGE'), "image"),
        set(sf('JcLinesGraphicItem', 'item'), 0),
        set(sf('JcLinesGraphicItem', 'NAME'), "Line Tool")]).

    
jmethod('JcLinesGraphicItem', s, jnew, [],
    [ret(alloc('JcLinesGraphicItem', jinit_JcLinesGraphicItem, [], false))]).

jmethod('JcLinesGraphicItem', i, jinit_JcLinesGraphicItem, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_active), false),
        set(fld(this, f_theta), 0.0),
        set(fld(this, f_color), new('JcColor', [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), jm_intValue, [])])),
        set(fld(this, f_points), new('JcPoints', [])),
        try([
            do(send(this, jm_init, [])),
            set(fld(this, f_active), true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcLinesGraphicItem', s, jnew, [l_linesNode],
    [ret(alloc('JcLinesGraphicItem', jinit_JcLinesGraphicItem, [l_linesNode], false))]).

jmethod('JcLinesGraphicItem', i, jinit_JcLinesGraphicItem, [l_linesNode],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_active), false),
        set(fld(this, f_theta), 0.0),
        set(fld(this, f_color), new('JcColor', [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), jm_intValue, [])])),
        set(fld(this, f_points), new('JcPoints', [])),
        do(send(this, jm_init, [])),
        set(fld(this, f_active), false),
        local(l_lineNodes, send(scall('JcDomHelper', jm_getInstance, []), jm_getWithoutTextNodes, [send(l_linesNode, jm_getChildNodes, [])])),
        local(l_numberOfLines, send(l_lineNodes, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfLines), [do(pre(l_index, i, 1))], [
            local(l_lineNode, send(l_lineNodes, jm_get, [l_index])),
            local(l_pointNodes, send(scall('JcDomHelper', jm_getInstance, []), jm_getWithoutTextNodes, [send(l_lineNode, jm_getChildNodes, [])])),
            local(l_pointOneNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [fld(scall('JcPointsDomUtil', jm_getInstance, []), f_POINTONE), l_pointNodes])),
            do(send(this, jm_addPoint, [send(l_pointOneNode, jm_getChildNodes, [])])),
            if(eq(l_index, bin(i, sub, l_numberOfLines, 1)), [
                local(l_pointTwoNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [fld(scall('JcPointsDomUtil', jm_getInstance, []), f_POINTTWO), l_pointNodes])),
                do(send(this, jm_addPoint, [send(l_pointTwoNode, jm_getChildNodes, [])]))], [])]),
        if(eq(l_numberOfLines, 0), [
            throw(new('JcException', ["Lines node does not contain a line"]))], [])]).

    
jmethod('JcLinesGraphicItem', i, jm_init, [],
    [nop,
        set(fld(this, f_treeNode), new('JcDefaultMutableTreeNode', [cat(str(fld(scall('JcPointsDomUtil', jm_getInstance, []), f_LINES)), str(sf('JcLinesGraphicItem', 'item')))])),
        do(pre(sf('JcLinesGraphicItem', 'item'), i, 1)),
        do(send(fld(this, f_points), jm_init, [])),
        set(fld(this, f_pointTreeNodeVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_fulcrumPoint), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [0, 0]))]).

    
jmethod('JcLinesGraphicItem', i, jm_translate, [l_x, l_y],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, [cat(str("Translating: "), str(send(fld(this, f_points), jm_getPoints, [])))])),
        local(l_basicGraphicsPipeline, new('JcBasicGraphicsPipeline', [send(fld(this, f_points), jm_getPoints, [])])),
        do(send(l_basicGraphicsPipeline, jm_translate, [l_x, l_y])),
        set(fld(this, f_points), new('JcPoints', [])),
        do(send(fld(this, f_points), jm_addPoints, [send(l_basicGraphicsPipeline, jm_getMatrix, [])]))]).

    
jmethod('JcLinesGraphicItem', i, jm_setRotate, [l_theta],
    [nop,
        while(cmp(gt, l_theta, bin(d, mul, 2.0, sf('JcMath', 'PI'))), [
            set(l_theta, bin(d, sub, l_theta, bin(d, mul, 2.0, sf('JcMath', 'PI'))))]),
        while(cmp(lt, l_theta, 0.0), [
            set(l_theta, bin(d, add, l_theta, bin(d, mul, 2.0, sf('JcMath', 'PI'))))]),
        set(fld(this, f_theta), l_theta)]).

    
jmethod('JcLinesGraphicItem', i, jm_addRotate, [l_theta],
    [nop,
        do(send(this, jm_setRotate, [bin(d, add, fld(this, f_theta), l_theta)]))]).

    
jmethod('JcLinesGraphicItem', i, jm_setAngle, [l_angle],
    [nop,
        do(send(this, jm_setRotate, [rt(math_toRadians, [l_angle])]))]).

    
jmethod('JcLinesGraphicItem', i, jm_addAngle, [l_angle],
    [nop,
        do(send(this, jm_setRotate, [bin(d, add, fld(this, f_theta), rt(math_toRadians, [l_angle]))]))]).

    
jmethod('JcLinesGraphicItem', i, jm_getTreeNode, [],
    [nop,
        ret(fld(this, f_treeNode))]).

    
jmethod('JcLinesGraphicItem', i, jm_getName, [],
    [nop,
        ret(sf('JcLinesGraphicItem', 'NAME'))]).

    
jmethod('JcLinesGraphicItem', s, jm_getStaticName, [],
    [nop,
        ret(sf('JcLinesGraphicItem', 'NAME'))]).

    
jmethod('JcLinesGraphicItem', i, jm_addPoint, [l_pointNodes],
    [ret(overload(this, [jm_addPoint__1, jm_addPoint__2], [['L:JcNodeList'], ['L:JcGPoint']], [l_pointNodes]))]).

jmethod('JcLinesGraphicItem', i, jm_addPoint__1, [l_pointNodes],
    [nop,
        local(l_list, send(scall('JcDomHelper', jm_getInstance, []), jm_getWithoutTextNodes, [l_pointNodes])),
        local(l_xNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [fld(scall('JcPositionStrings', jm_getInstance, []), f_X), l_list])),
        local(l_xTextNode, send(l_xNode, jm_getFirstChild, [])),
        local(l_xInteger, send(l_xTextNode, jm_getNodeValue, [])),
        local(l_yNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [fld(scall('JcPositionStrings', jm_getInstance, []), f_Y), l_list])),
        local(l_yTextNode, send(l_yNode, jm_getFirstChild, [])),
        local(l_yInteger, send(l_yTextNode, jm_getNodeValue, [])),
        local(l_point, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_xInteger, jm_intValue, []), send(l_yInteger, jm_intValue, [])])),
        do(send(this, jm_addPoint, [l_point]))]).

    
jmethod('JcLinesGraphicItem', i, jm_addPoint__2, [l_point],
    [nop,
        do(send(send(fld(this, f_points), jm_getPoints, []), jm_add, [l_point])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_point, jm_toString, []), this, "addPoint"])),
        do(send(fld(this, f_pointTreeNodeVector), jm_add, [new('JcDefaultMutableTreeNode', [send(l_point, jm_toString, [])])])),
        do(send(fld(this, f_treeNode), jm_add, [send(fld(this, f_pointTreeNodeVector), jm_get, [bin(i, sub, send(fld(this, f_pointTreeNodeVector), jm_size, []), 1)])]))]).

    
jmethod('JcLinesGraphicItem', i, jm_removePoint, [],
    [nop,
        local(l_point, null),
        if(cmp(gt, send(fld(this, f_points), jm_getSize, []), 0), [
            local(l_lastPoint, bin(i, sub, send(fld(this, f_points), jm_getSize, []), 1)),
            set(l_point, send(send(fld(this, f_points), jm_getPoints, []), jm_removeAt, [l_lastPoint])),
            local(l_index, bin(i, sub, send(fld(this, f_pointTreeNodeVector), jm_size, []), 1)),
            if(cmp(gt, l_index, 0), [
                do(send(fld(this, f_treeNode), jm_remove, [send(fld(this, f_pointTreeNodeVector), jm_get, [l_index])])),
                do(send(fld(this, f_pointTreeNodeVector), jm_remove, [l_index]))], [])], []),
        ret(l_point)]).

    
jmethod('JcLinesGraphicItem', i, jm_isActive, [],
    [nop,
        ret(fld(this, f_active))]).

    
jmethod('JcLinesGraphicItem', i, jm_deactivate, [],
    [nop,
        set(fld(this, f_active), false)]).

    
jmethod('JcLinesGraphicItem', i, jm_activate, [],
    [nop,
        set(fld(this, f_active), true)]).

    
jmethod('JcLinesGraphicItem', i, jm_duplicatePoints, [l_list],
    [nop,
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_point, send(l_list, jm_get, [l_index])),
            if(ne(l_point, null), [
                do(send(send(fld(this, f_points), jm_getPoints, []), jm_add, [send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_point, jm_getX, []), send(l_point, jm_getY, [])])])),
                do(send(fld(this, f_pointTreeNodeVector), jm_add, [new('JcDefaultMutableTreeNode', [send(l_point, jm_toString, [])])])),
                do(send(fld(this, f_treeNode), jm_add, [send(fld(this, f_pointTreeNodeVector), jm_get, [bin(i, sub, send(fld(this, f_pointTreeNodeVector), jm_size, []), 1)])]))], [])])]).

    
jmethod('JcLinesGraphicItem', i, jm_duplicate, [],
    [nop,
        local(l_linesGraphicItem, new('JcLinesGraphicItem', [])),
        do(send(l_linesGraphicItem, jm_duplicatePoints, [send(fld(this, f_points), jm_getPoints, [])])),
        do(send(l_linesGraphicItem, jm_deactivate, [])),
        ret(l_linesGraphicItem)]).

    
jmethod('JcLinesGraphicItem', i, jm_getAngle, [],
    [nop,
        ret(rt(math_toDegrees, [fld(this, f_theta)]))]).

    
jmethod('JcLinesGraphicItem', i, jm_setFulcrumPoint, [l_point],
    [nop,
        set(fld(this, f_fulcrumPoint), l_point)]).

    
jmethod('JcLinesGraphicItem', i, jm_paint, [l_g, l_canvasAngle, l_dimension, l_x, l_y],
    [nop,
        try([
            local(l_graphics, l_g),
            do(send(l_graphics, jm_setColor, [send(this, jm_getColor, [])])),
            do(send(l_graphics, jm_setStroke, [new('JcBasicStroke', [l_x])])),
            if(and(send(this, jm_isActive, []), ne(fld(this, f_currentMousePoint), null)), [
                do(send(send(fld(this, f_points), jm_getPoints, []), jm_add, [fld(this, f_currentMousePoint)]))], []),
            local(l_tempPointVector, send(scall('JcPointsUtil', jm_getInstance, []), jm_doTransforms, [send(fld(this, f_points), jm_getPoints, []), l_canvasAngle, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(l_dimension, jm_getWidth, []), send(l_dimension, jm_getHeight, [])])])),
            if(and(send(this, jm_isActive, []), ne(fld(this, f_currentMousePoint), null)), [
                set(fld(this, f_currentMousePoint), send(send(fld(this, f_points), jm_getPoints, []), jm_removeAt, [bin(i, sub, send(fld(this, f_points), jm_getSize, []), 1)]))], []),
            local(l_size, send(l_tempPointVector, jm_size, [])),
            local(l_firstPoint, null),
            if(cmp(gt, l_size, 0), [
                set(l_firstPoint, send(l_tempPointVector, jm_get, [0]))], []),
            for([local(l_index, 1)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_secondPoint, send(l_tempPointVector, jm_get, [l_index])),
                do(send(l_graphics, jm_drawLine, [bin(i, sub, bin(i, mul, send(l_firstPoint, jm_getX, []), l_x), bin(i, div, l_x, 4)), bin(i, sub, bin(i, mul, send(l_firstPoint, jm_getY, []), l_y), bin(i, div, l_y, 4)), bin(i, sub, bin(i, mul, send(l_secondPoint, jm_getX, []), l_x), bin(i, div, l_x, 4)), bin(i, sub, bin(i, mul, send(l_secondPoint, jm_getY, []), l_y), bin(i, div, l_y, 4))])),
                set(l_firstPoint, l_secondPoint)])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "mouseMoved", l_e]))])], none)]).

    
jmethod('JcLinesGraphicItem', i, jm_toDom, [l_canvasDom],
    [nop,
        ret(send(scall('JcPointsDomUtil', jm_getInstance, []), jm_toDom, [l_canvasDom, send(fld(this, f_points), jm_getPoints, [])]))]).

    
jmethod('JcLinesGraphicItem', i, jm_isValid, [],
    [nop,
        ret(send(fld(this, f_points), jm_isValid, []))]).

    
jmethod('JcLinesGraphicItem', i, jm_getPointsInterface, [],
    [nop,
        ret(fld(this, f_points))]).

    
jmethod('JcLinesGraphicItem', i, jm_setPointsInterface, [l_points],
    [nop,
        set(fld(this, f_points), l_points)]).

    
jmethod('JcLinesGraphicItem', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_color))]).

    
jmethod('JcLinesGraphicItem', i, jm_setColor, [l_color],
    [nop,
        set(fld(this, f_color), l_color)]).

    
jmethod('JcLinesGraphicItem', i, jm_mouseClicked, [l_mouseEvent, l_x, l_y],
    [nop,
        try([
            local(l_mousePoint, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [fld(send(l_mouseEvent, jm_getPoint, []), f_x), fld(send(l_mouseEvent, jm_getPoint, []), f_y)])),
            if(eq(bin(i, and, send(l_mouseEvent, jm_getModifiers, []), fld(l_mouseEvent, f_BUTTON1_MASK)), fld(l_mouseEvent, f_BUTTON1_MASK)), [
                local(l_point, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [bin(i, div, send(l_mousePoint, jm_getX, []), l_x), bin(i, div, send(l_mousePoint, jm_getY, []), l_y)])),
                do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, [cat(str("Line Point Added: "), str(send(l_point, jm_toString, [])))])),
                do(send(this, jm_addPoint, [l_point]))], [
                if(eq(bin(i, and, send(l_mouseEvent, jm_getModifiers, []), fld(l_mouseEvent, f_BUTTON3_MASK)), fld(l_mouseEvent, f_BUTTON3_MASK)), [
                do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Line Point Removed"])),
                do(send(this, jm_removePoint, []))], [])]),
            set(fld(this, f_currentMousePoint), l_mousePoint)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "mouseMoved", l_e]))])], none)]).

    
jmethod('JcLinesGraphicItem', i, jm_mouseEntered, [l_mouseEvent],
    [nop]).

    
jmethod('JcLinesGraphicItem', i, jm_mouseExited, [l_mouseEvent],
    [nop]).

    
jmethod('JcLinesGraphicItem', i, jm_mousePressed, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop]).

    
jmethod('JcLinesGraphicItem', i, jm_mouseReleased, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop]).

    
jmethod('JcLinesGraphicItem', i, jm_mouseDragged, [l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell],
    [nop]).

    
jmethod('JcLinesGraphicItem', i, jm_mouseMoved, [l_mouseEvent, l_x, l_y],
    [nop,
        try([
            local(l_mousePoint, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [fld(send(l_mouseEvent, jm_getPoint, []), f_x), fld(send(l_mouseEvent, jm_getPoint, []), f_y)])),
            local(l_point, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [bin(i, div, send(l_mousePoint, jm_getX, []), l_x), bin(i, div, send(l_mousePoint, jm_getY, []), l_y)])),
            set(fld(this, f_currentMousePoint), l_point)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "mouseMoved", l_e]))])], none)]).

    
jmethod('JcLinesGraphicItem', i, jm_keyPressed, [l_keyEvent],
    [nop,
        try([
            local(l_keyCode, send(l_keyEvent, jm_getKeyCode, [])),
            if(eq(l_keyCode, fld(l_keyEvent, f_VK_ESCAPE)), [
                do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Deactivated"])),
                do(send(this, jm_deactivate, []))], [
                if(eq(l_keyCode, fld(l_keyEvent, f_VK_UP)), [
                do(send(this, jm_translate, [0, neg(i, 1)]))], [
                if(eq(l_keyCode, fld(l_keyEvent, f_VK_DOWN)), [
                do(send(this, jm_translate, [0, 1]))], [
                if(eq(l_keyCode, fld(l_keyEvent, f_VK_LEFT)), [
                do(send(this, jm_translate, [neg(i, 1), 0]))], [
                if(eq(l_keyCode, fld(l_keyEvent, f_VK_RIGHT)), [
                do(send(this, jm_translate, [1, 0]))], [])])])])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_KEY_PRESSED), l_e]))])], none)]).

    
jmethod('JcLinesGraphicItem', i, jm_keyReleased, [l_keyEvent],
    [nop]).

    
jmethod('JcLinesGraphicItem', i, jm_keyTyped, [l_keyEvent],
    [nop]).

