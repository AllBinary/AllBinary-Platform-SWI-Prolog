% Generated Code Do Not Modify

jclass('JcCanvasDom', 'JObject', [], [f_graphicsStrings = null, f_graphicItemHashMap = null, f_angle = 0.0, f_dimension = null, f_grid = null], ['FRAME' = null, 'ROTATE' = null, 'SIZE' = null, 'X' = null, 'Y' = null, 'ZOOM' = null, 'GRID' = null, 'ENABLED' = null, 'POSSIBLE' = null, 'GRAPHICITEMS' = null, 'REAL_SIZE' = null], 'org.allbinary.graphics.j2me.workarea.canvas', class).

jmethod('JcCanvasDom', s, jclinit, [],
    [nop,
        set(sf('JcCanvasDom', 'FRAME'), "frame"),
        set(sf('JcCanvasDom', 'ROTATE'), "rotate"),
        set(sf('JcCanvasDom', 'SIZE'), "size"),
        set(sf('JcCanvasDom', 'X'), "X"),
        set(sf('JcCanvasDom', 'Y'), "Y"),
        set(sf('JcCanvasDom', 'ZOOM'), "zoom"),
        set(sf('JcCanvasDom', 'GRID'), "grid"),
        set(sf('JcCanvasDom', 'ENABLED'), "enabled"),
        set(sf('JcCanvasDom', 'POSSIBLE'), "possible"),
        set(sf('JcCanvasDom', 'GRAPHICITEMS'), "graphicItems"),
        set(sf('JcCanvasDom', 'REAL_SIZE'), "realSize")]).

    
jmethod('JcCanvasDom', s, jnew, [l_canvasNode],
    [ret(alloc('JcCanvasDom', jinit_JcCanvasDom, [l_canvasNode], false))]).

jmethod('JcCanvasDom', i, jinit_JcCanvasDom, [l_canvasNode],
    [ret(overload(this, [jinit_JcCanvasDom__1, jinit_JcCanvasDom__2], [['L:JcNode'], ['L:JcCanvasJPanel']], [l_canvasNode]))]).

jmethod('JcCanvasDom', i, jinit_JcCanvasDom__1, [l_canvasNode],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_graphicsStrings), scall('JcGraphicsStrings', jm_getInstance, [])),
        set(fld(this, f_grid), new('JcGrid', [])),
        set(fld(fld(this, f_grid), f_grid), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [0, 0])),
        set(fld(this, f_dimension), new('JcIntegerDimension', [0, 0])),
        local(l_name, send(l_canvasNode, jm_getNodeName, [])),
        if(eq(send(l_name, jm_compareTo, [sf('JcCanvasDom', 'FRAME')]), 0), [
            set(fld(this, f_graphicItemHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_angleNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'ROTATE'), send(l_canvasNode, jm_getChildNodes, [])])),
            local(l_angleTextNode, send(l_angleNode, jm_getFirstChild, [])),
            local(l_angle, send(send(l_angleTextNode, jm_getNodeValue, []), jm_doubleValue, [])),
            do(send(this, jm_setAngle, [l_angle])),
            local(l_sizeNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'SIZE'), send(l_canvasNode, jm_getChildNodes, [])])),
            local(l_xNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'X'), send(l_sizeNode, jm_getChildNodes, [])])),
            local(l_xTextNode, send(l_xNode, jm_getFirstChild, [])),
            local(l_x, send(send(l_xTextNode, jm_getNodeValue, []), jm_intValue, [])),
            local(l_yNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'Y'), send(l_sizeNode, jm_getChildNodes, [])])),
            local(l_yTextNode, send(l_yNode, jm_getFirstChild, [])),
            local(l_y, send(send(l_yTextNode, jm_getNodeValue, []), jm_intValue, [])),
            do(send(this, jm_setWorkArea, [l_x, l_y])),
            local(l_zoomNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'ZOOM'), send(l_canvasNode, jm_getChildNodes, [])])),
            local(l_zoomTextNode, send(l_zoomNode, jm_getFirstChild, [])),
            do(send(fld(this, f_grid), jm_setZoom, [send(send(l_zoomTextNode, jm_getNodeValue, []), jm_intValue, [])])),
            local(l_gridNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'GRID'), send(l_canvasNode, jm_getChildNodes, [])])),
            local(l_gridSizeNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'SIZE'), send(l_gridNode, jm_getChildNodes, [])])),
            local(l_gridXNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'X'), send(l_gridSizeNode, jm_getChildNodes, [])])),
            local(l_gridXTextNode, send(l_gridXNode, jm_getFirstChild, [])),
            local(l_gridX, send(send(l_gridXTextNode, jm_getNodeValue, []), jm_intValue, [])),
            local(l_gridYNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'Y'), send(l_gridSizeNode, jm_getChildNodes, [])])),
            local(l_gridYTextNode, send(l_gridYNode, jm_getFirstChild, [])),
            local(l_gridY, send(send(l_gridYTextNode, jm_getNodeValue, []), jm_intValue, [])),
            do(send(this, jm_setGrid, [l_gridX, l_gridY])),
            local(l_enableNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'ENABLED'), send(l_gridNode, jm_getChildNodes, [])])),
            local(l_enableTextNode, send(l_enableNode, jm_getFirstChild, [])),
            do(send(fld(this, f_grid), jm_showGrid, [send(send(l_enableTextNode, jm_getNodeValue, []), jm_booleanValue, [])])),
            local(l_possibleNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcCanvasDom', 'POSSIBLE'), send(l_gridNode, jm_getChildNodes, [])])),
            local(l_possibleTextNode, send(l_possibleNode, jm_getFirstChild, [])),
            set(fld(fld(this, f_grid), f_isGridPossible), send(send(l_possibleTextNode, jm_getNodeValue, []), jm_booleanValue, [])),
            local(l_graphicItemNodeList, send(scall('JcDomHelper', jm_getInstance, []), jm_getChildrenWithoutTextNodes, [sf('JcCanvasDom', 'GRAPHICITEMS'), send(l_canvasNode, jm_getChildNodes, [])])),
            if(ne(l_graphicItemNodeList, null), [
                set(fld(this, f_graphicItemHashMap), send(scall('JcGraphicItemFactory', jm_getInstance, []), jm_getInstance, [l_graphicItemNodeList]))], [])], [
            throw(new('JcException', [cat(str("Frame Element Not Found but Found: "), str(l_name))]))])]).

    
