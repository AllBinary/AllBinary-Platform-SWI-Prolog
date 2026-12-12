% Generated Code Do Not Modify

jclass('JcGenericModuleConfigurationJPanel', 'JcJPanel', ['JcGenericModuleConfigurationInterface'], [f_logUtil = null, f_stringUtil = null, f_commonStrings = null, f_genericProfiles = null, f_selectedGenericProfile = null, f_blankGenericProfileActionsJPanel = null, f_buttonGroup2 = null, f_captureComparisonJCheckBox = null, f_captureMotionAnalysisJCheckBox = null, f_deleteProfileJButton = null, f_genericJTabbedPane = null, f_genericProfilesJList = null, f_genericProfilesJPanel = null, f_genericProfilesJScrollPane = null, f_jLabel1 = null, f_jLabel2 = null, f_jLabel3 = null, f_jPanel1 = null, f_newProfileJButton = null, f_newProfileJDialog = null, f_newProfileNameJLabel = null, f_newProfileNameJTextField = null, f_okNewProfileJButton = null, f_savedCaptureJRadioButton = null, f_screenCaptureJRadioButton = null], [], 'org.allbinary.input.automation.module.generic.configuration', class).

jmethod('JcGenericModuleConfigurationJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcGenericModuleConfigurationJPanel', s, jnew, [],
    [ret(alloc('JcGenericModuleConfigurationJPanel', jinit_JcGenericModuleConfigurationJPanel, [], false))]).

