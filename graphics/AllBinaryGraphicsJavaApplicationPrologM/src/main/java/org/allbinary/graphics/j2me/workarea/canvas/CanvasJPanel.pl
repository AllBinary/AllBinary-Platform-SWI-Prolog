% Generated Code Do Not Modify

jclass('JcCanvasJPanel', 'JcJPanel', ['JcMouseListener', 'JcMouseMotionListener', 'JcKeyListener', 'JcMyGraphicItemEventListener'], [f_logUtil = null, f_guiLog = null, f_gameInputStrings = null, f_selectedTool = null, f_graphicItemHashMap = null, f_canvasDimension = null, f_angle = 0.0, f_canvasTreeNode = null, f_frameLabel = null, f_workAreaJTreeJPanel = null, f_grid = null], ['frame' = 0, 'gridColor' = null, 'backgroundColor' = null], 'org.allbinary.graphics.j2me.workarea.canvas', class).

jmethod('JcCanvasJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, [])),
        set(sf('JcCanvasJPanel', 'frame'), 0),
        set(sf('JcCanvasJPanel', 'gridColor'), new('JcColor', [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), jm_intValue, [])])),
        set(sf('JcCanvasJPanel', 'backgroundColor'), new('JcColor', [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_CLEAR_COLOR), jm_intValue, [])]))]).

    
jmethod('JcCanvasJPanel', s, jnew, [l_workAreaJTreeJPanel, l_dimension, l_x, l_y],
    [ret(alloc('JcCanvasJPanel', jinit_JcCanvasJPanel, [l_workAreaJTreeJPanel, l_dimension, l_x, l_y], false))]).

jmethod('JcCanvasJPanel', i, jinit_JcCanvasJPanel, [l_workAreaJTreeJPanel, l_dimension, l_x, l_y],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_guiLog), scall('JcGuiLog', jm_getInstance, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_selectedTool), null),
        set(fld(this, f_angle), 0.0),
        set(fld(this, f_grid), new('JcGrid', [])),
        try([
            set(fld(this, f_workAreaJTreeJPanel), l_workAreaJTreeJPanel),
            do(send(this, jm_initComponents, [])),
            do(send(this, jm_initMyComponents, [])),
            do(send(this, jm_setSize, [l_dimension])),
            do(send(this, jm_setCanvasSize, [l_x, l_y]))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'GRAPHICSCREATION')]), [
                do(send(fld(this, f_guiLog), jm_put, ["Constructor Error", this, "contructor", l_e]))], [])])], none)]).

    
jmethod('JcCanvasJPanel', s, jnew, [l_workAreaJTreeJPanel, l_dimension, l_canvasDom],
    [ret(alloc('JcCanvasJPanel', jinit_JcCanvasJPanel, [l_workAreaJTreeJPanel, l_dimension, l_canvasDom], false))]).

jmethod('JcCanvasJPanel', i, jinit_JcCanvasJPanel, [l_workAreaJTreeJPanel, l_dimension, l_canvasDom],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_guiLog), scall('JcGuiLog', jm_getInstance, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_selectedTool), null),
        set(fld(this, f_angle), 0.0),
        set(fld(this, f_grid), new('JcGrid', [send(l_canvasDom, jm_getGrid, [])])),
        try([
            set(fld(this, f_workAreaJTreeJPanel), l_workAreaJTreeJPanel),
            do(send(this, jm_initComponents, [])),
            do(send(this, jm_initMyComponents, [])),
            do(send(this, jm_setSize, [l_dimension])),
            do(send(this, jm_setCanvasSize, [send(send(l_canvasDom, jm_getDimension, []), jm_getWidth, []), send(send(l_canvasDom, jm_getDimension, []), jm_getHeight, [])])),
            set(fld(this, f_graphicItemHashMap), send(l_canvasDom, jm_getGraphicItemHashMap, [])),
            local(l_graphicItemArray, send(send(fld(this, f_graphicItemHashMap), jm_keySet, []), jm_toArray, [])),
            local(l_size, alen(l_graphicItemArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_graphicItemTreeNode, idx(l_graphicItemArray, l_index)),
                do(send(fld(this, f_canvasTreeNode), jm_add, [l_graphicItemTreeNode]))]),
            do(send(this, jm_repaint, [])),
            do(send(this, jm_setAngle, [send(l_canvasDom, jm_getAngle, [])])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_updateTree, [])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_expand, [])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, []))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'GRAPHICSCREATION')]), [
                do(send(fld(this, f_guiLog), jm_put, ["Constructor Error", this, "contructor", l_e]))], [])])], none)]).

    
