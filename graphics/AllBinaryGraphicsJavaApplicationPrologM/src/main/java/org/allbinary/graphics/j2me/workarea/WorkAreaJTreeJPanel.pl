% Generated Code Do Not Modify

jclass('JcWorkAreaJTreeJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_rootTreeNode = null, f_workAreaJTree = null, f_highlightedBasicArrayList = null, f_copyJMenuItem = null, f_deleteJMenuItem = null, f_itemJPopupMenu = null, f_itemJScrollPane1 = null, f_rotateJMenuItem = null, f_workAreaPropertiesJPanel = null], [], 'org.allbinary.graphics.j2me.workarea', class).

jmethod('JcWorkAreaJTreeJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcWorkAreaJTreeJPanel', s, jnew, [l_workAreaName],
    [ret(alloc('JcWorkAreaJTreeJPanel', jinit_JcWorkAreaJTreeJPanel, [l_workAreaName], false))]).

jmethod('JcWorkAreaJTreeJPanel', i, jinit_JcWorkAreaJTreeJPanel, [l_workAreaName],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_rootTreeNode), new('JcDefaultMutableTreeNode', [l_workAreaName])),
        do(send(fld(this, f_workAreaPropertiesJPanel), jm_removeAll, [])),
        do(send(this, jm_updateTree, [])),
        set(fld(this, f_highlightedBasicArrayList), new('JcBasicArrayListD', []))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_add, [l_treeNode],
    [nop,
        do(send(fld(this, f_rootTreeNode), jm_add, [l_treeNode]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_updateTree, [],
    [nop,
        set(fld(this, f_workAreaJTree), new('JcJTree', [fld(this, f_rootTreeNode)])),
        do(send(fld(this, f_workAreaJTree), jm_addMouseListener, [anon(1, 'JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_1', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_workAreaJTreeMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_workAreaPropertiesJPanel), jm_removeAll, [])),
        do(send(fld(this, f_workAreaPropertiesJPanel), jm_add, [fld(this, f_workAreaJTree)]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_getNode, [l_treePathArray],
    [ret(overload(this, [jm_getNode__1, jm_getNode__2], [['['], ['L:JcTreePath']], [l_treePathArray]))]).

jmethod('JcWorkAreaJTreeJPanel', i, jm_getNode__1, [l_treePathArray],
    [nop,
        local(l_basicArrayList, new('JcBasicArrayListD', [])),
        if(ne(l_treePathArray, null), [
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_treePathArray)), [do(pre(l_index, i, 1))], [
                do(send(l_basicArrayList, jm_add, [send(this, jm_getNode, [idx(l_treePathArray, l_index)])]))])], []),
        ret(l_basicArrayList)]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_getNode__2, [l_treePath],
    [nop,
        if(ne(l_treePath, null), [
            local(l_obj, send(l_treePath, jm_getPath, [])),
            if(ne(l_obj, null), [
                local(l_node, idx(l_obj, bin(i, sub, alen(l_obj), 1))),
                ret(l_node)], [])], []),
        ret(null)]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_deselectAll, [],
    [nop,
        local(l_size, send(fld(this, f_highlightedBasicArrayList), jm_size, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("size: "), str(l_size)), this, "deselectAll"])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_node, send(fld(this, f_highlightedBasicArrayList), jm_get, [l_index])),
            do(scall('JcMyGraphicItemEventService', jm_fire, [new('JcMyGraphicItemEvent', [new('JcMyGraphicItemEventSource', [sf('JcMyGraphicItemEventService', 'DESELECT'), l_node])])]))]),
        do(send(fld(this, f_highlightedBasicArrayList), jm_clear, []))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_selectGraphicItem, [l_node],
    [nop,
        do(send(fld(this, f_highlightedBasicArrayList), jm_add, [l_node])),
        do(scall('JcMyGraphicItemEventService', jm_fire, [new('JcMyGraphicItemEvent', [new('JcMyGraphicItemEventSource', [sf('JcMyGraphicItemEventService', 'SELECT'), l_node])])]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_removeGraphicItem, [l_node],
    [nop,
        do(scall('JcMyGraphicItemEventService', jm_fire, [new('JcMyGraphicItemEvent', [new('JcMyGraphicItemEventSource', [sf('JcMyGraphicItemEventService', 'DELETE'), l_node])])]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_removeCanvas, [l_node],
    [nop,
        do(scall('JcMyCanvasEventService', jm_fire, [new('JcMyCanvasEvent', [new('JcMyCanvasEventSource', [sf('JcMyCanvasEventService', 'DELETE'), l_node])])]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_remove, [l_treePath],
    [nop,
        local(l_node, send(this, jm_getNode, [l_treePath])),
        if(ne(l_node, null), [
            if(inst(send(l_node, jm_getUserObject, []), 'JcCanvasTreeLabel'), [
                do(send(this, jm_removeCanvas, [l_node]))], [
                do(send(this, jm_removeGraphicItem, [l_node]))])], []),
        local(l_parent, send(l_node, jm_getParent, [])),
        do(send(l_parent, jm_remove, [l_node]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_copy, [],
    [nop,
        local(l_treePath, send(fld(this, f_workAreaJTree), jm_getSelectionPath, [])),
        do(send(this, jm_copy, [l_treePath])),
        do(send(this, jm_updateTree, [])),
        do(send(this, jm_expand, [])),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_copy, [l_treePath],
    [nop,
        local(l_node, send(this, jm_getNode, [l_treePath])),
        if(ne(l_node, null), [
            if(inst(send(l_node, jm_getUserObject, []), 'JcCanvasTreeLabel'), [
                do(scall('JcMyCanvasEventService', jm_fire, [new('JcMyCanvasEvent', [new('JcMyCanvasEventSource', [sf('JcMyCanvasEventService', 'DUPLICATE'), l_node])])]))], [
                do(scall('JcMyGraphicItemEventService', jm_fire, [new('JcMyGraphicItemEvent', [new('JcMyGraphicItemEventSource', [sf('JcMyGraphicItemEventService', 'DUPLICATE'), l_node])])]))])], [])]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_rotate, [l_treePath, l_angle],
    [nop,
        local(l_node, send(this, jm_getNode, [l_treePath])),
        if(ne(l_node, null), [
            if(inst(send(l_node, jm_getUserObject, []), 'JcCanvasTreeLabel'), [
                do(scall('JcMyCanvasEventService', jm_fire, [new('JcMyCanvasEvent', [new('JcMyCanvasEventSource', [sf('JcMyCanvasEventService', 'ROTATE'), l_angle, l_node])])]))], [
                do(scall('JcMyGraphicItemEventService', jm_fire, [new('JcMyGraphicItemEvent', [new('JcMyGraphicItemEventSource', [sf('JcMyGraphicItemEventService', 'ROTATE'), l_angle, l_node])])]))])], [])]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_getRootTreeNode, [],
    [nop,
        ret(fld(this, f_rootTreeNode))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_expand, [],
    [nop,
        do(send(fld(this, f_workAreaJTree), jm_expandRow, [0])),
        do(send(fld(this, f_workAreaJTree), jm_expandRow, [1]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_expand, [l_treePath],
    [nop,
        do(send(fld(this, f_workAreaJTree), jm_expandPath, [l_treePath]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_itemJPopupMenu), new('JcJPopupMenu', [])),
        set(fld(this, f_deleteJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_copyJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_rotateJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_itemJScrollPane1), new('JcJScrollPane', [])),
        set(fld(this, f_workAreaPropertiesJPanel), new('JcJPanel', [])),
        do(send(fld(this, f_itemJPopupMenu), jm_addPopupMenuListener, [anon(2, 'JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_2', 'JcPopupMenuListener', [], [m(jm_popupMenuCanceled, [l_evt], [nop]), m(jm_popupMenuWillBecomeInvisible, [l_evt], [nop,
                do(send(this, jm_itemJPopupMenuPopupMenuWillBecomeInvisible, [l_evt]))]), m(jm_popupMenuWillBecomeVisible, [l_evt], [nop,
                do(send(this, jm_itemJPopupMenuPopupMenuWillBecomeVisible, [l_evt]))])], [])])),
        do(send(fld(this, f_deleteJMenuItem), jm_setText, ["Delete"])),
        do(send(fld(this, f_deleteJMenuItem), jm_addMouseListener, [anon(3, 'JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_3', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_deleteJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_itemJPopupMenu), jm_add, [fld(this, f_deleteJMenuItem)])),
        do(send(fld(this, f_copyJMenuItem), jm_setText, ["Copy"])),
        do(send(fld(this, f_copyJMenuItem), jm_addMouseListener, [anon(4, 'JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_4', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_copyJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_itemJPopupMenu), jm_add, [fld(this, f_copyJMenuItem)])),
        do(send(fld(this, f_rotateJMenuItem), jm_setText, ["Rotate 45*"])),
        do(send(fld(this, f_rotateJMenuItem), jm_addMouseListener, [anon(5, 'JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_5', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_rotateJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_itemJPopupMenu), jm_add, [fld(this, f_rotateJMenuItem)])),
        do(send(this, jm_setLayout, [new('JcGridLayout', [1, 1])])),
        do(send(fld(this, f_workAreaPropertiesJPanel), jm_addMouseListener, [anon(6, 'JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_6', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_workAreaPropertiesJPanelMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_workAreaPropertiesJPanel), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(fld(this, f_itemJScrollPane1), jm_setViewportView, [fld(this, f_workAreaPropertiesJPanel)])),
        do(send(this, jm_add, [fld(this, f_itemJScrollPane1)]))]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_rotateJMenuItemMousePressed, [l_evt],
    [nop,
        try([
            local(l_treePath, send(fld(this, f_workAreaJTree), jm_getSelectionPath, [])),
            do(send(this, jm_rotate, [l_treePath, 45])),
            do(send(this, jm_updateTree, [])),
            do(send(this, jm_expand, [])),
            do(send(this, jm_repaint, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "rotateJMenuItemMousePressed", l_e]))])], none)]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_workAreaJTreeMousePressed, [l_evt],
    [nop,
        try([
            local(l_selectedTreePathArray, send(fld(this, f_workAreaJTree), jm_getSelectionPaths, [])),
            local(l_list, send(this, jm_getNode, [l_selectedTreePathArray])),
            if(cmp(gt, send(l_list, jm_size, []), 0), [
                if(eq(bin(i, and, send(l_evt, jm_getModifiers, []), fld(l_evt, f_BUTTON3_MASK)), fld(l_evt, f_BUTTON3_MASK)), [
                    for([local(l_index, 0)], cmp(lt, l_index, alen(l_selectedTreePathArray)), [do(pre(l_index, i, 1))], [
                        local(l_defaultMutableTreeNode, send(l_list, jm_get, [l_index])),
                        if(inst(send(l_defaultMutableTreeNode, jm_getUserObject, []), 'JcCanvasTreeLabel'), [
                            do(send(fld(this, f_itemJPopupMenu), jm_show, [this, send(l_evt, jm_getX, []), send(l_evt, jm_getY, [])]))], [
                            do(send(fld(this, f_itemJPopupMenu), jm_show, [this, send(l_evt, jm_getX, []), send(l_evt, jm_getY, [])]))])])], []),
                if(eq(bin(i, and, send(l_evt, jm_getModifiers, []), fld(l_evt, f_BUTTON1_MASK)), fld(l_evt, f_BUTTON1_MASK)), [
                    do(send(this, jm_deselectAll, [])),
                    for([local(l_index, 0)], cmp(lt, l_index, alen(l_selectedTreePathArray)), [do(pre(l_index, i, 1))], [
                        local(l_defaultMutableTreeNode, send(l_list, jm_get, [l_index])),
                        if(inst(send(l_defaultMutableTreeNode, jm_getUserObject, []), 'JcCanvasTreeLabel'), [
                            do(scall('JcMyCanvasEventService', jm_fire, [new('JcMyCanvasEvent', [new('JcMyCanvasEventSource', [sf('JcMyCanvasEventService', 'SELECT'), l_defaultMutableTreeNode])])]))], [
                            do(send(this, jm_selectGraphicItem, [l_defaultMutableTreeNode]))])])], [])], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "workAreaJTreeMousePressed", l_e]))])], none)]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_itemJPopupMenuPopupMenuWillBecomeInvisible, [l_evt],
    [nop]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_itemJPopupMenuPopupMenuWillBecomeVisible, [l_evt],
    [nop]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_copyJMenuItemMousePressed, [l_evt],
    [nop,
        try([
            do(send(this, jm_copy, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "copyJMenuItemMousePressed", l_e]))])], none)]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_deleteJMenuItemMousePressed, [l_evt],
    [nop,
        try([
            local(l_selectedTreePathArray, send(fld(this, f_workAreaJTree), jm_getSelectionPaths, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_selectedTreePathArray)), [do(pre(l_index, i, 1))], [
                local(l_treePath, idx(l_selectedTreePathArray, l_index)),
                do(send(this, jm_remove, [l_treePath])),
                do(send(this, jm_updateTree, [])),
                do(send(this, jm_expand, [])),
                do(send(this, jm_repaint, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "deleteJMenuItemMousePressed", l_e]))])], none)]).

    
jmethod('JcWorkAreaJTreeJPanel', i, jm_workAreaPropertiesJPanelMousePressed, [l_evt],
    [nop]).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_1', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_2', 'JcPopupMenuListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_3', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_4', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_5', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_6', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea', anonymous).