jmethod('JcCanvasDom', i, jinit_JcCanvasDom__2, [l_canvasJPanel],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_graphicsStrings), scall('JcGraphicsStrings', jm_getInstance, [])),
        set(fld(this, f_angle), send(l_canvasJPanel, jm_getAngle, [])),
        set(fld(this, f_graphicItemHashMap), send(l_canvasJPanel, jm_getGraphicItemHashMap, [])),
        set(fld(this, f_dimension), send(l_canvasJPanel, jm_getCanvasDimension, [])),
        set(fld(this, f_grid), new('JcGrid', [send(l_canvasJPanel, jm_getGrid, [])])),
        set(fld(this, f_angle), send(l_canvasJPanel, jm_getAngle, []))]).

    
jmethod('JcCanvasDom', i, jm_getAngle, [],
    [nop,
        ret(fld(this, f_angle))]).

    
jmethod('JcCanvasDom', i, jm_getGraphicItemHashMap, [],
    [nop,
        ret(fld(this, f_graphicItemHashMap))]).

    
jmethod('JcCanvasDom', i, jm_setAngle, [l_angle],
    [nop,
        set(fld(this, f_angle), l_angle)]).

    
jmethod('JcCanvasDom', i, jm_setWorkArea, [l_x, l_y],
    [nop,
        do(send(this, jm_setDimension, [new('JcIntegerDimension', [l_x, l_y])]))]).

    
jmethod('JcCanvasDom', i, jm_setGrid, [l_gridX, l_gridY],
    [nop,
        set(fld(fld(this, f_grid), f_grid), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [l_gridX, l_gridY]))]).

    
jmethod('JcCanvasDom', i, jm_getPointNode, [l_point, l_pointName],
    [nop,
        local(l_document, scall('JcWorkAreaJPanel', jm_getDocument, [])),
        local(l_pointNode, send(l_document, jm_createElement, [l_pointName])),
        local(l_xNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'X')])),
        local(l_xTextNode, send(l_document, jm_createTextNode, [str(send(l_point, jm_getX, []))])),
        do(send(l_xNode, jm_appendChild, [l_xTextNode])),
        local(l_yNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'Y')])),
        local(l_yTextNode, send(l_document, jm_createTextNode, [str(send(l_point, jm_getY, []))])),
        do(send(l_yNode, jm_appendChild, [l_yTextNode])),
        do(send(l_pointNode, jm_appendChild, [l_xNode])),
        do(send(l_pointNode, jm_appendChild, [l_yNode])),
        ret(l_pointNode)]).

    