jmethod('JcCanvasJPanel', i, jm_initMyComponents, [],
    [nop,
        set(fld(this, f_frameLabel), new('JcCanvasTreeLabel', [cat(str("FrameLabel"), str(send(sf('JcCanvasJPanel', 'frame'), jm_toString, [])))])),
        set(fld(this, f_canvasTreeNode), new('JcDefaultMutableTreeNode', [fld(this, f_frameLabel)])),
        do(pre(sf('JcCanvasJPanel', 'frame'), i, 1)),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_add, [send(this, jm_getTreeNode, [])])),
        set(fld(this, f_graphicItemHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        set(fld(fld(this, f_grid), f_grid), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [0, 0])),
        do(send(this, jm_setCanvasDimension, [new('JcIntegerDimension', [0, 0])])),
        set(fld(this, f_selectedTool), null),
        do(send(this, jm_addKeyListener, [this])),
        do(send(this, jm_addMouseListener, [this])),
        do(send(this, jm_addMouseMotionListener, [this])),
        do(scall('JcMyGraphicItemEventService', jm_addListener, [this]))]).

    
jmethod('JcCanvasJPanel', i, jm_getTreeNode, [],
    [nop,
        ret(fld(this, f_canvasTreeNode))]).

    
jmethod('JcCanvasJPanel', i, jm_initComponents, [],
    [nop,
        do(send(this, jm_setLayout, [new('JcGridLayout', [1, 1])]))]).

    
jmethod('JcCanvasJPanel', i, jm_setCanvasSize, [l_x, l_y],
    [nop,
        set(fld(fld(this, f_grid), f_isGridPossible), true),
        if(cmp(le, l_x, 0), [
            set(fld(fld(this, f_grid), f_isGridPossible), false),
            throw(new('JcGraphicsException', [cat(str("X Size Error: "), str(l_x)), this, "setWorkAreaSize"]))], []),
        if(cmp(le, l_y, 0), [
            set(fld(fld(this, f_grid), f_isGridPossible), false),
            throw(new('JcGraphicsException', [cat(str("Y Size Error: "), str(l_y)), this, "setWorkAreaSize"]))], []),
        if(cmp(gt, l_x, send(this, jm_getWidth, [])), [
            set(fld(fld(this, f_grid), f_isGridPossible), false)], []),
        if(cmp(gt, l_y, send(this, jm_getHeight, [])), [
            set(fld(fld(this, f_grid), f_isGridPossible), false)], []),
        do(send(this, jm_setCanvasDimension, [new('JcIntegerDimension', [l_x, l_y])])),
        set(fld(fld(this, f_grid), f_isChanged), true)]).

    
jmethod('JcCanvasJPanel', i, jm_setGrid, [l_point],
    [nop,
        do(send(this, jm_setGrid, [send(l_point, jm_getX, []), send(l_point, jm_getY, [])]))]).

    