jmethod('JcGenericModuleConfigurationJPanel', i, jinit_JcGenericModuleConfigurationJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        do(send(this, jm_setGenericProfiles, [new('JcGenericProfiles', [sf('JcGenericProfiles', 'DEFAULT_FILE')])])),
        do(send(this, jm_selectFirstElement, []))]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_newProfileJDialog), new('JcJDialog', [])),
        set(fld(this, f_okNewProfileJButton), new('JcJButton', [])),
        set(fld(this, f_newProfileNameJLabel), new('JcJLabel', [])),
        set(fld(this, f_newProfileNameJTextField), new('JcJTextField', [])),
        set(fld(this, f_buttonGroup2), new('JcButtonGroup', [])),
        set(fld(this, f_genericJTabbedPane), new('JcJTabbedPane', [])),
        set(fld(this, f_genericProfilesJPanel), new('JcJPanel', [])),
        set(fld(this, f_genericProfilesJScrollPane), new('JcJScrollPane', [])),
        set(fld(this, f_genericProfilesJList), new('JcJList', [])),
        set(fld(this, f_newProfileJButton), new('JcJButton', [])),
        set(fld(this, f_deleteProfileJButton), new('JcJButton', [])),
        set(fld(this, f_jPanel1), new('JcJPanel', [])),
        set(fld(this, f_screenCaptureJRadioButton), new('JcJRadioButton', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_savedCaptureJRadioButton), new('JcJRadioButton', [])),
        set(fld(this, f_captureMotionAnalysisJCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_captureComparisonJCheckBox), new('JcJCheckBox', [])),
        set(fld(this, f_jLabel3), new('JcJLabel', [])),
        set(fld(this, f_blankGenericProfileActionsJPanel), new('JcJPanel', [])),
        do(send(fld(this, f_newProfileJDialog), jm_setMinimumSize, [new('JcDimension', [250, 150])])),
        do(send(fld(this, f_newProfileJDialog), jm_setResizable, [false])),
        do(send(fld(this, f_okNewProfileJButton), jm_setText, ["Ok"])),
        do(send(fld(this, f_okNewProfileJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okNewProfileJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_newProfileNameJLabel), jm_setText, ["New Profile Name"])),
        local(l_newProfileJDialogLayout, new('JcGroupLayout', [send(fld(this, f_newProfileJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_newProfileJDialog), jm_getContentPane, []), jm_setLayout, [l_newProfileJDialogLayout])),
        do(send(l_newProfileJDialogLayout, jm_setHorizontalGroup, [send(send(l_newProfileJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_newProfileJDialogLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(l_newProfileJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_newProfileJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [80, 80, 80]), jm_addComponent, [fld(this, f_newProfileNameJLabel)])]), jm_addGroup, [send(send(send(l_newProfileJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [30, 30, 30]), jm_addComponent, [fld(this, f_newProfileNameJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 180, sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGroup, [send(send(send(l_newProfileJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [100, 100, 100]), jm_addComponent, [fld(this, f_okNewProfileJButton)])])]), jm_addContainerGap, [35, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_newProfileJDialogLayout, jm_setVerticalGroup, [send(send(l_newProfileJDialogLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(l_newProfileJDialogLayout, jm_createSequentialGroup, []), jm_addGap, [10, 10, 10]), jm_addComponent, [fld(this, f_newProfileNameJLabel)]), jm_addGap, [16, 16, 16]), jm_addComponent, [fld(this, f_newProfileNameJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addGap, [20, 20, 20]), jm_addComponent, [fld(this, f_okNewProfileJButton)])])])),
        do(send(this, jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [400, 300])])),
        do(send(this, jm_setPreferredSize, [new('JcDimension', [700, 700])])),
        do(send(fld(this, f_genericJTabbedPane), jm_setToolTipText, [fld(fld(this, f_stringUtil), f_EMPTY_STRING)])),
        do(send(fld(this, f_genericJTabbedPane), jm_setMinimumSize, [new('JcDimension', [800, 600])])),
        do(send(fld(this, f_genericProfilesJPanel), jm_setMinimumSize, [new('JcDimension', [400, 300])])),
        do(send(fld(this, f_genericProfilesJPanel), jm_setPreferredSize, [new('JcDimension', [0, 0])])),
        do(send(fld(this, f_genericProfilesJList), jm_addListSelectionListener, [anon(2, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_2', 'JcListSelectionListener', [], [m(jm_valueChanged, [l_evt], [nop,
                do(send(this, jm_genericProfilesJListValueChanged, [l_evt]))])], [])])),
        do(send(fld(this, f_genericProfilesJScrollPane), jm_setViewportView, [fld(this, f_genericProfilesJList)])),
        do(send(fld(this, f_newProfileJButton), jm_setText, ["New"])),
        do(send(fld(this, f_newProfileJButton), jm_setToolTipText, ["Creates a new profile"])),
        do(send(fld(this, f_newProfileJButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_newProfileJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_deleteProfileJButton), jm_setText, ["Delete"])),
        do(send(fld(this, f_deleteProfileJButton), jm_setToolTipText, ["Deletes the selected profile"])),
        do(send(fld(this, f_deleteProfileJButton), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_deleteProfileJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jPanel1), jm_setPreferredSize, [new('JcDimension', [1000, 100])])),
        do(send(fld(this, f_screenCaptureJRadioButton), jm_setText, ["Screen Captures"])),
        do(send(fld(this, f_screenCaptureJRadioButton), jm_setToolTipText, ["Records the screen into memory for logical processing"])),
        do(send(fld(this, f_screenCaptureJRadioButton), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_screenCaptureJRadioButton), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_screenCaptureJRadioButton), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_screenCaptureJRadioButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Profile Options"])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Process From:"])),
        do(send(fld(this, f_savedCaptureJRadioButton), jm_setText, ["Saved Images"])),
        do(send(fld(this, f_savedCaptureJRadioButton), jm_setToolTipText, ["Loads images from files for logical processing.  Usually for debugging your profile actions"])),
        do(send(fld(this, f_savedCaptureJRadioButton), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_savedCaptureJRadioButton), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_savedCaptureJRadioButton), jm_addActionListener, [anon(6, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_6', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_savedCaptureJRadioButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_setText, ["Motion Analysis"])),
        do(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_setToolTipText, ["Uses image comparison and contraints to locate moving objects"])),
        do(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_addActionListener, [anon(7, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_7', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_captureMotionAnalysisJCheckBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_captureComparisonJCheckBox), jm_setText, ["Comparison"])),
        do(send(fld(this, f_captureComparisonJCheckBox), jm_setToolTipText, ["Compares the last two input images for multi image logic"])),
        do(send(fld(this, f_captureComparisonJCheckBox), jm_setBorder, [scall('JcBorderFactory', jm_createEmptyBorder, [0, 0, 0, 0])])),
        do(send(fld(this, f_captureComparisonJCheckBox), jm_setMargin, [new('JcInsets', [0, 0, 0, 0])])),
        do(send(fld(this, f_captureComparisonJCheckBox), jm_addActionListener, [anon(8, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_8', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_captureComparisonJCheckBoxActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel3), jm_setText, ["Image Processing:"])),
        do(send(fld(this, f_jLabel3), jm_setToolTipText, ["Turns on/off various extended image processing"])),
        local(l_jPanel1Layout, new('JcGroupLayout', [fld(this, f_jPanel1)])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [l_jPanel1Layout])),
        do(send(l_jPanel1Layout, jm_setHorizontalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(send(send(send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_screenCaptureJRadioButton)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addComponent, [fld(this, f_savedCaptureJRadioButton)]), jm_addComponent, [fld(this, f_captureMotionAnalysisJCheckBox)]), jm_addComponent, [fld(this, f_captureComparisonJCheckBox)]), jm_addComponent, [fld(this, f_jLabel3)])]), jm_addContainerGap, [22, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_jPanel1Layout, jm_setVerticalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addGap, [7, 7, 7]), jm_addComponent, [fld(this, f_screenCaptureJRadioButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_savedCaptureJRadioButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel3)]), jm_addGap, [7, 7, 7]), jm_addComponent, [fld(this, f_captureComparisonJCheckBox)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_captureMotionAnalysisJCheckBox)]), jm_addContainerGap, [106, sf('JcShort', 'MAX_VALUE')])])])),
        local(l_genericProfilesJPanelLayout, new('JcGroupLayout', [fld(this, f_genericProfilesJPanel)])),
        do(send(fld(this, f_genericProfilesJPanel), jm_setLayout, [l_genericProfilesJPanelLayout])),
        do(send(l_genericProfilesJPanelLayout, jm_setHorizontalGroup, [send(send(l_genericProfilesJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(l_genericProfilesJPanelLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_genericProfilesJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_genericProfilesJPanelLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_newProfileJButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_deleteProfileJButton)])]), jm_addGroup, [send(send(send(send(l_genericProfilesJPanelLayout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_genericProfilesJScrollPane), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), 119, sf('JcShort', 'MAX_VALUE')])])]), jm_addContainerGap, [])])])),
        do(send(l_genericProfilesJPanelLayout, jm_setVerticalGroup, [send(send(l_genericProfilesJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(l_genericProfilesJPanelLayout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_genericProfilesJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_newProfileJButton)]), jm_addComponent, [fld(this, f_deleteProfileJButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_genericProfilesJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'DEFAULT_SIZE'), 246, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_genericProfilesJScrollPane), sf('JcGroupLayout', 'DEFAULT_SIZE'), 246, sf('JcShort', 'MAX_VALUE')])])])])),
        do(send(fld(this, f_genericJTabbedPane), jm_addTab, ["Profiles", fld(this, f_genericProfilesJPanel)])),
        local(l_blankGenericProfileActionsJPanelLayout, new('JcGroupLayout', [fld(this, f_blankGenericProfileActionsJPanel)])),
        do(send(fld(this, f_blankGenericProfileActionsJPanel), jm_setLayout, [l_blankGenericProfileActionsJPanelLayout])),
        do(send(l_blankGenericProfileActionsJPanelLayout, jm_setHorizontalGroup, [send(send(l_blankGenericProfileActionsJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 395, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_blankGenericProfileActionsJPanelLayout, jm_setVerticalGroup, [send(send(l_blankGenericProfileActionsJPanelLayout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 275, sf('JcShort', 'MAX_VALUE')])])),
        do(send(fld(this, f_genericJTabbedPane), jm_addTab, ["Actions", fld(this, f_blankGenericProfileActionsJPanel)])),
        do(send(this, jm_add, [fld(this, f_genericJTabbedPane)]))]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_savedCaptureJRadioButtonActionPerformed, [l_evt],
    [nop,
        try([
            if(send(fld(this, f_savedCaptureJRadioButton), jm_isSelected, []), [
                do(send(fld(this, f_logUtil), jm_putF, ["Selected", this, "savedCaptureJRadioButtonActionPerformed"])),
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_add, [sf('JcGenericProfileDataWorkerType', 'SAVED_CAPTURE')])),
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_remove, [sf('JcGenericProfileDataWorkerType', 'SCREEN_CAPTURE')])),
                do(send(fld(this, f_screenCaptureJRadioButton), jm_setSelected, [false])),
                do(send(send(this, jm_getGenericProfiles, []), jm_save, []))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "savedCaptureJRadioButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_screenCaptureJRadioButtonActionPerformed, [l_evt],
    [nop,
        try([
            if(send(fld(this, f_screenCaptureJRadioButton), jm_isSelected, []), [
                do(send(fld(this, f_logUtil), jm_putF, ["Selected", this, "screenCaptureJRadioButtonActionPerformed"])),
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_add, [sf('JcGenericProfileDataWorkerType', 'SCREEN_CAPTURE')])),
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_remove, [sf('JcGenericProfileDataWorkerType', 'SAVED_CAPTURE')])),
                do(send(fld(this, f_savedCaptureJRadioButton), jm_setSelected, [false])),
                do(send(send(this, jm_getGenericProfiles, []), jm_save, []))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "screenCaptureJRadioButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_captureMotionAnalysisJCheckBoxActionPerformed, [l_evt],
    [nop,
        try([
            if(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_isSelected, []), [
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_add, [sf('JcGenericProfileDataWorkerType', 'MOTION')]))], [
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_remove, [sf('JcGenericProfileDataWorkerType', 'MOTION')]))]),
            do(send(send(this, jm_getGenericProfiles, []), jm_save, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "captureComparisonJCheckBoxActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_captureComparisonJCheckBoxActionPerformed, [l_evt],
    [nop,
        try([
            if(send(fld(this, f_captureComparisonJCheckBox), jm_isSelected, []), [
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_add, [sf('JcGenericProfileDataWorkerType', 'COMPARISON')]))], [
                do(send(send(this, jm_getSelectedGenericProfile, []), jm_remove, [sf('JcGenericProfileDataWorkerType', 'COMPARISON')]))]),
            do(send(send(this, jm_getGenericProfiles, []), jm_save, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "captureComparisonJCheckBoxActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_updateProfileUI, [l_profileNameString],
    [nop,
        do(send(send(this, jm_getBlankGenericProfileActionsJPanel, []), jm_removeAll, [])),
        if(ne(l_profileNameString, null), [
            local(l_genericProfileActionsJPanel, new('JcGenericProfileActionsJPanel', [])),
            do(send(this, jm_setSelectedGenericProfile, [send(send(this, jm_getGenericProfiles, []), jm_get, [l_profileNameString])])),
            do(send(send(this, jm_getSelectedGenericProfile, []), jm_setGenericProfileActions, [new('JcGenericProfileActions', [l_genericProfileActionsJPanel, l_profileNameString])])),
            do(send(l_genericProfileActionsJPanel, jm_setGenericProfileActions, [send(send(this, jm_getSelectedGenericProfile, []), jm_getGenericProfileActions, [])])),
            do(send(l_genericProfileActionsJPanel, jm_selectFirstElement, [])),
            local(l_layout, send(send(this, jm_getBlankGenericProfileActionsJPanel, []), jm_getLayout, [])),
            do(send(l_layout, jm_setHorizontalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 395, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [l_genericProfileActionsJPanel, sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
            do(send(l_layout, jm_setVerticalGroup, [send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 256, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [l_genericProfileActionsJPanel, sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])),
            do(send(this, jm_updateProfileOptions, [])),
            do(send(fld(this, f_logUtil), jm_putF, ["Setting Configuration Profile JPanel", this, "updateProfileUI"]))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Null Configuration Profile", this, "updateProfileUI"]))])]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_selectFirstElement, [],
    [nop,
        do(send(fld(this, f_genericProfilesJList), jm_setModel, [send(send(send(this, jm_getGenericProfiles, []), jm_getDefaultListModelHelper, []), jm_getListModel, [])])),
        if(cmp(gt, send(send(fld(this, f_genericProfilesJList), jm_getModel, []), jm_getSize, []), 0), [
            do(send(fld(this, f_genericProfilesJList), jm_setSelectedValue, [send(send(fld(this, f_genericProfilesJList), jm_getModel, []), jm_getElementAt, [0]), true])),
            do(send(this, jm_updateProfileUI, [send(send(fld(this, f_genericProfilesJList), jm_getModel, []), jm_getElementAt, [0])]))], [])]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_updateProfileOptions, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "updateProfileOptions"])),
        local(l_genericProfile, send(this, jm_getSelectedGenericProfile, [])),
        local(l_vector, send(l_genericProfile, jm_getGenericProfileDataWorkerTypeVector, [])),
        do(send(fld(this, f_screenCaptureJRadioButton), jm_setSelected, [false])),
        do(send(fld(this, f_savedCaptureJRadioButton), jm_setSelected, [false])),
        do(send(fld(this, f_captureComparisonJCheckBox), jm_setSelected, [false])),
        do(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_setSelected, [false])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_genericProfileDataWorkerType, send(l_vector, jm_get, [l_index])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(send(l_genericProfile, jm_getName, [])), str(" has GenericProfileDataWorkerType: "))), str(send(l_genericProfileDataWorkerType, jm_toString, []))), this, "updateProfileOptions"])),
            if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'SCREEN_CAPTURE')), [
                do(send(fld(this, f_logUtil), jm_putF, ["Screen Capture Selected", this, "updateProfileOptions"])),
                do(send(fld(this, f_screenCaptureJRadioButton), jm_setSelected, [true]))], [
                if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'SAVED_CAPTURE')), [
                do(send(fld(this, f_logUtil), jm_putF, ["Saved Capture Selected", this, "updateProfileOptions"])),
                do(send(fld(this, f_savedCaptureJRadioButton), jm_setSelected, [true]))], [
                if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'COMPARISON')), [
                do(send(fld(this, f_logUtil), jm_putF, ["Checking Comparison Box", this, "updateProfileOptions"])),
                do(send(fld(this, f_captureComparisonJCheckBox), jm_setSelected, [true]))], [
                if(eq(l_genericProfileDataWorkerType, sf('JcGenericProfileDataWorkerType', 'MOTION')), [
                do(send(fld(this, f_logUtil), jm_putF, ["Checking Motion Box", this, "updateProfileOptions"])),
                do(send(fld(this, f_captureMotionAnalysisJCheckBox), jm_setSelected, [true]))], [])])])])]),
        if(and(not(send(fld(this, f_screenCaptureJRadioButton), jm_isSelected, [])), not(send(fld(this, f_savedCaptureJRadioButton), jm_isSelected, []))), [
            do(send(fld(this, f_screenCaptureJRadioButton), jm_setSelected, [true])),
            do(send(send(this, jm_getSelectedGenericProfile, []), jm_add, [sf('JcGenericProfileDataWorkerType', 'SCREEN_CAPTURE')]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, "updateProfileOptions"]))]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_getBlankGenericProfileActionsJPanel, [],
    [nop,
        ret(fld(this, f_blankGenericProfileActionsJPanel))]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_setBlankGenericProfileActionsJPanel, [l_blankGenericProfileActionsJPanel],
    [nop,
        set(fld(this, f_blankGenericProfileActionsJPanel), l_blankGenericProfileActionsJPanel)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_getGenericProfiles, [],
    [nop,
        ret(fld(this, f_genericProfiles))]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_setGenericProfiles, [l_genericProfiles],
    [nop,
        set(fld(this, f_genericProfiles), l_genericProfiles)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_getSelectedGenericProfile, [],
    [nop,
        ret(fld(this, f_selectedGenericProfile))]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_setSelectedGenericProfile, [l_selectedGenericProfile],
    [nop,
        set(fld(this, f_selectedGenericProfile), l_selectedGenericProfile)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_genericProfilesJListValueChanged, [l_evt],
    [nop,
        try([
            local(l_profileNameString, send(fld(this, f_genericProfilesJList), jm_getSelectedValue, [])),
            do(send(this, jm_updateProfileUI, [l_profileNameString]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "genericProfilesJListValueChanged", l_e]))])], none)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_deleteProfileJButtonActionPerformed, [l_evt],
    [nop,
        try([
            local(l_anyType, send(fld(this, f_genericProfilesJList), jm_getSelectedValues, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_anyType)), [do(pre(l_index, i, 1))], [
                local(l_nextSelectedValueString, idx(l_anyType, l_index)),
                do(send(send(this, jm_getGenericProfiles, []), jm_remove, [l_nextSelectedValueString]))]),
            do(send(this, jm_selectFirstElement, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "deleteProfileJButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_okNewProfileJButtonActionPerformed, [l_evt],
    [nop,
        try([
            local(l_newProfileName, send(fld(this, f_newProfileNameJTextField), jm_getText, [])),
            do(send(send(this, jm_getGenericProfiles, []), jm_add, [l_newProfileName])),
            do(send(fld(this, f_genericProfilesJList), jm_setModel, [send(send(send(this, jm_getGenericProfiles, []), jm_getDefaultListModelHelper, []), jm_getListModel, [])])),
            do(send(fld(this, f_genericProfilesJList), jm_setSelectedValue, [l_newProfileName, true])),
            do(send(fld(this, f_newProfileJDialog), jm_setVisible, [false])),
            do(send(this, jm_updateProfileUI, [l_newProfileName]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "okNewProfileJButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcGenericModuleConfigurationJPanel', i, jm_newProfileJButtonActionPerformed, [l_evt],
    [nop,
        do(send(fld(this, f_newProfileJDialog), jm_setVisible, [true]))]).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_2', 'JcListSelectionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_6', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_7', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_8', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration', anonymous).

