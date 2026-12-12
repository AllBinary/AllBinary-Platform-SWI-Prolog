% Generated Code Do Not Modify

jclass('JcImageToolJFrame', 'JcJFrame', ['JcFileJDialogListenerInterface'], [f_logUtil = null, f_commonStrings = null, f_fileJDialog = null, f_imageProcessorInput = null, f_analysisActionJDialog = null, f_analyzeJMenuItem = null, f_blueJLabel = null, f_colorRangeJLabel = null, f_createStripImageJMenuItem = null, f_fileJMenu = null, f_generateSpriteSplitterMenuItem = null, f_generateRotationMenuItem = null, f_generateMirrorSpriteMenuItem = null, f_generateRotationSpriteJMenuItem = null, f_greenJLabel = null, f_jPanel1 = null, f_mainJMenuBar = null, f_maxBlueJTextField = null, f_maxGreenJTextField = null, f_maxJLabel = null, f_maxRedJTextField = null, f_minBlueJTextField = null, f_minGreenJTextField = null, f_minJLabel = null, f_minRedJTextField = null, f_mirrorJMenuItem = null, f_okJButton = null, f_openImageJMenuItem = null, f_processingJMenu = null, f_redJLabel = null, f_scaleImagesJMenuItem = null, f_canvasImagesJMenuItem = null, f_createIconImagesJMenuItem = null, f_titleJLabel = null], ['imageProcessorInputCompositeInterface' = null], 'org.allbinary.image.gui', class).

jmethod('JcImageToolJFrame', s, jclinit, [],
    [nop,
        do(scall('JcJFrame', jclinit, []))]).

    
jmethod('JcImageToolJFrame', s, jnew, [],
    [ret(alloc('JcImageToolJFrame', jinit_JcImageToolJFrame, [], false))]).