jmethod('JcCanvasJPanel', i, jm_setGrid, [l_xSize, l_ySize],
    [nop,
        try([
            if(or(cmp(ge, l_xSize, bin(i, div, send(send(this, jm_getCanvasDimension, []), jm_getWidth, []), 2)), cmp(lt, l_xSize, 1)), [
                throw(new('JcGraphicsException', [cat(str(cat(str(cat(str("X Size Error: "), str(l_xSize))), str(" WorkArea X: "))), str(send(send(this, jm_getCanvasDimension, []), jm_getWidth, []))), this, "setGrid"]))], []),
            if(or(cmp(ge, l_ySize, bin(i, div, send(send(this, jm_getCanvasDimension, []), jm_getHeight, []), 2)), cmp(lt, l_ySize, 1)), [
                throw(new('JcGraphicsException', [cat(str(cat(str(cat(str("Y Size Error"), str(l_ySize))), str(" WorkArea Y: "))), str(send(send(this, jm_getCanvasDimension, []), jm_getHeight, []))), this, "setGrid"]))], []),
            set(fld(fld(this, f_grid), f_grid), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [l_xSize, l_ySize])),
            set(fld(fld(this, f_grid), f_isChanged), true)], [c(['JcException'], l_e, [])], none)]).

    
jmethod('JcCanvasJPanel', i, jm_setDefaultGrid, [],
    [nop,
        local(l_xPixelsPerWorkAreaPixel, bin(i, div, send(this, jm_getWidth, []), send(send(this, jm_getCanvasDimension, []), jm_getWidth, []))),
        local(l_yPixelsPerWorkAreaPixel, bin(i, div, send(this, jm_getHeight, []), send(send(this, jm_getCanvasDimension, []), jm_getHeight, []))),
        do(send(this, jm_setGrid, [1, 1])),
        set(fld(fld(this, f_grid), f_isChanged), true)]).

    
jmethod('JcCanvasJPanel', i, jm_getAngle, [],
    [nop,
        ret(fld(this, f_angle))]).

    
jmethod('JcCanvasJPanel', i, jm_setAngle, [l_angle],
    [nop,
        set(fld(this, f_angle), l_angle)]).

    
jmethod('JcCanvasJPanel', i, jm_addAngle, [l_angle],
    [nop,
        do(send(this, jm_setAngle, [bin(d, add, fld(this, f_angle), l_angle)]))]).

    
