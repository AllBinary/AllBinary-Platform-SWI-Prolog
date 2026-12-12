% Generated Code Do Not Modify

jclass('JcInputAutomationJFrame', 'JcJFrame', ['JcInputAutomationConfigurationModuleChangeListener', 'JcInputAutomationRobotChangeListener', 'JcHelpSetListener'], [f_logUtil = null, f_commonStrings = null, f_inputAutomationModuleConfigurations = null, f_inputAutomationModuleFactory = null, f_inputAutomationModuleInterface = null, f_runnableInterface = null, f_thread = null, f_helpSet = null, f_uri = null, f_aboutJMenuItem = null, f_automationModuleConfigurationJPanel = null, f_gameRobotJTabbedPane = null, f_helpJMenuItem = null, f_inputAutomationModuleJList = null, f_inputAutomationModuleJPanel = null, f_jScrollPane1 = null, f_mainJMenuBar = null, f_modulesJMenuItem = null, f_noModuleSelectedJDialog = null, f_noModuleSelectedJLabel = null, f_optionsJMenu = null, f_processingJMenu = null, f_startJMenuItem = null, f_stopJMenuItem = null, f_stopOnFocusJCheckBoxMenuItem = null, f_subscriptionJMenuItem = null, f_toolsJMenu = null, f_updatesJMenuItem = null], ['INPUTAUTOMATION_JFRAME' = null], 'org.allbinary.input.automation', class).

jmethod('JcInputAutomationJFrame', s, jclinit, [],
    [nop,
        do(scall('JcJFrame', jclinit, []))]).

    
jmethod('JcInputAutomationJFrame', s, jnew, [],
    [ret(alloc('JcInputAutomationJFrame', jinit_JcInputAutomationJFrame, [], false))]).

jmethod('JcInputAutomationJFrame', i, jinit_JcInputAutomationJFrame, [],
    [nop,
        do(nv(this, 'JcJFrame', jinit_JcJFrame, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_inputAutomationModuleConfigurations), new('JcInputAutomationModuleConfigurations', [])),
        set(fld(this, f_uri), new('JcURI', ["http://geocities.com/allbinary/"])),
        do(send(this, jm_initComponents, [])),
        local(l_url, send(send(this, jm_getClass, []), jm_getResource, ["/help/Help.hs"])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("URL: "), str(l_url)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_helpSet), send(scall('JcJavaHelpUtil', jm_getInstance, []), jm_getHelpSet, [l_url])),
        set(l_url, send(send(this, jm_getClass, []), jm_getResource, ["/resources/allbinaryicon8bit.jpg"])),
        local(l_imageIcon, new('JcImageIcon', [l_url])),
        do(send(this, jm_setIconImage, [send(l_imageIcon, jm_getImage, [])])),
        do(send(this, jm_init, []))]).

    
jmethod('JcInputAutomationJFrame', i, jm_helpSetAdded, [l_helpSetEvent],
    [nop,
        do(send(fld(this, f_helpSet), jm_add, [send(l_helpSetEvent, jm_getHelpSet, [])]))]).

    
jmethod('JcInputAutomationJFrame', i, jm_helpSetRemoved, [l_helpSetEvent],
    [nop,
        do(send(fld(this, f_helpSet), jm_remove, [send(l_helpSetEvent, jm_getHelpSet, [])]))]).

    
jmethod('JcInputAutomationJFrame', i, jm_init, [],
    [nop,
        local(l_inputAutomationConfigurationFactory, scall('JcInputAutomationConfigurationFactory', jm_getInstance, [])),
        do(send(l_inputAutomationConfigurationFactory, jm_init, [scall('JcInputAutomationClientInformationFactory', jm_getInstance, [])])),
        local(l_inputAutomationModuleConfigurationList, send(fld(l_inputAutomationConfigurationFactory, f_inputAutomationConfiguration), jm_getInputAutomationModuleConfigurationList, [])),
        if(eq(l_inputAutomationModuleConfigurationList, null), [], [
            set(fld(this, f_inputAutomationModuleConfigurations), new('JcInputAutomationModuleConfigurations', [l_inputAutomationModuleConfigurationList]))]),
        set(fld(this, f_inputAutomationModuleFactory), new('JcInputAutomationModuleFactoryFactory', [fld(this, f_inputAutomationModuleConfigurations), this])),
        do(send(new('JcJListSwingWorker', [fld(this, f_inputAutomationModuleJList), send(fld(this, f_inputAutomationModuleFactory), jm_getListModel, [])]), jm_execute, [])),
        do(send(fld(this, f_gameRobotJTabbedPane), jm_setEnabledAt, [1, false])),
        do(send(fld(this, f_gameRobotJTabbedPane), jm_setSelectedIndex, [0]))]).

    
