% Generated Code Do Not Modify

jclass('JcGenericProfileActionScriptJPanel', 'JcJPanel', ['JcJTreeInterface'], [f_logUtil = null, f_commonStrings = null, f_defaultMutableTreeNode = null, f_genericProfileActionScript = null, f_actionScriptJTree = null, f_jScrollPane1 = null], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script', class).

jmethod('JcGenericProfileActionScriptJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcGenericProfileActionScriptJPanel', s, jnew, [],
    [ret(alloc('JcGenericProfileActionScriptJPanel', jinit_JcGenericProfileActionScriptJPanel, [], false))]).

jmethod('JcGenericProfileActionScriptJPanel', i, jinit_JcGenericProfileActionScriptJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_defaultMutableTreeNode), new('JcDefaultMutableTreeNode', ["Root"])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_updateJTree, [],
    [nop,
        local(l_defaultTreeModel, new('JcDefaultTreeModel', [send(this, jm_getGenericProfileActionScript, [])])),
        do(send(send(this, jm_getActionScriptJTree, []), jm_setModel, [l_defaultTreeModel])),
        do(send(this, jm_repaint, [])),
        do(send(fld(this, f_logUtil), jm_putF, ["Updated UI", this, "updateJTree"]))]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_getGenericProfileActionScript, [],
    [nop,
        ret(fld(this, f_genericProfileActionScript))]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_setGenericProfileActionScript, [l_genericProfileActionScript],
    [nop,
        set(fld(this, f_genericProfileActionScript), l_genericProfileActionScript)]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_getActionScriptJTree, [],
    [nop,
        ret(fld(this, f_actionScriptJTree))]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_setActionScriptJTree, [l_actionScriptJTree],
    [nop,
        set(fld(this, f_actionScriptJTree), l_actionScriptJTree)]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jScrollPane1), new('JcJScrollPane', [])),
        set(fld(this, f_actionScriptJTree), new('JcJTree', [])),
        do(send(this, jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(fld(this, f_actionScriptJTree), jm_setPreferredSize, [new('JcDimension', [500, 500])])),
        do(send(fld(this, f_actionScriptJTree), jm_addMouseListener, [anon(1, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_GenericProfileActionScriptJPanel_1', 'JcMouseAdapter', [], [m(jm_mouseClicked, [l_evt], [nop,
                do(send(this, jm_actionScriptJTreeMouseClicked, [l_evt]))]), m(jm_mouseReleased, [l_evt], [nop,
                do(send(this, jm_actionScriptJTreeMouseReleased, [l_evt]))])], [])])),
        do(send(fld(this, f_jScrollPane1), jm_setViewportView, [fld(this, f_actionScriptJTree)])),
        do(send(this, jm_add, [fld(this, f_jScrollPane1)]))]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_actionScriptJTreeMouseReleased, [l_evt],
    [nop,
        local(l_button, send(l_evt, jm_getButton, [])),
        if(eq(l_button, sf('JcMouseEvent', 'BUTTON3')), [
            local(l_treePath, send(send(this, jm_getActionScriptJTree, []), jm_getSelectionPath, [])),
            if(ne(l_treePath, null), [
                local(l_anyType, send(l_treePath, jm_getLastPathComponent, [])),
                if(inst(l_anyType, 'JcCustomTreeNodeInterface'), [
                    local(l_customTreeNodeInterface, l_anyType),
                    local(l_jPopupMenu, send(l_customTreeNodeInterface, jm_getJPopupMenu, [])),
                    do(send(l_jPopupMenu, jm_show, [send(l_evt, jm_getSource, []), send(l_evt, jm_getX, []), send(l_evt, jm_getY, [])]))], [])], [])], [])]).

    
jmethod('JcGenericProfileActionScriptJPanel', i, jm_actionScriptJTreeMouseClicked, [l_evt],
    [nop]).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_GenericProfileActionScriptJPanel_1', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script', anonymous).