jmethod('JcCanvasJPanel', i, jm_explodeAll, [],
    [nop,
        local(l_newPoints, new('JcBasicArrayListD', [])),
        local(l_graphicItemArray, send(send(send(this, jm_getGraphicItemHashMap, []), jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_graphicItemNode, idx(l_graphicItemArray, l_index)),
            local(l_graphicItem, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [l_graphicItemNode])),
            if(eq(send(l_graphicItem, jm_getName, []), scall('JcLinesGraphicItem', jm_getStaticName, [])), [
                while(cmp(gt, send(send(l_graphicItem, jm_getPointsInterface, []), jm_getSize, []), 2), [
                    local(l_newGraphicItem, send(send(scall('JcGraphicItemFactory', jm_getInstance, []), jm_getInstance, [send(l_graphicItem, jm_getName, [])]), jm_getInstance, [this])),
                    local(l_pointOne, scall('JcGPoint', jm_getInstance, [send(l_graphicItem, jm_removePoint, [])])),
                    local(l_pointTwo, scall('JcGPoint', jm_getInstance, [send(l_graphicItem, jm_removePoint, [])])),
                    if(and(ne(l_pointOne, null), ne(l_pointTwo, null)), [
                        do(send(l_newGraphicItem, jm_addPoint, [l_pointOne])),
                        do(send(l_newGraphicItem, jm_addPoint, [l_pointTwo]))], []),
                    do(send(l_newPoints, jm_add, [l_newGraphicItem]))])], [])]),
        local(l_size2, send(l_newPoints, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            local(l_newGraphicItem, send(l_newPoints, jm_get, [l_index])),
            do(send(fld(this, f_canvasTreeNode), jm_add, [send(l_newGraphicItem, jm_getTreeNode, [])])),
            do(send(send(this, jm_getGraphicItemHashMap, []), jm_put, [send(l_newGraphicItem, jm_getTreeNode, []), l_newGraphicItem]))]),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_updateTree, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_expand, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_explode, [l_howMuch, l_explosionType],
    [nop,
        local(l_graphicItemArray, send(send(send(this, jm_getGraphicItemHashMap, []), jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [idx(l_graphicItemArray, l_index)])),
            local(l_basicArrayList, send(scall('JcVectorExplosionGenerator', jm_getInstance, []), jm_createList, [send(send(l_item, jm_getPointsInterface, []), jm_getPoints, []), l_howMuch, fld(scall('JcVectorExplosionGenerator', jm_getInstance, []), f_RANDOM)])),
            local(l_newPoints, new('JcPoints', [])),
            do(send(l_newPoints, jm_addPoints, [l_basicArrayList])),
            do(send(l_item, jm_setPointsInterface, [l_newPoints])),
            local(l_angleDelta, send(scall('JcRandomRotationFactory', jm_getInstance, []), jm_getNextRandomAngle, [l_howMuch])),
            do(send(l_item, jm_setAngle, [l_angleDelta]))]),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_mirror, [],
    [nop,
        local(l_width, send(send(this, jm_getCanvasDimension, []), jm_getWidth, [])),
        local(l_graphicItemArray, send(send(send(this, jm_getGraphicItemHashMap, []), jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [idx(l_graphicItemArray, l_index)])),
            local(l_basicArrayList, send(scall('JcVectorMirrorGenerator', jm_getInstance, []), jm_getInstance, [send(send(l_item, jm_getPointsInterface, []), jm_getPoints, []), l_width])),
            local(l_newPoints, new('JcPoints', [])),
            do(send(l_newPoints, jm_addPoints, [l_basicArrayList])),
            do(send(l_item, jm_setPointsInterface, [l_newPoints]))]),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_center, [],
    [nop,
        do(send(new('JcVectorCenterGenerator', []), jm_transform, [send(this, jm_getGraphicItemHashMap, [])])),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_setNewTool, [],
    [nop,
        try([
            do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Tool Selected"])),
            set(fld(this, f_selectedTool), send(send(scall('JcToolFactory', jm_getInstance, []), jm_getSelectedToolFactory, []), jm_getInstance, [this])),
            local(l_newNode, send(fld(this, f_selectedTool), jm_getTreeNode, [])),
            do(send(send(this, jm_getGraphicItemHashMap, []), jm_put, [l_newNode, fld(this, f_selectedTool)])),
            do(send(fld(this, f_canvasTreeNode), jm_add, [l_newNode])),
            if(eq(send(this, jm_getSelectedTool, []), null), [
                throw(new('JcGraphicsException', ["No Tool Selected", this, "setSelectedTool"]))], [])], [c(['JcException'], l_e, [])], none)]).

    
jmethod('JcCanvasJPanel', i, jm_duplicateGraphicItem, [l_graphicItem],
    [nop,
        local(l_graphicItemClone, send(l_graphicItem, jm_duplicate, [])),
        do(send(send(this, jm_getGraphicItemHashMap, []), jm_put, [send(l_graphicItemClone, jm_getTreeNode, []), l_graphicItemClone])),
        do(send(fld(this, f_canvasTreeNode), jm_add, [send(l_graphicItemClone, jm_getTreeNode, [])]))]).

    
jmethod('JcCanvasJPanel', i, jm_duplicateGraphicItemHashMap, [l_hashMap],
    [nop,
        local(l_mutableTreeNodeArray, send(send(l_hashMap, jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_mutableTreeNodeArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_treeNode, idx(l_mutableTreeNodeArray, l_index)),
            local(l_graphicItem, send(l_hashMap, jm_get, [l_treeNode])),
            do(send(this, jm_duplicateGraphicItem, [l_graphicItem]))])]).

    
jmethod('JcCanvasJPanel', i, jm_getGraphicItemHashMap, [],
    [nop,
        ret(fld(this, f_graphicItemHashMap))]).

    
jmethod('JcCanvasJPanel', i, jm_getXPixelsPerWorkAreaPixel, [],
    [nop,
        local(l_x, bin(i, div, bin(i, mul, send(fld(send(this, jm_getGrid, []), f_grid), jm_getX, []), bin(i, sub, send(this, jm_getWidth, []), 10)), send(send(this, jm_getCanvasDimension, []), jm_getWidth, []))),
        if(eq(send(send(this, jm_getGrid, []), jm_getZoom, []), 1), [
            ret(1)], [
            ret(l_x)])]).

    
jmethod('JcCanvasJPanel', i, jm_getYPixelsPerWorkAreaPixel, [],
    [nop,
        local(l_y, bin(i, div, bin(i, mul, send(fld(send(this, jm_getGrid, []), f_grid), jm_getY, []), bin(i, sub, send(this, jm_getHeight, []), 10)), send(send(this, jm_getCanvasDimension, []), jm_getHeight, []))),
        if(eq(send(send(this, jm_getGrid, []), jm_getZoom, []), 1), [
            ret(1)], [
            ret(l_y)])]).

    
jmethod('JcCanvasJPanel', i, jm_getSelectedTool, [],
    [nop,
        ret(fld(this, f_selectedTool))]).

    
jmethod('JcCanvasJPanel', i, jm_drawItems, [l_graphics],
    [nop,
        local(l_angleDouble, fld(this, f_angle)),
        local(l_graphicItemArray, send(send(send(this, jm_getGraphicItemHashMap, []), jm_keySet, []), jm_toArray, [])),
        local(l_size, alen(l_graphicItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_item, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [idx(l_graphicItemArray, l_index)])),
            do(send(l_item, jm_paint, [l_graphics, l_angleDouble, send(this, jm_getCanvasDimension, []), send(this, jm_getXPixelsPerWorkAreaPixel, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])]))])]).

    