jmethod('JcCanvasDom', i, jm_toDom, [],
    [nop,
        local(l_document, scall('JcWorkAreaJPanel', jm_getDocument, [])),
        local(l_frameNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'FRAME')])),
        local(l_angleNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'ROTATE')])),
        local(l_angleTextNode, send(l_document, jm_createTextNode, [send(send(this, jm_getAngle, []), jm_toString, [])])),
        do(send(l_angleNode, jm_appendChild, [l_angleTextNode])),
        local(l_sizeNode, send(this, jm_getPointNode, [send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(send(this, jm_getDimension, []), jm_getWidth, []), send(send(this, jm_getDimension, []), jm_getHeight, [])]), sf('JcCanvasDom', 'SIZE')])),
        local(l_zoomNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'ZOOM')])),
        local(l_zoomTextNode, send(l_document, jm_createTextNode, [send(send(send(this, jm_getGrid, []), jm_getZoom, []), jm_toString, [])])),
        do(send(l_zoomNode, jm_appendChild, [l_zoomTextNode])),
        local(l_gridNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'GRID')])),
        local(l_gridSizeNode, send(this, jm_getPointNode, [fld(send(this, jm_getGrid, []), f_grid), sf('JcCanvasDom', 'SIZE')])),
        do(send(l_gridNode, jm_appendChild, [l_gridSizeNode])),
        local(l_enableNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'ENABLED')])),
        local(l_enableTextNode, send(l_document, jm_createTextNode, [send(send(send(this, jm_getGrid, []), jm_isGridOn, []), jm_toString, [])])),
        do(send(l_enableNode, jm_appendChild, [l_enableTextNode])),
        do(send(l_gridNode, jm_appendChild, [l_enableNode])),
        local(l_possibleNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'POSSIBLE')])),
        local(l_possibleTextNode, send(l_document, jm_createTextNode, [send(send(send(this, jm_getGrid, []), jm_isGridPossible, []), jm_toString, [])])),
        do(send(l_possibleNode, jm_appendChild, [l_possibleTextNode])),
        do(send(l_gridNode, jm_appendChild, [l_possibleNode])),
        local(l_realSizeNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'REAL_SIZE')])),
        local(l_vectorCenterGenerator, new('JcVectorCenterGenerator', [])),
        do(send(l_vectorCenterGenerator, jm_calculate, [send(this, jm_getGraphicItemHashMap, [])])),
        local(l_widthNode, send(l_document, jm_createElement, [fld(fld(this, f_graphicsStrings), f_WIDTH)])),
        local(l_widthTextNode, send(l_document, jm_createTextNode, [str(send(l_vectorCenterGenerator, jm_getWidth, []))])),
        do(send(l_widthNode, jm_appendChild, [l_widthTextNode])),
        do(send(l_realSizeNode, jm_appendChild, [l_widthNode])),
        local(l_heightNode, send(l_document, jm_createElement, [fld(fld(this, f_graphicsStrings), f_HEIGHT)])),
        local(l_heightTextNode, send(l_document, jm_createTextNode, [str(send(l_vectorCenterGenerator, jm_getHeight, []))])),
        do(send(l_heightNode, jm_appendChild, [l_heightTextNode])),
        do(send(l_realSizeNode, jm_appendChild, [l_heightNode])),
        do(send(l_frameNode, jm_appendChild, [l_angleNode])),
        do(send(l_frameNode, jm_appendChild, [l_sizeNode])),
        do(send(l_frameNode, jm_appendChild, [l_zoomNode])),
        do(send(l_frameNode, jm_appendChild, [l_gridNode])),
        do(send(l_frameNode, jm_appendChild, [l_realSizeNode])),
        local(l_graphicItemNode, send(l_document, jm_createElement, [sf('JcCanvasDom', 'GRAPHICITEMS')])),
        local(l_graphicItemArray, send(send(send(this, jm_getGraphicItemHashMap, []), jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(fld(this, f_graphicItemHashMap), jm_get, [idx(l_graphicItemArray, l_index)])),
            if(eq(send(l_item, jm_getName, []), scall('JcLinesGraphicItem', jm_getStaticName, [])), [
                if(send(l_item, jm_isValid, []), [
                    do(send(l_graphicItemNode, jm_appendChild, [send(l_item, jm_toDom, [this])]))], [])], [])]),
        do(send(l_frameNode, jm_appendChild, [l_graphicItemNode])),
        ret(l_frameNode)]).

    
jmethod('JcCanvasDom', i, jm_getDimension, [],
    [nop,
        ret(fld(this, f_dimension))]).

    
jmethod('JcCanvasDom', i, jm_setDimension, [l_dimension],
    [nop,
        set(fld(this, f_dimension), l_dimension)]).

    
jmethod('JcCanvasDom', i, jm_getGrid, [],
    [nop,
        ret(fld(this, f_grid))]).

