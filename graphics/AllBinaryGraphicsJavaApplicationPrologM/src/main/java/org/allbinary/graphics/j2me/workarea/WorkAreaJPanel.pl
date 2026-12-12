% Generated Code Do Not Modify

jclass('JcWorkAreaJPanel', 'JcJPanel', ['JcWorkAreaJPanelInterface', 'JcMyCanvasEventListener', 'JcEventListener', 'JcRunnable'], [f_logUtil = null, f_canvasJPanelList = null, f_canvasHolderJPanel = null, f_name = null, f_selectedFrame = 0, f_propertiesJPanel = null, f_workAreaJTreeJPanel = null, f_isPlaying = false, f_innerJPanel = null], ['document' = null], 'org.allbinary.graphics.j2me.workarea', class).

jmethod('JcWorkAreaJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcWorkAreaJPanel', s, jnew, [l_name, l_dimension, l_x, l_y],
    [ret(alloc('JcWorkAreaJPanel', jinit_JcWorkAreaJPanel, [l_name, l_dimension, l_x, l_y], false))]).

jmethod('JcWorkAreaJPanel', i, jinit_JcWorkAreaJPanel, [l_name, l_dimension, l_x, l_y],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isPlaying), false),
        try([
            do(send(this, jm_initComponents, [])),
            set(fld(this, f_name), l_name),
            do(send(this, jm_initMyComponents, [l_dimension])),
            set(fld(this, f_workAreaJTreeJPanel), new('JcWorkAreaJTreeJPanel', [fld(this, f_name)])),
            local(l_canvasJPanel, new('JcCanvasJPanel', [fld(this, f_workAreaJTreeJPanel), send(this, jm_getSize, []), l_x, l_y])),
            do(send(fld(this, f_canvasJPanelList), jm_add, [l_canvasJPanel])),
            set(fld(this, f_selectedFrame), 0),
            do(send(fld(this, f_propertiesJPanel), jm_set, [fld(this, f_workAreaJTreeJPanel)])),
            do(send(fld(this, f_canvasHolderJPanel), jm_add, [l_canvasJPanel]))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcWorkAreaJPanel', s, jnew, [l_workAreaDom, l_dimension],
    [ret(alloc('JcWorkAreaJPanel', jinit_JcWorkAreaJPanel, [l_workAreaDom, l_dimension], false))]).

jmethod('JcWorkAreaJPanel', i, jinit_JcWorkAreaJPanel, [l_workAreaDom, l_dimension],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_isPlaying), false),
        try([
            do(send(this, jm_initComponents, [])),
            set(fld(this, f_name), send(l_workAreaDom, jm_getName, [])),
            do(send(this, jm_initMyComponents, [l_dimension])),
            local(l_canvasNodeList, send(l_workAreaDom, jm_getCanvasNodes, [])),
            local(l_numberOfFrames, send(l_canvasNodeList, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_numberOfFrames), [do(pre(l_index, i, 1))], [
                local(l_node, send(l_canvasNodeList, jm_get, [l_index])),
                local(l_canvasJPanel, new('JcCanvasJPanel', [fld(this, f_workAreaJTreeJPanel), send(this, jm_getSize, []), new('JcCanvasDom', [l_node])])),
                do(send(fld(this, f_canvasJPanelList), jm_add, [l_canvasJPanel]))]),
            set(fld(this, f_selectedFrame), 0),
            do(send(fld(this, f_canvasHolderJPanel), jm_add, [send(this, jm_getCurrentFrame, [])])),
            do(send(fld(this, f_propertiesJPanel), jm_set, [fld(this, f_workAreaJTreeJPanel)]))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'LOADINGERROR')]), [
                do(send(fld(this, f_logUtil), jm_put, ["Constructor Error", this, "WorkAreaJPanel", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcWorkAreaJPanel', i, jm_initMyComponents, [l_dimension],
    [nop,
        set(fld(this, f_workAreaJTreeJPanel), new('JcWorkAreaJTreeJPanel', [fld(this, f_name)])),
        set(fld(this, f_canvasHolderJPanel), new('JcJPanel', [])),
        do(send(fld(this, f_canvasHolderJPanel), jm_setSize, [l_dimension])),
        do(send(fld(this, f_canvasHolderJPanel), jm_setLayout, [new('JcGridLayout', [1, 1])])),
        do(send(this, jm_setSize, [l_dimension])),
        set(fld(this, f_canvasJPanelList), new('JcLinkedList', [])),
        local(l_gridBagLayout, new('JcGridBagLayout', [])),
        local(l_gridBagConstraints, new('JcGridBagConstraints', [])),
        do(send(fld(this, f_innerJPanel), jm_setLayout, [l_gridBagLayout])),
        set(fld(l_gridBagConstraints, f_gridx), 0),
        set(fld(l_gridBagConstraints, f_gridy), 0),
        set(fld(l_gridBagConstraints, f_gridwidth), 1),
        set(fld(l_gridBagConstraints, f_fill), sf('JcGridBagConstraints', 'BOTH')),
        set(fld(l_gridBagConstraints, f_weightx), 0.05),
        set(fld(l_gridBagConstraints, f_weighty), 0.05),
        local(l_toolJPanel, new('JcToolJPanel', [])),
        do(send(l_gridBagLayout, jm_setConstraints, [l_toolJPanel, l_gridBagConstraints])),
        do(send(fld(this, f_innerJPanel), jm_add, [l_toolJPanel])),
        set(l_gridBagConstraints, new('JcGridBagConstraints', [])),
        set(fld(l_gridBagConstraints, f_gridx), 1),
        set(fld(l_gridBagConstraints, f_gridy), 0),
        set(fld(l_gridBagConstraints, f_gridwidth), 6),
        set(fld(l_gridBagConstraints, f_fill), sf('JcGridBagConstraints', 'BOTH')),
        set(fld(l_gridBagConstraints, f_weightx), 1),
        set(fld(l_gridBagConstraints, f_weighty), 1),
        do(send(l_gridBagLayout, jm_setConstraints, [fld(this, f_canvasHolderJPanel), l_gridBagConstraints])),
        do(send(fld(this, f_innerJPanel), jm_add, [fld(this, f_canvasHolderJPanel)])),
        set(l_gridBagConstraints, new('JcGridBagConstraints', [])),
        set(fld(l_gridBagConstraints, f_gridx), 8),
        set(fld(l_gridBagConstraints, f_gridy), 0),
        set(fld(l_gridBagConstraints, f_gridwidth), sf('JcGridBagConstraints', 'REMAINDER')),
        set(fld(l_gridBagConstraints, f_fill), sf('JcGridBagConstraints', 'BOTH')),
        set(fld(l_gridBagConstraints, f_weightx), 0.1),
        set(fld(l_gridBagConstraints, f_weighty), 0.1),
        set(fld(this, f_propertiesJPanel), new('JcPropertiesJPanel', [])),
        do(send(l_gridBagLayout, jm_setConstraints, [fld(this, f_propertiesJPanel), l_gridBagConstraints])),
        do(send(fld(this, f_innerJPanel), jm_add, [fld(this, f_propertiesJPanel)])),
        do(scall('JcMyCanvasEventService', jm_addListener, [this]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_getCanvasHashMap, [],
    [nop,
        local(l_canvasJPanelHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_size, send(fld(this, f_canvasJPanelList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_canvasJPanel, send(fld(this, f_canvasJPanelList), jm_get, [l_index])),
            do(send(l_canvasJPanelHashMap, jm_put, [send(l_canvasJPanel, jm_getTreeNode, []), l_index]))]),
        ret(l_canvasJPanelHashMap)]).

    
jmethod('JcWorkAreaJPanel', i, jm_play, [],
    [nop,
        set(fld(this, f_isPlaying), true)]).

    
jmethod('JcWorkAreaJPanel', i, jm_stop, [],
    [nop,
        set(fld(this, f_isPlaying), false)]).

    
jmethod('JcWorkAreaJPanel', i, jm_isPlaying, [],
    [nop,
        ret(fld(this, f_isPlaying))]).

    
jmethod('JcWorkAreaJPanel', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcWorkAreaJPanel', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcWorkAreaJPanel', i, jm_disableCanvas, [],
    [nop,
        do(send(fld(this, f_canvasHolderJPanel), jm_removeAll, []))]).

    
jmethod('JcWorkAreaJPanel', i, jm_enableCanvas, [],
    [nop,
        do(send(fld(this, f_canvasHolderJPanel), jm_add, [send(this, jm_getCurrentFrame, [])]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_deselect, [],
    [nop,
        do(sup(this, 'JcJPanel', jm_setVisible, [false]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_select, [],
    [nop,
        do(sup(this, 'JcJPanel', jm_setVisible, [true])),
        if(eq(send(fld(this, f_canvasHolderJPanel), jm_getComponentCount, []), 1), [
            local(l_component, send(fld(this, f_canvasHolderJPanel), jm_getComponent, [0])),
            if(ne(l_component, null), [
                do(send(l_component, jm_repaint, []))], [])], [])]).

    
jmethod('JcWorkAreaJPanel', i, jm_changeZoom, [l_factor],
    [nop,
        local(l_size, send(fld(this, f_canvasJPanelList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_canvasJPanel, send(fld(this, f_canvasJPanelList), jm_get, [l_index])),
            do(send(send(l_canvasJPanel, jm_getGrid, []), jm_setZoom, [bin(i, add, send(send(l_canvasJPanel, jm_getGrid, []), jm_getZoom, []), l_factor)]))])]).

    
jmethod('JcWorkAreaJPanel', i, jm_getCurrentFrame, [],
    [nop,
        ret(send(fld(this, f_canvasJPanelList), jm_get, [fld(this, f_selectedFrame)]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_initDuplicate, [l_newCanvasJPanel],
    [nop,
        if(ne(l_newCanvasJPanel, null), [
            do(send(fld(this, f_canvasJPanelList), jm_add, [l_newCanvasJPanel])),
            do(send(this, jm_select, [bin(i, sub, send(fld(this, f_canvasJPanelList), jm_size, []), 1)]))], [])]).

    
jmethod('JcWorkAreaJPanel', i, jm_duplicate, [l_treeNode],
    [ret(overload(this, [jm_duplicate__1, jm_duplicate__2], [['L:JcMutableTreeNode'], ['L:JcMyCanvasEvent']], [l_treeNode]))]).

jmethod('JcWorkAreaJPanel', i, jm_duplicate__1, [l_treeNode],
    [nop,
        local(l_canvasJPanelHashMap, send(this, jm_getCanvasHashMap, [])),
        if(send(l_canvasJPanelHashMap, jm_containsKey, [l_treeNode]), [
            local(l_frameInteger, send(l_canvasJPanelHashMap, jm_get, [l_treeNode])),
            local(l_canvasJPanel, send(fld(this, f_canvasJPanelList), jm_get, [send(l_frameInteger, jm_intValue, [])])),
            do(send(this, jm_initDuplicate, [send(l_canvasJPanel, jm_duplicate, [])]))], [])]).

    
jmethod('JcWorkAreaJPanel', i, jm_autoRotate, [l_increments, l_totalAngle],
    [nop,
        local(l_incrementAngle, bin(i, div, l_totalAngle, l_increments)),
        for([local(l_index, 1)], cmp(lt, l_index, l_increments), [do(pre(l_index, i, 1))], [
            local(l_canvasJPanel, send(this, jm_getCurrentFrame, [])),
            local(l_newCanvasJPanel, send(l_canvasJPanel, jm_duplicate, [])),
            do(send(l_newCanvasJPanel, jm_setAngle, [bin(i, mul, l_incrementAngle, l_index)])),
            do(send(this, jm_initDuplicate, [l_newCanvasJPanel]))])]).

    
jmethod('JcWorkAreaJPanel', i, jm_explodeAll, [],
    [nop,
        local(l_canvasJPanel, send(this, jm_getCurrentFrame, [])),
        do(send(l_canvasJPanel, jm_explodeAll, []))]).

    
jmethod('JcWorkAreaJPanel', i, jm_autoExplode, [l_numberOfFrames, l_explodeType],
    [nop,
        for([local(l_index, 1)], cmp(lt, l_index, l_numberOfFrames), [do(pre(l_index, i, 1))], [
            local(l_canvasJPanel, send(this, jm_getCurrentFrame, [])),
            local(l_newCanvasJPanel, send(l_canvasJPanel, jm_duplicate, [])),
            do(send(l_newCanvasJPanel, jm_explode, [bin(i, add, l_index, 1), l_explodeType])),
            do(send(this, jm_initDuplicate, [l_newCanvasJPanel]))])]).

    
jmethod('JcWorkAreaJPanel', i, jm_autoMirror, [],
    [nop,
        local(l_canvasJPanel, send(this, jm_getCurrentFrame, [])),
        local(l_newCanvasJPanel, send(l_canvasJPanel, jm_duplicate, [])),
        do(send(l_newCanvasJPanel, jm_mirror, [])),
        do(send(this, jm_initDuplicate, [l_newCanvasJPanel]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_select, [l_index],
    [ret(overload(this, [jm_select__1, jm_select__2, jm_select__3], [['I'], ['L:JcMutableTreeNode'], ['L:JcMyCanvasEvent']], [l_index]))]).

jmethod('JcWorkAreaJPanel', i, jm_select__1, [l_index],
    [nop,
        if(cmp(lt, l_index, send(fld(this, f_canvasJPanelList), jm_size, [])), [
            local(l_canvasJPanel, send(fld(this, f_canvasJPanelList), jm_get, [l_index])),
            if(ne(l_canvasJPanel, null), [
                do(send(fld(this, f_canvasHolderJPanel), jm_removeAll, [])),
                do(send(fld(this, f_canvasHolderJPanel), jm_add, [l_canvasJPanel])),
                set(fld(this, f_selectedFrame), l_index),
                do(send(l_canvasJPanel, jm_changed, [])),
                do(send(fld(this, f_canvasHolderJPanel), jm_repaint, [])),
                do(send(l_canvasJPanel, jm_repaint, []))], [])], [])]).

    
jmethod('JcWorkAreaJPanel', i, jm_select__2, [l_treeNode],
    [nop,
        local(l_canvasJPanelHashMap, send(this, jm_getCanvasHashMap, [])),
        local(l_frameInteger, send(l_canvasJPanelHashMap, jm_get, [l_treeNode])),
        if(ne(l_frameInteger, null), [
            do(send(this, jm_select, [send(l_frameInteger, jm_intValue, [])]))], [])]).

    
jmethod('JcWorkAreaJPanel', s, jm_getDocument, [],
    [nop,
        ret(sf('JcWorkAreaJPanel', 'document'))]).

    
jmethod('JcWorkAreaJPanel', i, jm_toDocument, [],
    [nop,
        set(sf('JcWorkAreaJPanel', 'document'), send(scall('JcDomHelper', jm_getInstance, []), jm_createDocument, [])),
        local(l_workAreaNode, send(sf('JcWorkAreaJPanel', 'document'), jm_createElement, [sf('JcWorkAreaDom', 'WORKAREA')])),
        local(l_nameNode, send(sf('JcWorkAreaJPanel', 'document'), jm_createElement, [sf('JcWorkAreaDom', 'NAME')])),
        local(l_nameTextNode, send(sf('JcWorkAreaJPanel', 'document'), jm_createTextNode, [fld(this, f_name)])),
        do(send(l_nameNode, jm_appendChild, [l_nameTextNode])),
        local(l_framesNode, send(sf('JcWorkAreaJPanel', 'document'), jm_createElement, [sf('JcWorkAreaDom', 'FRAMES')])),
        local(l_size, send(fld(this, f_canvasJPanelList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_canvasJPanel, send(fld(this, f_canvasJPanelList), jm_get, [l_index])),
            do(send(l_framesNode, jm_appendChild, [send(l_canvasJPanel, jm_toDom, [])]))]),
        do(send(l_workAreaNode, jm_appendChild, [l_nameNode])),
        do(send(l_workAreaNode, jm_appendChild, [l_framesNode])),
        do(send(sf('JcWorkAreaJPanel', 'document'), jm_appendChild, [l_workAreaNode])),
        ret(sf('JcWorkAreaJPanel', 'document'))]).

    
jmethod('JcWorkAreaJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_innerJPanel), new('JcJPanel', [])),
        do(send(this, jm_setLayout, [new('JcGridLayout', [1, 1])])),
        do(send(fld(this, f_innerJPanel), jm_addKeyListener, [anon(1, 'JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJPanel_1', 'JcKeyAdapter', [], [m(jm_keyTyped, [l_evt], [nop,
                do(send(this, jm_innerJPanelKeyTyped, [l_evt]))]), m(jm_keyPressed, [l_evt], [nop,
                do(send(this, jm_innerJPanelKeyPressed, [l_evt]))]), m(jm_keyReleased, [l_evt], [nop,
                do(send(this, jm_innerJPanelKeyReleased, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_innerJPanel)]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_innerJPanelKeyReleased, [l_evt],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Key Pressed1"]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_innerJPanelKeyPressed, [l_evt],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Key Pressed2"]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_innerJPanelKeyTyped, [l_evt],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Key Pressed3"]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_keyPressed, [l_keyEvent],
    [nop,
        do(send(send(this, jm_getCurrentFrame, []), jm_keyPressed, [l_keyEvent]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_keyReleased, [l_keyEvent],
    [nop]).

    
jmethod('JcWorkAreaJPanel', i, jm_keyTyped, [l_keyEvent],
    [nop]).

    
jmethod('JcWorkAreaJPanel', i, jm_delete, [l_evt],
    [nop,
        local(l_canvasJPanelHashMap, send(this, jm_getCanvasHashMap, [])),
        if(send(l_canvasJPanelHashMap, jm_containsKey, [send(l_evt, jm_getTreeNode, [])]), [
            do(send(fld(this, f_canvasHolderJPanel), jm_removeAll, [])),
            local(l_frameInt, send(l_canvasJPanelHashMap, jm_get, [send(l_evt, jm_getTreeNode, [])])),
            do(send(fld(this, f_canvasJPanelList), jm_remove, [send(l_frameInt, jm_intValue, [])])),
            do(send(this, jm_select, [send(l_frameInt, jm_intValue, [])]))], [])]).

    
jmethod('JcWorkAreaJPanel', i, jm_duplicate__2, [l_evt],
    [nop,
        do(send(this, jm_duplicate, [send(l_evt, jm_getTreeNode, [])]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_select__3, [l_evt],
    [nop,
        do(send(this, jm_select, [send(l_evt, jm_getTreeNode, [])])),
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Frame Selected"]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_rotate, [l_evt],
    [nop,
        local(l_canvasJPanelHashMap, send(this, jm_getCanvasHashMap, [])),
        local(l_treeNode, send(l_evt, jm_getTreeNode, [])),
        local(l_frameInt, send(l_canvasJPanelHashMap, jm_get, [send(l_evt, jm_getTreeNode, [])])),
        local(l_canvasJPanel, send(fld(this, f_canvasJPanelList), jm_get, [send(l_frameInt, jm_intValue, [])])),
        if(ne(l_canvasJPanel, null), [
            do(send(l_canvasJPanel, jm_addAngle, [send(l_evt, jm_getAngle, [])])),
            do(send(this, jm_select, [send(l_frameInt, jm_intValue, [])]))], []),
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, ["Canvas Rotated"]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_explode, [l_evt],
    [nop,
        do(send(this, jm_explodeAll, []))]).

    
jmethod('JcWorkAreaJPanel', i, jm_autoExplode, [l_evt],
    [nop,
        do(send(this, jm_autoExplode, [10, 0]))]).

    
jmethod('JcWorkAreaJPanel', i, jm_center, [],
    [nop,
        local(l_canvasJPanel, send(this, jm_getCurrentFrame, [])),
        do(send(l_canvasJPanel, jm_center, []))]).

    
jmethod('JcWorkAreaJPanel', i, jm_center, [l_evt],
    [nop,
        do(send(this, jm_center, []))]).

    
jmethod('JcWorkAreaJPanel', i, jm_run, [],
    [nop,
        try([
            while(true, [
                if(send(this, jm_isPlaying, []), [
                    local(l_size, send(fld(this, f_canvasJPanelList), jm_size, [])),
                    for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                        if(not(send(this, jm_isPlaying, [])), [
                            break], []),
                        do(send(this, jm_select, [l_index])),
                        do(scall('JcThread', jm_sleep, [100]))])], [
                    do(scall('JcThread', jm_sleep, [500]))]),
                do(scall('JcThread', jm_sleep, [250]))])], [c(['JcException'], l_e, [])], none)]).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJPanel_1', 'JcKeyAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea', anonymous).