jmethod('JcCanvasJPanel', i, jm_drawGrid, [l_graphics],
    [nop,
        local(l_xAdjust, bin(i, div, bin(i, rem, send(this, jm_getWidth, []), send(this, jm_getXPixelsPerWorkAreaPixel, [])), 2)),
        local(l_yAdjust, bin(i, div, bin(i, rem, send(this, jm_getHeight, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])), 2)),
        local(l_xLeft, l_xAdjust),
        local(l_yUpper, l_yAdjust),
        local(l_xRight, bin(i, sub, send(this, jm_getWidth, []), l_xAdjust)),
        local(l_yLower, bin(i, sub, send(this, jm_getHeight, []), l_yAdjust)),
        do(send(l_graphics, jm_setColor, [sf('JcCanvasJPanel', 'gridColor')])),
        for([local(l_value, l_yAdjust)], cmp(le, l_value, bin(i, sub, send(this, jm_getHeight, []), l_yAdjust)), [set(l_value, bin(i, add, l_value, send(this, jm_getYPixelsPerWorkAreaPixel, [])))], [
            do(send(l_graphics, jm_drawLine, [l_xLeft, l_value, l_xRight, l_value]))]),
        for([local(l_value, l_xAdjust)], cmp(le, l_value, bin(i, sub, send(this, jm_getWidth, []), l_xAdjust)), [set(l_value, bin(i, add, l_value, send(this, jm_getYPixelsPerWorkAreaPixel, [])))], [
            do(send(l_graphics, jm_drawLine, [l_value, l_yUpper, l_value, l_yLower]))])]).

    