jmethod('JcInputAutomationJFrame', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_noModuleSelectedJDialog), new('JcJDialog', [])),
        set(fld(this, f_noModuleSelectedJLabel), new('JcJLabel', [])),
        set(fld(this, f_gameRobotJTabbedPane), new('JcJTabbedPane', [])),
        set(fld(this, f_inputAutomationModuleJPanel), new('JcJPanel', [])),
        set(fld(this, f_jScrollPane1), new('JcJScrollPane', [])),
        set(fld(this, f_inputAutomationModuleJList), new('JcJList', [])),
        set(fld(this, f_automationModuleConfigurationJPanel), new('JcJPanel', [])),
        set(fld(this, f_mainJMenuBar), new('JcJMenuBar', [])),
        set(fld(this, f_processingJMenu), new('JcJMenu', [])),
        set(fld(this, f_startJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_stopJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_optionsJMenu), new('JcJMenu', [])),
        set(fld(this, f_stopOnFocusJCheckBoxMenuItem), new('JcJCheckBoxMenuItem', [])),
        set(fld(this, f_toolsJMenu), new('JcJMenu', [])),
        set(fld(this, f_helpJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_updatesJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_subscriptionJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_modulesJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_aboutJMenuItem), new('JcJMenuItem', [])),
        do(send(fld(this, f_noModuleSelectedJDialog), jm_setMinimumSize, [new('JcDimension', [200, 100])])),
        do(send(fld(this, f_noModuleSelectedJLabel), jm_setText, ["Please Select A Module"])),
        local(l_noModuleSelectedJDialogLayout, new('JcGroupLayout', [send(fld(this, f_noModuleSelectedJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_noModuleSelectedJDialog), jm_getContentPane, []), jm_setLayout, [l_noModuleSelectedJDialogLayout])),
        do(send(l_noModuleSelectedJDialogLayout, jm_setHorizontalGroup, [send(send(l_noModuleSelectedJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_noModuleSelectedJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_noModuleSelectedJLabel)]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_noModuleSelectedJDialogLayout, jm_setVerticalGroup, [send(send(l_noModuleSelectedJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_noModuleSelectedJLabel), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 48, sf('JcShort', 'MAX_VALUE')])])),
        do(send(this, jm_setDefaultCloseOperation, [sf('JcWindowConstants', 'EXIT_ON_CLOSE')])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [325, 215])])),
        do(send(this, jm_setResizable, [false])),
        do(send(this, jm_addWindowFocusListener, [anon(1, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_1', 'JcWindowFocusListener', [], [m(jm_windowGainedFocus, [l_evt], [nop,
                do(send(this, jm_formWindowGainedFocus, [l_evt]))]), m(jm_windowLostFocus, [l_evt], [nop,
                do(send(this, jm_formWindowLostFocus, [l_evt]))])], [])])),
        do(send(this, jm_addFocusListener, [anon(2, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_2', 'JcFocusAdapter', [], [m(jm_focusGained, [l_evt], [nop,
                do(send(this, jm_formFocusGained, [l_evt]))]), m(jm_focusLost, [l_evt], [nop,
                do(send(this, jm_formFocusLost, [l_evt]))])], [])])),
        do(send(fld(this, f_gameRobotJTabbedPane), jm_setMinimumSize, [new('JcDimension', [320, 200])])),
        do(send(fld(this, f_inputAutomationModuleJList), jm_setMinimumSize, [new('JcDimension', [200, 0])])),
        do(send(fld(this, f_inputAutomationModuleJList), jm_addListSelectionListener, [anon(3, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_3', 'JcListSelectionListener', [], [m(jm_valueChanged, [l_evt], [nop,
                do(send(this, jm_inputAutomationModuleJListValueChanged, [l_evt]))])], [])])),
        do(send(fld(this, f_jScrollPane1), jm_setViewportView, [fld(this, f_inputAutomationModuleJList)])),
        local(l_inputAutomationModuleJPanelLayout, new('JcGroupLayout', [fld(this, f_inputAutomationModuleJPanel)])),
        do(send(fld(this, f_inputAutomationModuleJPanel), jm_setLayout, [l_inputAutomationModuleJPanelLayout])),
        do(send(l_inputAutomationModuleJPanelLayout, jm_setHorizontalGroup, [send(send(l_inputAutomationModuleJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_inputAutomationModuleJPanelLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jScrollPane1), sf('JcGroupLayout', 'PREFERRED_SIZE'), 199, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [367, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_inputAutomationModuleJPanelLayout, jm_setVerticalGroup, [send(send(l_inputAutomationModuleJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_inputAutomationModuleJPanelLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jScrollPane1), sf('JcGroupLayout', 'PREFERRED_SIZE'), 330, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        do(send(fld(this, f_gameRobotJTabbedPane), jm_addTab, ["Modules", fld(this, f_inputAutomationModuleJPanel)])),
        local(l_automationModuleConfigurationJPanelLayout, new('JcGroupLayout', [fld(this, f_automationModuleConfigurationJPanel)])),
        do(send(fld(this, f_automationModuleConfigurationJPanel), jm_setLayout, [l_automationModuleConfigurationJPanelLayout])),
        do(send(l_automationModuleConfigurationJPanelLayout, jm_setHorizontalGroup, [send(send(l_automationModuleConfigurationJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 566, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_automationModuleConfigurationJPanelLayout, jm_setVerticalGroup, [send(send(l_automationModuleConfigurationJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 334, sf('JcShort', 'MAX_VALUE')])])),
        do(send(fld(this, f_gameRobotJTabbedPane), jm_addTab, ["Configuration", fld(this, f_automationModuleConfigurationJPanel)])),
        do(send(fld(this, f_processingJMenu), jm_setText, ["Processing"])),
        do(send(fld(this, f_processingJMenu), jm_setToolTipText, ["Set module processing state"])),
        do(send(fld(this, f_startJMenuItem), jm_setText, [fld(fld(this, f_commonStrings), f_START)])),
        do(send(fld(this, f_startJMenuItem), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_startJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_startJMenuItem)])),
        do(send(fld(this, f_stopJMenuItem), jm_setText, ["Stop"])),
        do(send(fld(this, f_stopJMenuItem), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_stopJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_stopJMenuItem)])),
        do(send(fld(this, f_mainJMenuBar), jm_add, [fld(this, f_processingJMenu)])),
        do(send(fld(this, f_optionsJMenu), jm_setText, ["Options"])),
        do(send(fld(this, f_optionsJMenu), jm_addActionListener, [anon(6, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_6', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_optionsJMenuActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_stopOnFocusJCheckBoxMenuItem), jm_setSelected, [true])),
        do(send(fld(this, f_stopOnFocusJCheckBoxMenuItem), jm_setEnabled, [false])),
        do(send(fld(this, f_stopOnFocusJCheckBoxMenuItem), jm_setLabel, ["Stop Module On Focus"])),
        do(send(fld(this, f_stopOnFocusJCheckBoxMenuItem), jm_addActionListener, [anon(7, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_7', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_stopOnFocusJCheckBoxMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_optionsJMenu), jm_add, [fld(this, f_stopOnFocusJCheckBoxMenuItem)])),
        do(send(fld(this, f_mainJMenuBar), jm_add, [fld(this, f_optionsJMenu)])),
        do(send(fld(this, f_toolsJMenu), jm_setText, ["Help"])),
        do(send(fld(this, f_helpJMenuItem), jm_setText, ["Help"])),
        do(send(fld(this, f_helpJMenuItem), jm_addActionListener, [anon(8, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_8', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_helpJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_toolsJMenu), jm_add, [fld(this, f_helpJMenuItem)])),
        do(send(fld(this, f_updatesJMenuItem), jm_setText, ["Updates"])),
        do(send(fld(this, f_updatesJMenuItem), jm_addActionListener, [anon(9, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_9', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_updatesJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_toolsJMenu), jm_add, [fld(this, f_updatesJMenuItem)])),
        do(send(fld(this, f_subscriptionJMenuItem), jm_setText, ["Subscription"])),
        do(send(fld(this, f_subscriptionJMenuItem), jm_addActionListener, [anon(10, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_10', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_subscriptionJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_toolsJMenu), jm_add, [fld(this, f_subscriptionJMenuItem)])),
        do(send(fld(this, f_modulesJMenuItem), jm_setText, ["Module Manager"])),
        do(send(fld(this, f_modulesJMenuItem), jm_addActionListener, [anon(11, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_11', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_modulesJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_toolsJMenu), jm_add, [fld(this, f_modulesJMenuItem)])),
        do(send(fld(this, f_aboutJMenuItem), jm_setText, ["About"])),
        do(send(fld(this, f_aboutJMenuItem), jm_addActionListener, [anon(12, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_12', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_aboutJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_toolsJMenu), jm_add, [fld(this, f_aboutJMenuItem)])),
        do(send(fld(this, f_mainJMenuBar), jm_add, [fld(this, f_toolsJMenu)])),
        do(send(this, jm_setJMenuBar, [fld(this, f_mainJMenuBar)])),
        local(l_layout, new('JcGroupLayout', [send(this, jm_getContentPane, [])])),
        do(send(send(this, jm_getContentPane, []), jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_gameRobotJTabbedPane), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 571, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_gameRobotJTabbedPane), fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 359, sf('JcShort', 'MAX_VALUE')])])),
        do(send(this, jm_pack, []))]).

    
jmethod('JcInputAutomationJFrame', i, jm_subscriptionJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(scall('JcDesktop', jm_getDesktop, []), jm_browse, [fld(this, f_uri)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "subscriptionJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', i, jm_updatesJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(scall('JcDesktop', jm_getDesktop, []), jm_browse, [fld(this, f_uri)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "updatesJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', i, jm_aboutJMenuItemActionPerformed, [l_evt],
    [nop,
        local(l_textJDialog, new('JcBasicTextJDialog', ["Copyright (c) 2002-2007 AllBinary"])),
        do(send(l_textJDialog, jm_setVisible, [true])),
        do(send(l_textJDialog, jm_setLocationRelativeTo, [this]))]).

    
jmethod('JcInputAutomationJFrame', i, jm_modulesJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(new('JcDesktopBundle', []), jm_start, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "modulesJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', i, jm_helpJMenuItemActionPerformed, [l_evt],
    [nop,
        do(send(scall('JcJavaHelpUtil', jm_getInstance, []), jm_show, [fld(this, f_helpSet)]))]).

    
jmethod('JcInputAutomationJFrame', i, jm_stopOnFocusJCheckBoxMenuItemActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcInputAutomationJFrame', i, jm_optionsJMenuActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcInputAutomationJFrame', i, jm_formWindowLostFocus, [l_evt],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Nothing", this, "focusLost"]))]).

    
jmethod('JcInputAutomationJFrame', i, jm_formWindowGainedFocus, [l_evt],
    [nop,
        if(send(fld(this, f_stopOnFocusJCheckBoxMenuItem), jm_isSelected, []), [
            do(send(fld(this, f_logUtil), jm_putF, ["Stopping", this, "focusGained"])),
            if(ne(fld(this, f_runnableInterface), null), [
                do(send(fld(this, f_runnableInterface), jm_setRunning, [false]))], [])], [])]).

    
jmethod('JcInputAutomationJFrame', i, jm_formFocusLost, [l_evt],
    [nop]).

    
jmethod('JcInputAutomationJFrame', i, jm_formFocusGained, [l_evt],
    [nop]).

    
jmethod('JcInputAutomationJFrame', i, jm_inputAutomationModuleJListValueChanged, [l_evt],
    [nop,
        try([
            local(l_gameAutomationRobotModuleNameString, send(fld(this, f_inputAutomationModuleJList), jm_getSelectedValue, [])),
            if(ne(l_gameAutomationRobotModuleNameString, null), [
                set(fld(this, f_inputAutomationModuleInterface), send(fld(this, f_inputAutomationModuleFactory), jm_getInstance, [l_gameAutomationRobotModuleNameString])),
                do(send(send(this, jm_getAutomationModuleConfigurationJPanel, []), jm_removeAll, [])),
                local(l_layout, send(send(this, jm_getAutomationModuleConfigurationJPanel, []), jm_getLayout, [])),
                do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 395, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [send(fld(this, f_inputAutomationModuleInterface), jm_getConfigurationJPanel, []), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
                do(send(l_layout, jm_setVerticalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 256, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [send(fld(this, f_inputAutomationModuleInterface), jm_getConfigurationJPanel, []), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
                do(send(fld(this, f_gameRobotJTabbedPane), jm_setEnabledAt, [1, true])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str("Setting Module: "), str(l_gameAutomationRobotModuleNameString))), str(" and Configuration JPanel")), this, "gameAutomationRobotModuleJListValueChanged"]))], [
                do(send(fld(this, f_logUtil), jm_putF, ["Module name was null", this, "gameAutomationRobotModuleJListValueChanged"])),
                do(send(fld(this, f_gameRobotJTabbedPane), jm_setEnabledAt, [1, false]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "gameAutomationRobotModuleJListValueChanged", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', i, jm_stopJMenuItemActionPerformed, [l_evt],
    [nop,
        if(ne(fld(this, f_runnableInterface), null), [
            do(send(fld(this, f_runnableInterface), jm_setRunning, [false]))], [
            do(send(fld(this, f_noModuleSelectedJDialog), jm_setVisible, [true])),
            do(send(fld(this, f_noModuleSelectedJDialog), jm_setLocationRelativeTo, [this]))])]).

    
jmethod('JcInputAutomationJFrame', i, jm_startJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "startJMenuItemActionPerformed"])),
            if(ne(fld(this, f_inputAutomationModuleInterface), null), [
                set(fld(this, f_runnableInterface), send(fld(this, f_inputAutomationModuleInterface), jm_getInstance, [])),
                if(ne(fld(this, f_runnableInterface), null), [
                    set(fld(this, f_thread), new('JcThread', [fld(this, f_runnableInterface)])),
                    do(send(fld(this, f_thread), jm_setPriority, [bin(i, add, sf('JcThread', 'MIN_PRIORITY'), 1)])),
                    do(send(fld(this, f_thread), jm_start, []))], [
                    do(send(fld(this, f_logUtil), jm_putF, ["Runnnable was null", this, "startJMenuItemActionPerformed"])),
                    do(send(fld(this, f_noModuleSelectedJDialog), jm_setVisible, [true])),
                    do(send(fld(this, f_noModuleSelectedJDialog), jm_setLocationRelativeTo, [this]))])], [
                do(send(fld(this, f_logUtil), jm_putF, ["InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed"])),
                do(send(fld(this, f_noModuleSelectedJDialog), jm_setVisible, [true])),
                do(send(fld(this, f_noModuleSelectedJDialog), jm_setLocationRelativeTo, [this]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "startJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'))]).

    
jmethod('JcInputAutomationJFrame', s, jm_destroy, [],
    [nop,
        do(send(sf('JcInputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'), jm_setVisible, [false]))]).

    
jmethod('JcInputAutomationJFrame', s, jm_create, [l_inputAutomationBundleActivatorListenerInterface],
    [nop,
        do(scall('JcLogConfigTypeFactory', jm_getInstance, [])),
        local(l_appUrlGlobals, new('JcAppUrlGlobals', [])),
        do(send(l_appUrlGlobals, jm_setWebappPath, ["G:/mnt/bc/mydev/work_automation/automation/run/"])),
        do(scall('JcURLGLOBALS', jm_init, [l_appUrlGlobals])),
        do(scall('JcWebappClassLoaderInfo', jm_setLoader, [send(send(l_appUrlGlobals, jm_getClass, []), jm_getClassLoader, [])])),
        do(scall('JcEventQueue', jm_invokeLater, [anon(13, 'JcAnon_org_allbinary_input_automation_InputAutomationJFrame_13', 'JcARunnable', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                try([
                    do(send(l_logUtil, jm_putF, ["Running", ja(13), fld(l_commonStrings, f_RUN)])),
                    set(sf('JcInputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'), new('JcInputAutomationJFrame', [])),
                    do(send(scall('JcInputRobotFactory', jm_getInstance, []), jm_addListener, [scall('JcInputAutomationJFrame', jm_getInstance, [])])),
                    if(ne(l_inputAutomationBundleActivatorListenerInterface, null), [
                        do(send(l_inputAutomationBundleActivatorListenerInterface, jm_registerAsService, [])),
                        do(send(l_inputAutomationBundleActivatorListenerInterface, jm_useServices, []))], []),
                    do(send(sf('JcInputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'), jm_setVisible, [true]))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), ja(13), fld(l_commonStrings, f_RUN), l_e]))])], none)])], [])]))]).

    
jmethod('JcInputAutomationJFrame', s, jm_main, [l_args],
    [nop,
        do(scall('JcInputAutomationJFrame', jm_create, [null]))]).

    
jmethod('JcInputAutomationJFrame', i, jm_getAutomationModuleConfigurationJPanel, [],
    [nop,
        ret(fld(this, f_automationModuleConfigurationJPanel))]).

    
jmethod('JcInputAutomationJFrame', i, jm_setAutomationModuleConfigurationJPanel, [l_automationModuleConfigurationJPanel],
    [nop,
        set(fld(this, f_automationModuleConfigurationJPanel), l_automationModuleConfigurationJPanel)]).

    
jmethod('JcInputAutomationJFrame', i, jm_onAdd, [l_inputAutomationRobotChangeEvent],
    [ret(overload(this, [jm_onAdd__1, jm_onAdd__2], [['L:JcInputAutomationRobotChangeEvent'], ['L:JcInputAutomationConfigurationModuleChangeEvent']], [l_inputAutomationRobotChangeEvent]))]).

jmethod('JcInputAutomationJFrame', i, jm_onAdd__1, [l_inputAutomationRobotChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "onAdd"])),
            do(send(scall('JcInputRobotFactory', jm_getInstance, []), jm_add, [send(send(l_inputAutomationRobotChangeEvent, jm_getInputAutomationRobotInterfaceWrapper, []), jm_getInputRobotInterface, [])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onAdd", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', i, jm_onRemove, [l_inputAutomationRobotChangeEvent],
    [ret(overload(this, [jm_onRemove__1, jm_onRemove__2], [['L:JcInputAutomationRobotChangeEvent'], ['L:JcInputAutomationConfigurationModuleChangeEvent']], [l_inputAutomationRobotChangeEvent]))]).

jmethod('JcInputAutomationJFrame', i, jm_onRemove__1, [l_inputAutomationRobotChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "onRemove"])),
            do(send(scall('JcInputRobotFactory', jm_getInstance, []), jm_add, [send(send(l_inputAutomationRobotChangeEvent, jm_getInputAutomationRobotInterfaceWrapper, []), jm_getInputRobotInterface, [])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onRemove", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', i, jm_onAdd__2, [l_inputAutomationConfigurationChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "onAdd"])),
            do(send(fld(this, f_inputAutomationModuleConfigurations), jm_add, [send(l_inputAutomationConfigurationChangeEvent, jm_getInputAutomationModuleConfiguration, [])])),
            do(send(this, jm_init, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onAdd", l_e]))])], none)]).

    
jmethod('JcInputAutomationJFrame', i, jm_onRemove__2, [l_inputAutomationConfigurationChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "onRemove"])),
            local(l_inputAutomationConfiguration, fld(scall('JcInputAutomationConfigurationFactory', jm_getInstance, []), f_inputAutomationConfiguration)),
            local(l_inputAutomationModuleConfigurationList, send(l_inputAutomationConfiguration, jm_getInputAutomationModuleConfigurationList, [])),
            if(eq(l_inputAutomationModuleConfigurationList, null), [
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_putF, [cat(str("inputAutomationModuleConfigurationList: "), str(l_inputAutomationModuleConfigurationList)), this, fld(l_commonStrings, f_INIT)])),
                throw(new('JcException', []))], []),
            local(l_inputAutomationModuleConfigurations, new('JcInputAutomationModuleConfigurations', [send(l_inputAutomationConfiguration, jm_getInputAutomationModuleConfigurationList, [])])),
            do(send(l_inputAutomationModuleConfigurations, jm_remove, [send(l_inputAutomationConfigurationChangeEvent, jm_getInputAutomationModuleConfiguration, [])])),
            do(send(this, jm_init, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onRemove", l_e]))])], none)]).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_1', 'JcWindowFocusListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_2', 'JcFocusAdapter', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_3', 'JcListSelectionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_6', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_7', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_8', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_9', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_10', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_11', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_12', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

jclass('JcAnon_org_allbinary_input_automation_InputAutomationJFrame_13', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.input.automation', anonymous).