jmethod('JcImageToolJFrame', i, jinit_JcImageToolJFrame, [],
    [nop,
        do(nv(this, 'JcJFrame', jinit_JcJFrame, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
        do(send(this, jm_setSize, [640, 480])),
        do(send(send(this, jm_getMaxRedJTextField, []), jm_setText, ["255"])),
        do(send(send(this, jm_getMaxGreenJTextField, []), jm_setText, ["255"])),
        do(send(send(this, jm_getMaxBlueJTextField, []), jm_setText, ["255"])),
        do(send(send(this, jm_getMinRedJTextField, []), jm_setText, [fld(l_commonPhoneStrings, f_ZERO)])),
        do(send(send(this, jm_getMinGreenJTextField, []), jm_setText, [fld(l_commonPhoneStrings, f_ZERO)])),
        do(send(send(this, jm_getMinBlueJTextField, []), jm_setText, [fld(l_commonPhoneStrings, f_ZERO)])),
        set(fld(this, f_fileJDialog), new('JcFileJDialog', [])),
        do(send(fld(this, f_fileJDialog), jm_addFinishedListener, [this]))]).

    
jmethod('JcImageToolJFrame', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_analysisActionJDialog), new('JcJDialog', [])),
        set(fld(this, f_titleJLabel), new('JcJLabel', [])),
        set(fld(this, f_colorRangeJLabel), new('JcJLabel', [])),
        set(fld(this, f_redJLabel), new('JcJLabel', [])),
        set(fld(this, f_minJLabel), new('JcJLabel', [])),
        set(fld(this, f_maxJLabel), new('JcJLabel', [])),
        set(fld(this, f_greenJLabel), new('JcJLabel', [])),
        set(fld(this, f_blueJLabel), new('JcJLabel', [])),
        set(fld(this, f_minRedJTextField), new('JcJTextField', [])),
        set(fld(this, f_maxRedJTextField), new('JcJTextField', [])),
        set(fld(this, f_maxGreenJTextField), new('JcJTextField', [])),
        set(fld(this, f_minBlueJTextField), new('JcJTextField', [])),
        set(fld(this, f_maxBlueJTextField), new('JcJTextField', [])),
        set(fld(this, f_okJButton), new('JcJButton', [])),
        set(fld(this, f_minGreenJTextField), new('JcJTextField', [])),
        set(fld(this, f_jPanel1), new('JcJPanel', [])),
        set(fld(this, f_mainJMenuBar), new('JcJMenuBar', [])),
        set(fld(this, f_fileJMenu), new('JcJMenu', [])),
        set(fld(this, f_openImageJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_processingJMenu), new('JcJMenu', [])),
        set(fld(this, f_analyzeJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_generateSpriteSplitterMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_generateRotationMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_generateMirrorSpriteMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_generateRotationSpriteJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_createStripImageJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_mirrorJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_scaleImagesJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_canvasImagesJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_createIconImagesJMenuItem), new('JcJMenuItem', [])),
        do(send(fld(this, f_analysisActionJDialog), jm_setMinimumSize, [new('JcDimension', [350, 250])])),
        do(send(fld(this, f_titleJLabel), jm_setText, ["              Color At Action Options            "])),
        do(send(fld(this, f_colorRangeJLabel), jm_setText, ["Color Range"])),
        do(send(fld(this, f_redJLabel), jm_setText, ["Red:"])),
        do(send(fld(this, f_minJLabel), jm_setText, ["Minimum"])),
        do(send(fld(this, f_maxJLabel), jm_setText, ["Maximum"])),
        do(send(fld(this, f_greenJLabel), jm_setText, ["Green:"])),
        do(send(fld(this, f_blueJLabel), jm_setText, ["Blue:"])),
        do(send(fld(this, f_okJButton), jm_setText, ["OK"])),
        do(send(fld(this, f_okJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_okJButtonActionPerformed, [l_evt]))])], [])])),
        local(l_analysisActionJDialogLayout, new('JcGroupLayout', [send(fld(this, f_analysisActionJDialog), jm_getContentPane, [])])),
        do(send(send(fld(this, f_analysisActionJDialog), jm_getContentPane, []), jm_setLayout, [l_analysisActionJDialogLayout])),
        do(send(l_analysisActionJDialogLayout, jm_setHorizontalGroup, [send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(send(send(send(send(l_analysisActionJDialogLayout, jm_createSequentialGroup, []), jm_add, [send(send(send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [fld(this, f_blueJLabel)]), jm_add, [fld(this, f_greenJLabel)]), jm_add, [fld(this, f_redJLabel)]), jm_add, [fld(this, f_colorRangeJLabel)])]), jm_add, [29, 29, 29]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [sf('JcGroupLayout', 'TRAILING'), fld(this, f_minJLabel), sf('JcGroupLayout', 'DEFAULT_SIZE'), 58, sf('JcShort', 'MAX_VALUE')]), jm_add, [send(send(send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'TRAILING'), false]), jm_add, [sf('JcGroupLayout', 'LEADING'), fld(this, f_minBlueJTextField)]), jm_add, [sf('JcGroupLayout', 'LEADING'), fld(this, f_minGreenJTextField)]), jm_add, [sf('JcGroupLayout', 'LEADING'), fld(this, f_minRedJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 42, sf('JcShort', 'MAX_VALUE')]), jm_add, [sf('JcGroupLayout', 'LEADING'), fld(this, f_okJButton)])])]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'TRAILING')]), jm_add, [sf('JcGroupLayout', 'LEADING'), send(send(send(l_analysisActionJDialogLayout, jm_createSequentialGroup, []), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'TRAILING'), false]), jm_add, [sf('JcGroupLayout', 'LEADING'), fld(this, f_maxRedJTextField)]), jm_add, [sf('JcGroupLayout', 'LEADING'), send(send(send(l_analysisActionJDialogLayout, jm_createSequentialGroup, []), jm_add, [1, 1, 1]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [fld(this, f_maxBlueJTextField)]), jm_add, [fld(this, f_maxGreenJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), 43, sf('JcGroupLayout', 'PREFERRED_SIZE')])])])]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED'), 17, sf('JcShort', 'MAX_VALUE')])]), jm_add, [sf('JcGroupLayout', 'LEADING'), fld(this, f_maxJLabel), sf('JcGroupLayout', 'DEFAULT_SIZE'), 61, sf('JcShort', 'MAX_VALUE')])]), jm_addContainerGap, [])]), jm_add, [sf('JcGroupLayout', 'TRAILING'), send(send(send(l_analysisActionJDialogLayout, jm_createSequentialGroup, []), jm_add, [fld(this, f_titleJLabel)]), jm_add, [25, 25, 25])])])])])),
        do(send(l_analysisActionJDialogLayout, jm_setVerticalGroup, [send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'LEADING')]), jm_add, [send(send(send(send(send(send(send(send(send(send(send(send(send(l_analysisActionJDialogLayout, jm_createSequentialGroup, []), jm_add, [fld(this, f_titleJLabel)]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [send(send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'BASELINE')]), jm_add, [fld(this, f_minJLabel)]), jm_add, [fld(this, f_colorRangeJLabel)]), jm_add, [fld(this, f_maxJLabel)])]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'TRAILING')]), jm_add, [fld(this, f_redJLabel)]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'BASELINE')]), jm_add, [fld(this, f_minRedJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_add, [fld(this, f_maxRedJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'TRAILING')]), jm_add, [fld(this, f_greenJLabel)]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'BASELINE')]), jm_add, [fld(this, f_minGreenJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_add, [fld(this, f_maxGreenJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_addPreferredGap, [sf('JcLayoutStyle', 'RELATED')]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'TRAILING')]), jm_add, [fld(this, f_blueJLabel)]), jm_add, [send(send(send(l_analysisActionJDialogLayout, jm_createParallelGroup, [sf('JcGroupLayout', 'BASELINE')]), jm_add, [fld(this, f_minBlueJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_add, [fld(this, f_maxBlueJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])])]), jm_add, [16, 16, 16]), jm_add, [fld(this, f_okJButton)]), jm_addContainerGap, [sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')])])])),
        do(send(this, jm_setDefaultCloseOperation, [sf('JcWindowConstants', 'EXIT_ON_CLOSE')])),
        do(send(send(this, jm_getContentPane, []), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(send(this, jm_getContentPane, []), jm_add, [fld(this, f_jPanel1)])),
        do(send(fld(this, f_fileJMenu), jm_setText, ["File"])),
        do(send(fld(this, f_fileJMenu), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_fileJMenuActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_openImageJMenuItem), jm_setText, ["Open"])),
        do(send(fld(this, f_openImageJMenuItem), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_openImageJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_fileJMenu), jm_add, [fld(this, f_openImageJMenuItem)])),
        do(send(fld(this, f_mainJMenuBar), jm_add, [fld(this, f_fileJMenu)])),
        do(send(fld(this, f_processingJMenu), jm_setText, ["Processing"])),
        do(send(fld(this, f_processingJMenu), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_processingJMenuActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_analyzeJMenuItem), jm_setText, ["Image Analyze"])),
        do(send(fld(this, f_analyzeJMenuItem), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_analyzeJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_analyzeJMenuItem)])),
        do(send(fld(this, f_generateMirrorSpriteMenuItem), jm_setText, ["Mirror Sprite Generator"])),
        do(send(fld(this, f_generateMirrorSpriteMenuItem), jm_addActionListener, [anon(6, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_6', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_generateMirrorSpriteMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_generateMirrorSpriteMenuItem)])),
        do(send(fld(this, f_generateRotationSpriteJMenuItem), jm_setText, ["Rotation Sprite Generator"])),
        do(send(fld(this, f_generateRotationSpriteJMenuItem), jm_addActionListener, [anon(7, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_7', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_generateRotationSpriteJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_generateRotationSpriteJMenuItem)])),
        do(send(fld(this, f_generateSpriteSplitterMenuItem), jm_setText, ["Sprite Splitter Generator"])),
        do(send(fld(this, f_generateSpriteSplitterMenuItem), jm_addActionListener, [anon(8, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_8', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_generateSpriteSplitterMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_generateSpriteSplitterMenuItem)])),
        do(send(fld(this, f_generateRotationMenuItem), jm_setText, ["Rotate Image Generator"])),
        do(send(fld(this, f_generateRotationMenuItem), jm_addActionListener, [anon(9, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_9', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_generateRotationMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_generateRotationMenuItem)])),
        do(send(fld(this, f_createStripImageJMenuItem), jm_setText, ["Multi Image Unifier"])),
        do(send(fld(this, f_createStripImageJMenuItem), jm_addActionListener, [anon(10, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_10', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_createStripImageJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_createStripImageJMenuItem)])),
        do(send(fld(this, f_mirrorJMenuItem), jm_setText, ["Mirror Image(s)"])),
        do(send(fld(this, f_mirrorJMenuItem), jm_addActionListener, [anon(11, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_11', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_mirrorJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_mirrorJMenuItem)])),
        do(send(fld(this, f_scaleImagesJMenuItem), jm_setText, ["Scale Image(s)"])),
        do(send(fld(this, f_scaleImagesJMenuItem), jm_addActionListener, [anon(12, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_12', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_scaleImagesJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_scaleImagesJMenuItem)])),
        do(send(fld(this, f_canvasImagesJMenuItem), jm_setText, ["Canvas Image(s)"])),
        do(send(fld(this, f_canvasImagesJMenuItem), jm_addActionListener, [anon(13, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_13', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_canvasImagesJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_canvasImagesJMenuItem)])),
        do(send(fld(this, f_createIconImagesJMenuItem), jm_setText, ["Create Icon Image(s)"])),
        do(send(fld(this, f_createIconImagesJMenuItem), jm_addActionListener, [anon(14, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_14', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_createIconsJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_processingJMenu), jm_add, [fld(this, f_createIconImagesJMenuItem)])),
        do(send(fld(this, f_mainJMenuBar), jm_add, [fld(this, f_processingJMenu)])),
        do(send(this, jm_setJMenuBar, [fld(this, f_mainJMenuBar)])),
        do(send(this, jm_pack, []))]).

    
jmethod('JcImageToolJFrame', i, jm_createStripImageJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            local(l_imageUnifierJPanel, new('JcImageUnifierJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_imageUnifierJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_imageUnifierJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "createStripImageJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_okJButtonActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "okJButtonActionPerformed"])),
            local(l_imageAnalysisResultsArray, send(scall('JcImageAnalysis', jm_getInstance, []), jm_process, [send(fld(this, f_imageProcessorInput), jm_getBufferedImageArray, []), send(this, jm_getColorRangeInterface, [])])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [new('JcImageAnalysisResultsJPanel', [l_imageAnalysisResultsArray])])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            do(send(fld(this, f_analysisActionJDialog), jm_setVisible, [false])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), null)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "okJButtonActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_processingJMenuActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcImageToolJFrame', i, jm_openImageJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "openImageJMenuItemActionPerformed"])),
            do(send(fld(this, f_fileJDialog), jm_setVisible, [true]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "openImageJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_onFiles, [l_files],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str("Reading "), str(alen(l_files)))), str(" files.")), this, "onFiles"])),
            do(scall('JcArrays', jm_sort, [l_files, anon(15, 'JcAnon_org_allbinary_image_gui_ImageToolJFrame_15', 'JObject', [], [m(jm_compare, [l_file1, l_file2], [nop,
                    local(l_fileNameIndexValue1, send(ja(15), jm_extractIndexNumberIfAnyFromFileName, [send(l_file1, jm_getName, [])])),
                    local(l_fileNameIndexValue2, send(ja(15), jm_extractIndexNumberIfAnyFromFileName, [send(l_file2, jm_getName, [])])),
                    ret(bin(i, sub, l_fileNameIndexValue1, l_fileNameIndexValue2))]), m(jm_extractIndexNumberIfAnyFromFileName, [l_name], [nop,
                    local(l_i, 0),
                    try([
                        local(l_start, bin(i, add, sendh(l_name, jm_lastIndexOf, [95], ['C']), 1)),
                        local(l_end, sendh(l_name, jm_lastIndexOf, [46], ['C'])),
                        local(l_number, send(l_name, jm_substring, [l_start, l_end])),
                        set(l_i, scall('JcInteger', jm_parseInt, [l_number]))], [c(['JcException'], l_e, [
                        set(l_i, 0)])], none),
                    ret(l_i)])], [])])),
            local(l_bufferedImageArray, newarr([alen(l_files)], null)),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_files)), [do(pre(l_index, i, 1))], [
                set(idx(l_bufferedImageArray, l_index), scall('JcImageIO', jm_read, [idx(l_files, l_index)])),
                if(eq(idx(l_bufferedImageArray, l_index), null), [
                    throw(new('JcException', [cat(str("Unable to read file: "), str(send(idx(l_files, l_index), jm_getPath, [])))]))], [])]),
            set(fld(this, f_imageProcessorInput), new('JcImageProcessorInput', [l_files, l_bufferedImageArray])),
            do(send(fld(this, f_fileJDialog), jm_setVisible, [false])),
            if(ne(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), null), [
                do(send(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), jm_setImageProcessorInput, [fld(this, f_imageProcessorInput)]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onFiles", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_fileJMenuActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcImageToolJFrame', i, jm_analyzeJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "analyzeJMenuItemActionPerformed"])),
            do(send(fld(this, f_analysisActionJDialog), jm_setVisible, [true]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "analyzeJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_generateRotationSpriteJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "generateRotationSpriteJMenuItemActionPerformed"])),
            local(l_spriteImageJPanel, new('JcRotationSpriteImageJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_spriteImageJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_spriteImageJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateRotationSpriteJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_generateSpriteSplitterMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "generateRotationSpriteJMenuItemActionPerformed"])),
            local(l_imageJPanel, new('JcSpriteSplitterImageJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_imageJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_imageJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateRotationMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_generateRotationMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "generateRotationSpriteJMenuItemActionPerformed"])),
            local(l_rotationImageJPanel, new('JcRotationImageJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_rotationImageJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_rotationImageJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateRotationMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_scaleImagesJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "scaleImagesJMenuItemActionPerformed"])),
            local(l_resizeImageJPanel, new('JcResizeImageJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_resizeImageJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_resizeImageJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "scaleImagesJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_createIconsJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "createIconsJMenuItemActionPerformed"])),
            local(l_createIconImagesJPanel, new('JcCreateIconImagesJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_createIconImagesJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_createIconImagesJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "scaleImagesJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_canvasImagesJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "canvasImagesJMenuItemActionPerformed"])),
            local(l_resizeImageJPanel, new('JcCanvasImageJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_resizeImageJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_resizeImageJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "scaleImagesJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_generateMirrorSpriteMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "generateMirrorSpriteJMenuItemActionPerformed"])),
            local(l_spriteImageJPanel, new('JcMirrorSpriteImageJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_spriteImageJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_spriteImageJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateMirrorSpriteJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_mirrorJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "generateMirrorJMenuItemActionPerformed"])),
            local(l_mirrorImageJPanel, new('JcMirrorImageJPanel', [fld(this, f_imageProcessorInput)])),
            do(send(fld(this, f_jPanel1), jm_removeAll, [])),
            do(send(fld(this, f_jPanel1), jm_add, [l_mirrorImageJPanel])),
            do(send(fld(this, f_jPanel1), jm_updateUI, [])),
            set(sf('JcImageToolJFrame', 'imageProcessorInputCompositeInterface'), l_mirrorImageJPanel)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateMirrorJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageToolJFrame', i, jm_getColorRangeInterface, [],
    [nop,
        local(l_colorRangeInterface, new('JcColorRange', [])),
        do(send(l_colorRangeInterface, jm_setMinRed, [send(send(send(this, jm_getMinRedJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMaxRed, [send(send(send(this, jm_getMaxRedJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMinGreen, [send(send(send(this, jm_getMinGreenJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMaxGreen, [send(send(send(this, jm_getMaxGreenJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMinBlue, [send(send(send(this, jm_getMinBlueJTextField, []), jm_getText, []), jm_intValue, [])])),
        do(send(l_colorRangeInterface, jm_setMaxBlue, [send(send(send(this, jm_getMaxBlueJTextField, []), jm_getText, []), jm_intValue, [])])),
        ret(l_colorRangeInterface)]).

    
jmethod('JcImageToolJFrame', i, jm_getMaxBlueJTextField, [],
    [nop,
        ret(fld(this, f_maxBlueJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_setMaxBlueJTextField, [l_maxBlueJTextField],
    [nop,
        set(fld(this, f_maxBlueJTextField), fld(this, f_maxBlueJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_getMaxGreenJTextField, [],
    [nop,
        ret(fld(this, f_maxGreenJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_setMaxGreenJTextField, [l_maxGreenJTextField],
    [nop,
        set(fld(this, f_maxGreenJTextField), fld(this, f_maxGreenJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_getMaxRedJTextField, [],
    [nop,
        ret(fld(this, f_maxRedJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_setMaxRedJTextField, [l_maxRedJTextField],
    [nop,
        set(fld(this, f_maxRedJTextField), fld(this, f_maxRedJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_getMinBlueJTextField, [],
    [nop,
        ret(fld(this, f_minBlueJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_setMinBlueJTextField, [l_minBlueJTextField],
    [nop,
        set(fld(this, f_minBlueJTextField), fld(this, f_minBlueJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_getMinGreenJTextField, [],
    [nop,
        ret(fld(this, f_minGreenJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_setMinGreenJTextField, [l_minGreenJTextField],
    [nop,
        set(fld(this, f_minGreenJTextField), fld(this, f_minGreenJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_getMinRedJTextField, [],
    [nop,
        ret(fld(this, f_minRedJTextField))]).

    
jmethod('JcImageToolJFrame', i, jm_setMinRedJTextField, [l_minRedJTextField],
    [nop,
        set(fld(this, f_minRedJTextField), fld(this, f_minRedJTextField))]).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_6', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_7', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_8', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_9', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_10', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_11', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_12', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_13', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_14', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageToolJFrame_15', 'JObject', ['JcComparator'], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