jmethod('JcCanvasJPanel', i, jm_paint, [l_graphics],
    [nop,
        try([
            if(fld(send(this, jm_getGrid, []), f_isChanged), [
                do(send(l_graphics, jm_setColor, [sf('JcCanvasJPanel', 'backgroundColor')])),
                do(send(l_graphics, jm_fillRect, [0, 0, send(this, jm_getWidth, []), send(this, jm_getHeight, [])])),
                if(and(and(cmp(gt, send(send(this, jm_getGrid, []), jm_getZoom, []), 2), fld(send(this, jm_getGrid, []), f_isGridOn)), fld(send(this, jm_getGrid, []), f_isGridPossible)), [
                    do(send(this, jm_setDefaultGrid, [])),
                    do(send(this, jm_drawGrid, [l_graphics]))], []),
                do(send(this, jm_drawItems, [l_graphics])),
                do(send(l_graphics, jm_drawString, [send(send(this, jm_getAngle, []), jm_toString, []), bin(i, sub, send(this, jm_getWidth, []), 75), bin(i, sub, send(this, jm_getHeight, []), 15)])),
                set(fld(fld(this, f_grid), f_isChanged), false)], [])], [c(['JcException'], l_e, [])], none)]).

    
jmethod('JcCanvasJPanel', i, jm_repaint, [],
    [nop,
        if(ne(fld(this, f_grid), null), [
            set(fld(fld(this, f_grid), f_isChanged), true)], []),
        do(sup(this, 'JcJPanel', jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_toDom, [],
    [nop,
        ret(send(new('JcCanvasDom', [this]), jm_toDom, []))]).

    
jmethod('JcCanvasJPanel', i, jm_changed, [],
    [nop,
        set(fld(fld(this, f_grid), f_isChanged), true)]).

    
jmethod('JcCanvasJPanel', i, jm_mouseClicked, [l_mouseEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatusNoLog, [cat(str(fld(scall('JcMouseStrings', jm_getInstance, []), f_MOUSE_CLICKED_LABEL)), str(send(this, jm_logMouseEvent, [l_mouseEvent])))])),
        if(and(ne(send(this, jm_getSelectedTool, []), null), send(send(this, jm_getSelectedTool, []), jm_isActive, [])), [
            local(l_graphicItem, send(this, jm_getSelectedTool, [])),
            do(send(l_graphicItem, jm_mouseClicked, [l_mouseEvent, send(this, jm_getXPixelsPerWorkAreaPixel, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])]))], [
            do(send(this, jm_setNewTool, [])),
            local(l_graphicItem, send(this, jm_getSelectedTool, [])),
            if(ne(l_graphicItem, null), [
                do(send(l_graphicItem, jm_mouseClicked, [l_mouseEvent, send(this, jm_getXPixelsPerWorkAreaPixel, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])]))], [])]),
        set(fld(fld(this, f_grid), f_isChanged), true),
        do(send(this, jm_repaint, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_updateTree, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_expand, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_mouseEntered, [l_mouseEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatusNoLog, [send(this, jm_logMouseEvent, [l_mouseEvent])]))]).

    
