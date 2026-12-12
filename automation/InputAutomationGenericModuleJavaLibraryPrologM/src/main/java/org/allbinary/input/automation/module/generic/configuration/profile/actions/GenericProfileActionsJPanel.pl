% Generated Code Do Not Modify

jclass('JcGenericProfileActionsJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_genericProfileActions = null, f_genericProfileActionJPanel = null, f_blankGenericProfileActionJPanel = null, f_deleteActionJButton = null, f_genericProfileActionsJList = null, f_genericProfileActionsJPanel = null, f_genericProfileActionsJScrollPane = null, f_newActionJButton = null, f_newProfileActionJDialog = null, f_newProfileActionJLabel = null, f_newProfileActionJTextField = null, f_okNewProfileActionJButton = null, f_saveJButton = null], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', class).

jmethod('JcGenericProfileActionsJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcGenericProfileActionsJPanel', s, jnew, [],
    [ret(alloc('JcGenericProfileActionsJPanel', jinit_JcGenericProfileActionsJPanel, [], false))]).

jmethod('JcGenericProfileActionsJPanel', i, jinit_JcGenericProfileActionsJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_newProfileActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_newProfileActionJLabel), new('JcJLabel', [])),
        set(fld(this, f_okNewProfileActionJButton), new('JcJButton', [])),
        set(fld(this, f_newProfileActionJTextField), new('JcJTextField', [])),
        set(fld(this, f_genericProfileActionsJPanel), new('JcJPanel', [])),
        set(fld(this, f_genericProfileActionsJScrollPane), new('JcJScrollPane', [])),
        set(fld(this, f_genericProfileActionsJList), new('JcJList', [])),
        set(fld(this, f_newActionJButton), new('JcJButton', [])),
        set(fld(this, f_deleteActionJButton), new('JcJButton', [])),
        set(fld(this, f_saveJButton), new('JcJButton', [])),
        set(fld(this, f_blankGenericProfileActionJPanel), new('JcJPanel', [])),
        do(send(fld(this, f_newProfileActionJDialog), jm_setMinimumSize, [new('JcDimension', [250, 150])])),
        do(send(fld(this, f_newProfileActionJDialog), jm_setResizable, [false])),
        do(send(fld(this, f_newProfileActionJLabel), jm_setText, ["New Action Name"])),
        do(send(fld(this, f_okNewProfileActionJButton), jm_setText, ["Ok"])),
        do(send(fld(this, f_okNewProfileActionJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okNewProfileActionJButtonActionPerformed, [l_evt]))])], [])])),
        local(l_newProfileActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_newProfileActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_newProfileActionJDialog), jm_getContentPane, []), jm_setLayout, [l_newProfileActionJDialogLayout])),
        do(send(l_newProfileActionJDialogLayout, jm_setHorizontalGroup, [send(send(l_newProfileActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_newProfileActionJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(l_newProfileActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_newProfileActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [93, 93, 93]), jm_addComponent, [fld(this, f_okNewProfileActionJButton)])]), jm_addGroup, [send(send(send(l_newProfileActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [75, 75, 75]), jm_addComponent, [fld(this, f_newProfileActionJLabel)])]), jm_addGroup, [send(send(send(l_newProfileActionJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [29, 29, 29]), jm_addComponent, [fld(this, f_newProfileActionJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 178, sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addContainerGap, [34, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_newProfileActionJDialogLayout, jm_setVerticalGroup, [send(send(l_newProfileActionJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(send(send(send(send(send(l_newProfileActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_newProfileActionJLabel)]), jm_addGap, [21, 21, 21]), jm_addComponent, [fld(this, f_newProfileActionJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 20, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_okNewProfileActionJButton)]), jm_addContainerGap, [])])])),
        do(send(fld(this, f_genericProfileActionsJPanel), jm_setPreferredSize, [new('JcDimension', [10000, 10000])])),
        do(send(fld(this, f_genericProfileActionsJList), jm_addListSelectionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_2', 'JcListSelectionListener', [], [m(jm_valueChanged, [l_evt], [nop,
                do(send(this, jm_genericProfileActionsJListValueChanged, [l_evt]))])], [])])),
        do(send(fld(this, f_genericProfileActionsJScrollPane), jm_setViewportView, [fld(this, f_genericProfileActionsJList)])),
        do(send(fld(this, f_newActionJButton), jm_setText, ["New"])),
        do(send(fld(this, f_newActionJButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_newActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_deleteActionJButton), jm_setText, ["Delete"])),
        do(send(fld(this, f_deleteActionJButton), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_deleteActionJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_saveJButton), jm_setText, ["Save"])),
        do(send(fld(this, f_saveJButton), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_saveJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_blankGenericProfileActionJPanel), jm_setMinimumSize, [new('JcDimension', [500, 300])])),
        local(l_blankGenericProfileActionJPanelLayout, new('JcGroupLayout', [fld(this, f_blankGenericProfileActionJPanel)])),
        do(send(fld(this, f_blankGenericProfileActionJPanel), jm_setLayout, [l_blankGenericProfileActionJPanelLayout])),
        do(send(l_blankGenericProfileActionJPanelLayout, jm_setHorizontalGroup, [send(send(l_blankGenericProfileActionJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 500, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_blankGenericProfileActionJPanelLayout, jm_setVerticalGroup, [send(send(l_blankGenericProfileActionJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 296, sf('JcShort', 'MAX_VALUE')])])),
        local(l_genericProfileActionsJPanelLayout, new('JcGroupLayout', [fld(this, f_genericProfileActionsJPanel)])),
        do(send(fld(this, f_genericProfileActionsJPanel), jm_setLayout, [l_genericProfileActionsJPanelLayout])),
        do(send(l_genericProfileActionsJPanelLayout, jm_setHorizontalGroup, [send(send(send(l_genericProfileActionsJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_genericProfileActionsJPanelLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_genericProfileActionsJScrollPane), sf('JcGroupLayout', 'PREFERRED_SIZE'), 95, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_blankGenericProfileActionJPanel), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])]), jm_addGroup, [send(send(send(send(send(send(send(l_genericProfileActionsJPanelLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_newActionJButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_deleteActionJButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_saveJButton)]), jm_addContainerGap, [])])])),
        do(send(l_genericProfileActionsJPanelLayout, jm_setVerticalGroup, [send(send(l_genericProfileActionsJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(l_genericProfileActionsJPanelLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(l_genericProfileActionsJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_newActionJButton)]), jm_addComponent, [fld(this, f_deleteActionJButton)]), jm_addComponent, [fld(this, f_saveJButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_genericProfileActionsJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), false]), jm_addComponent, [fld(this, f_blankGenericProfileActionJPanel), 0, 296, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_genericProfileActionsJScrollPane), sf('JcGroupLayout', 'DEFAULT_SIZE'), 296, sf('JcShort', 'MAX_VALUE')])]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_genericProfileActionsJPanel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 596, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_genericProfileActionsJPanel), sf('JcGroupLayout', 'PREFERRED_SIZE'), 336, sf('JcGroupLayout', 'PREFERRED_SIZE')])]))]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_setModel, [],
    [nop,
        local(l_defaultListModelHelper, send(send(this, jm_getGenericProfileActions, []), jm_getDefaultListModelHelper, [])),
        if(cmp(gt, send(send(l_defaultListModelHelper, jm_getListModel, []), jm_getSize, []), 0), [
            do(send(fld(this, f_genericProfileActionsJList), jm_setModel, [send(l_defaultListModelHelper, jm_getListModel, [])]))], [])]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_saveJButtonActionPerformed, [l_evt],
    [nop,
        try([
            do(send(send(this, jm_getGenericProfileActions, []), jm_save, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "saveJButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_updateProfileActionUI, [l_profileActionNameString],
    [nop,
        do(send(fld(this, f_blankGenericProfileActionJPanel), jm_removeAll, [])),
        if(ne(l_profileActionNameString, null), [
            local(l_genericProfileAction, send(send(this, jm_getGenericProfileActions, []), jm_getAction, [l_profileActionNameString])),
            do(send(this, jm_setGenericProfileActionJPanel, [new('JcGenericProfileActionJPanel', [])])),
            do(send(send(this, jm_getGenericProfileActionJPanel, []), jm_setGenericProfileAction, [l_genericProfileAction])),
            do(send(send(this, jm_getGenericProfileActionJPanel, []), jm_updateProfileActionUI, [])),
            local(l_layout, send(fld(this, f_blankGenericProfileActionJPanel), jm_getLayout, [])),
            do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 395, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [send(this, jm_getGenericProfileActionJPanel, []), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
            do(send(l_layout, jm_setVerticalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 256, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [send(this, jm_getGenericProfileActionJPanel, []), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
            do(send(fld(this, f_logUtil), jm_putF, ["Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged"]))], [])]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_genericProfileActionsJListValueChanged, [l_evt],
    [nop,
        try([
            local(l_profileActionNameString, send(fld(this, f_genericProfileActionsJList), jm_getSelectedValue, [])),
            do(send(this, jm_updateProfileActionUI, [l_profileActionNameString]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "genericProfileActionsJListValueChanged", l_e]))])], none)]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_okNewProfileActionJButtonActionPerformed, [l_evt],
    [nop,
        try([
            local(l_newActionName, send(fld(this, f_newProfileActionJTextField), jm_getText, [])),
            do(send(send(this, jm_getGenericProfileActions, []), jm_add, [l_newActionName])),
            do(send(this, jm_setModel, [])),
            do(send(fld(this, f_genericProfileActionsJList), jm_setSelectedValue, [l_newActionName, true])),
            do(send(fld(this, f_newProfileActionJDialog), jm_setVisible, [false])),
            do(send(this, jm_updateProfileActionUI, [l_newActionName]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "okNewProfileActionJButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_deleteActionJButtonActionPerformed, [l_evt],
    [nop,
        try([
            local(l_anyType, send(fld(this, f_genericProfileActionsJList), jm_getSelectedValues, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_anyType)), [do(pre(l_index, i, 1))], [
                local(l_nextSelectedValueString, idx(l_anyType, l_index)),
                do(send(send(this, jm_getGenericProfileActions, []), jm_remove, [l_nextSelectedValueString]))]),
            do(send(this, jm_selectFirstElement, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "deleteActionJButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_selectFirstElement, [],
    [nop,
        do(send(this, jm_setModel, [])),
        if(cmp(gt, send(send(fld(this, f_genericProfileActionsJList), jm_getModel, []), jm_getSize, []), 0), [
            do(send(fld(this, f_genericProfileActionsJList), jm_setSelectedValue, [send(send(fld(this, f_genericProfileActionsJList), jm_getModel, []), jm_getElementAt, [0]), true])),
            do(send(this, jm_updateProfileActionUI, [send(send(fld(this, f_genericProfileActionsJList), jm_getModel, []), jm_getElementAt, [0])]))], [
            do(send(fld(this, f_blankGenericProfileActionJPanel), jm_removeAll, [])),
            do(send(fld(this, f_blankGenericProfileActionJPanel), jm_repaint, []))])]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_getGenericProfileActionJPanel, [],
    [nop,
        ret(fld(this, f_genericProfileActionJPanel))]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_setGenericProfileActionJPanel, [l_genericProfileActionJPanel],
    [nop,
        set(fld(this, f_genericProfileActionJPanel), l_genericProfileActionJPanel)]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_getGenericProfileActions, [],
    [nop,
        ret(fld(this, f_genericProfileActions))]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_setGenericProfileActions, [l_genericProfileActions],
    [nop,
        set(fld(this, f_genericProfileActions), l_genericProfileActions)]).

    
jmethod('JcGenericProfileActionsJPanel', i, jm_newActionJButtonActionPerformed, [l_evt],
    [nop,
        do(send(fld(this, f_newProfileActionJDialog), jm_setVisible, [true]))]).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_2', 'JcListSelectionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionsJPanel_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', anonymous).