jmethod('JcCanvasJPanel', i, jm_mouseExited, [l_mouseEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatusNoLog, [send(this, jm_logMouseEvent, [l_mouseEvent])]))]).

    
jmethod('JcCanvasJPanel', i, jm_mousePressed, [l_mouseEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatusNoLog, [cat(str(fld(scall('JcMouseStrings', jm_getInstance, []), f_MOUSE_PRESSED_LABEL)), str(send(this, jm_logMouseEvent, [l_mouseEvent])))])),
        if(ne(send(this, jm_getSelectedTool, []), null), [
            local(l_graphicItem, send(this, jm_getSelectedTool, [])),
            do(send(l_graphicItem, jm_mousePressed, [l_mouseEvent, send(this, jm_getXPixelsPerWorkAreaPixel, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])]))], []),
        do(send(this, jm_requestFocus, [])),
        set(fld(fld(this, f_grid), f_isChanged), true),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_mouseReleased, [l_mouseEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatusNoLog, [cat(str(fld(scall('JcMouseStrings', jm_getInstance, []), f_MOUSE_RELEASED_LABEL)), str(send(this, jm_logMouseEvent, [l_mouseEvent])))])),
        local(l_graphicItem, send(this, jm_getSelectedTool, [])),
        if(ne(l_graphicItem, null), [
            do(send(l_graphicItem, jm_mouseReleased, [l_mouseEvent, send(this, jm_getXPixelsPerWorkAreaPixel, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])]))], []),
        do(send(this, jm_requestFocus, [])),
        set(fld(fld(this, f_grid), f_isChanged), true),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_mouseDragged, [l_mouseEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatusNoLog, [cat(str(fld(scall('JcMouseStrings', jm_getInstance, []), f_MOUSE_DRAGGED_LABEL)), str(send(this, jm_logMouseEvent, [l_mouseEvent])))])),
        local(l_graphicItem, send(this, jm_getSelectedTool, [])),
        if(ne(l_graphicItem, null), [
            do(send(l_graphicItem, jm_mouseDragged, [l_mouseEvent, send(this, jm_getXPixelsPerWorkAreaPixel, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])]))], []),
        do(send(this, jm_requestFocus, [])),
        set(fld(fld(this, f_grid), f_isChanged), true),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_mouseMoved, [l_mouseEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatusNoLog, [cat(str(fld(scall('JcMouseStrings', jm_getInstance, []), f_MOUSE_MOVED_LABEL)), str(send(this, jm_logMouseEvent, [l_mouseEvent])))])),
        if(and(ne(send(this, jm_getSelectedTool, []), null), send(send(this, jm_getSelectedTool, []), jm_isActive, [])), [
            local(l_graphicItem, send(this, jm_getSelectedTool, [])),
            do(send(l_graphicItem, jm_mouseMoved, [l_mouseEvent, send(this, jm_getXPixelsPerWorkAreaPixel, []), send(this, jm_getYPixelsPerWorkAreaPixel, [])]))], []),
        do(send(this, jm_requestFocus, [])),
        set(fld(fld(this, f_grid), f_isChanged), true),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_logMouseEvent, [l_mouseEvent],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPositionStrings', jm_getInstance, []), f_X_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [bin(i, div, send(l_mouseEvent, jm_getX, []), send(this, jm_getXPixelsPerWorkAreaPixel, []))])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPositionStrings', jm_getInstance, []), f_Y_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [bin(i, div, send(l_mouseEvent, jm_getY, []), send(this, jm_getYPixelsPerWorkAreaPixel, []))])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcCanvasJPanel', i, jm_keyPressed, [l_keyEvent],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Key Pressed"])),
        try([
            local(l_graphicItemArray, send(send(fld(this, f_graphicItemHashMap), jm_keySet, []), jm_toArray, [])),
            local(l_size, alen(l_graphicItemArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_graphicItemInterface, send(fld(this, f_graphicItemHashMap), jm_get, [idx(l_graphicItemArray, l_index)])),
                local(l_keyCode, send(l_keyEvent, jm_getKeyCode, [])),
                if(send(l_graphicItemInterface, jm_isActive, []), [
                    if(eq(l_keyCode, fld(l_keyEvent, f_VK_UP)), [
                        do(send(l_graphicItemInterface, jm_translate, [0, neg(i, 1)]))], [
                        if(eq(l_keyCode, fld(l_keyEvent, f_VK_DOWN)), [
                        do(send(l_graphicItemInterface, jm_translate, [0, 1]))], [
                        if(eq(l_keyCode, fld(l_keyEvent, f_VK_LEFT)), [
                        do(send(l_graphicItemInterface, jm_translate, [neg(i, 1), 0]))], [
                        if(eq(l_keyCode, fld(l_keyEvent, f_VK_RIGHT)), [
                        do(send(l_graphicItemInterface, jm_translate, [1, 0]))], [])])])])], [])])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_KEY_PRESSED), l_e]))])], none),
        if(and(ne(send(this, jm_getSelectedTool, []), null), send(send(this, jm_getSelectedTool, []), jm_isActive, [])), [
            do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Key Pressed for Tool"])),
            local(l_graphicItem, send(this, jm_getSelectedTool, [])),
            do(send(l_graphicItem, jm_keyPressed, [l_keyEvent]))], [
            do(send(this, jm_setNewTool, []))]),
        set(fld(fld(this, f_grid), f_isChanged), true),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_keyReleased, [l_keyEvent],
    [nop]).

    
jmethod('JcCanvasJPanel', i, jm_keyTyped, [l_keyEvent],
    [nop]).

    
jmethod('JcCanvasJPanel', i, jm_delete, [l_evt],
    [nop,
        do(send(send(this, jm_getGraphicItemHashMap, []), jm_remove, [send(l_evt, jm_getTreeNode, [])])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_updateTree, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_expand, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, []))]).

    
jmethod('JcCanvasJPanel', i, jm_deselect, [l_evt],
    [nop,
        local(l_graphicItemInterface, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [send(l_evt, jm_getTreeNode, [])])),
        if(ne(l_graphicItemInterface, null), [
            do(send(l_graphicItemInterface, jm_setColor, [sf('JcColor', 'WHITE')])),
            do(send(l_graphicItemInterface, jm_deactivate, [])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, []))], [])]).

    
jmethod('JcCanvasJPanel', i, jm_highlight, [l_evt],
    [nop,
        local(l_graphicItemInterface, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [send(l_evt, jm_getTreeNode, [])])),
        if(ne(l_graphicItemInterface, null), [
            do(send(l_graphicItemInterface, jm_setColor, [sf('JcColor', 'YELLOW')])),
            do(send(l_graphicItemInterface, jm_activate, [])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, []))], [])]).

    
jmethod('JcCanvasJPanel', i, jm_duplicate, [],
    [nop,
        local(l_newCanvasJPanel, new('JcCanvasJPanel', [fld(this, f_workAreaJTreeJPanel), send(this, jm_getSize, []), send(send(this, jm_getCanvasDimension, []), jm_getWidth, []), send(send(this, jm_getCanvasDimension, []), jm_getHeight, [])])),
        do(send(l_newCanvasJPanel, jm_setGrid, [send(send(this, jm_getGrid, []), jm_getGrid, [])])),
        do(send(l_newCanvasJPanel, jm_setAngle, [send(this, jm_getAngle, [])])),
        do(send(l_newCanvasJPanel, jm_duplicateGraphicItemHashMap, [send(this, jm_getGraphicItemHashMap, [])])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_updateTree, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_expand, [])),
        do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, [])),
        ret(l_newCanvasJPanel)]).

    
jmethod('JcCanvasJPanel', i, jm_duplicate, [l_event],
    [nop,
        local(l_treeNode, send(l_event, jm_getTreeNode, [])),
        local(l_graphicItem, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [l_treeNode])),
        if(ne(l_graphicItem, null), [
            do(send(this, jm_duplicateGraphicItem, [l_graphicItem])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_updateTree, [])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_expand, [])),
            do(send(fld(this, f_workAreaJTreeJPanel), jm_repaint, []))], [])]).

    
jmethod('JcCanvasJPanel', i, jm_rotate, [l_event],
    [nop,
        local(l_treeNode, send(l_event, jm_getTreeNode, [])),
        local(l_graphicItem, send(send(this, jm_getGraphicItemHashMap, []), jm_get, [l_treeNode])),
        if(ne(l_graphicItem, null), [
            do(send(l_graphicItem, jm_addAngle, [send(l_event, jm_getAngle, [])]))], [])]).

    
jmethod('JcCanvasJPanel', i, jm_getCanvasDimension, [],
    [nop,
        ret(fld(this, f_canvasDimension))]).

    
jmethod('JcCanvasJPanel', i, jm_setCanvasDimension, [l_canvasDimension],
    [nop,
        set(fld(this, f_canvasDimension), l_canvasDimension)]).

    
jmethod('JcCanvasJPanel', i, jm_getGrid, [],
    [nop,
        ret(fld(this, f_grid))]).

