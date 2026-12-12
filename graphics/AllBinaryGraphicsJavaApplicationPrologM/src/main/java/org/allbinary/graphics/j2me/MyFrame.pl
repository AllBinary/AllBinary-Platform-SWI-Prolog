% Generated Code Do Not Modify

jclass('JcMyFrame', 'JcJFrame', ['JcFileJDialogListenerInterface', 'JcHashMapJDialogListenerInterface', 'JcKeyListener'], [f_logUtil = null, f_commonStrings = null, f_guiLog = null, f_xslHelper = null, f_JAVA_TEMPLATE = null, f_SAVEEXTENSION = null, f_JAVAEXTENSION = null, f_fileJDialog = null, f_rotateJDialog = null, f_animateJButton = null, f_autoDamageJMenuItem = null, f_autoExplodeJMenuItem = null, f_autoGrowJMenuItem = null, f_autoRotateGenerationJMenuItem = null, f_autoSheildMenuItem = null, f_autoShrinkJMenuItem = null, f_centerJMenuItem = null, f_copyJMenuItem1 = null, f_exitJMenuItem = null, f_explodeAllJMenuItem = null, f_exportJMenuItem1 = null, f_fileJMenu = null, f_frameJMenu = null, f_generateJMenu = null, f_insertAfterJMenuItem = null, f_insertBeforeJMenuItem = null, f_jButton1 = null, f_jButton2 = null, f_jButton3 = null, f_jButton4 = null, f_jButton41 = null, f_jButton5 = null, f_jMenu1 = null, f_jMenuItem1 = null, f_jPanel1 = null, f_jTabbedPane = null, f_jToolBar1 = null, f_mainJPanel = null, f_menuJMenuBar = null, f_newJMenuItem = null, f_nextFrameJMenuItem = null, f_objectJMenu = null, f_openJButton = null, f_openJMenuItem = null, f_playJButton = null, f_previousFrameJMenuItem = null, f_removeJMenuItem = null, f_saveAsJMenuItem = null, f_saveJButton = null, f_saveJMenuItem = null, f_statusJPanel = null, f_stopJjButton = null, f_viewJMenu = null, f_zoomInJMenuItem = null, f_zoomOutJMenuItem = null], ['MAXWORKAREAS' = 0, 'numberOfWorkAreas' = 0, 'PATH' = null, 'SAVE_PATH' = null, 'TEMPLATE_EXPORT_PATH' = null, 'statusJLabel' = null], 'org.allbinary.graphics.j2me', class).

jmethod('JcMyFrame', s, jclinit, [],
    [nop,
        do(scall('JcJFrame', jclinit, [])),
        set(sf('JcMyFrame', 'MAXWORKAREAS'), 10),
        set(sf('JcMyFrame', 'numberOfWorkAreas'), 0),
        set(sf('JcMyFrame', 'PATH'), "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"),
        set(sf('JcMyFrame', 'SAVE_PATH'), cat(str(sf('JcMyFrame', 'PATH')), str("/save"))),
        set(sf('JcMyFrame', 'TEMPLATE_EXPORT_PATH'), cat(str(sf('JcMyFrame', 'PATH')), str("/templates/export")))]).

    
jmethod('JcMyFrame', s, jnew, [],
    [ret(alloc('JcMyFrame', jinit_JcMyFrame, [], false))]).

jmethod('JcMyFrame', i, jinit_JcMyFrame, [],
    [nop,
        do(nv(this, 'JcJFrame', jinit_JcJFrame, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_guiLog), scall('JcGuiLog', jm_getInstance, [])),
        set(fld(this, f_xslHelper), scall('JcXslHelper', jm_getInstance, [])),
        set(fld(this, f_JAVA_TEMPLATE), "svgExport.xsl"),
        set(fld(this, f_SAVEEXTENSION), ".gxml"),
        set(fld(this, f_JAVAEXTENSION), ".javax"),
        do(send(this, jm_initComponents, [])),
        do(send(this, jm_setSize, [new('JcDimension', [550, 400])])),
        do(send(fld(this, f_mainJPanel), jm_setSize, [new('JcDimension', [550, 400])])),
        do(send(fld(this, f_jTabbedPane), jm_setSize, [new('JcDimension', [550, 400])])),
        set(fld(this, f_fileJDialog), new('JcFileJDialog', [])),
        do(send(fld(this, f_fileJDialog), jm_addFinishedListener, [this])),
        set(fld(this, f_rotateJDialog), new('JcRotateJDialog', [this, false]))]).

    
jmethod('JcMyFrame', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jToolBar1), new('JcJToolBar', [])),
        set(fld(this, f_jButton2), new('JcJButton', [])),
        set(fld(this, f_saveJButton), new('JcJButton', [])),
        set(fld(this, f_jButton1), new('JcJButton', [])),
        set(fld(this, f_openJButton), new('JcJButton', [])),
        set(fld(this, f_jButton3), new('JcJButton', [])),
        set(fld(this, f_jButton4), new('JcJButton', [])),
        set(fld(this, f_jButton41), new('JcJButton', [])),
        set(fld(this, f_jButton5), new('JcJButton', [])),
        set(fld(this, f_animateJButton), new('JcJButton', [])),
        set(fld(this, f_playJButton), new('JcJButton', [])),
        set(fld(this, f_stopJjButton), new('JcJButton', [])),
        set(fld(this, f_jPanel1), new('JcJPanel', [])),
        set(fld(this, f_mainJPanel), new('JcJPanel', [])),
        set(fld(this, f_jTabbedPane), new('JcJTabbedPane', [])),
        set(fld(this, f_statusJPanel), new('JcJPanel', [])),
        set(sf('JcMyFrame', 'statusJLabel'), new('JcJLabel', [])),
        set(fld(this, f_menuJMenuBar), new('JcJMenuBar', [])),
        set(fld(this, f_fileJMenu), new('JcJMenu', [])),
        set(fld(this, f_newJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_openJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_saveJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_saveAsJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_exportJMenuItem1), new('JcJMenuItem', [])),
        set(fld(this, f_exitJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_viewJMenu), new('JcJMenu', [])),
        set(fld(this, f_zoomInJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_zoomOutJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_objectJMenu), new('JcJMenu', [])),
        set(fld(this, f_explodeAllJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_frameJMenu), new('JcJMenu', [])),
        set(fld(this, f_previousFrameJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_nextFrameJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_removeJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_copyJMenuItem1), new('JcJMenuItem', [])),
        set(fld(this, f_insertAfterJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_insertBeforeJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_generateJMenu), new('JcJMenu', [])),
        set(fld(this, f_centerJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_autoDamageJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_autoExplodeJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_autoGrowJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_jMenuItem1), new('JcJMenuItem', [])),
        set(fld(this, f_autoRotateGenerationJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_autoSheildMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_autoShrinkJMenuItem), new('JcJMenuItem', [])),
        set(fld(this, f_jMenu1), new('JcJMenu', [])),
        do(send(this, jm_addWindowListener, [anon(1, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_1', 'JcWindowAdapter', [], [m(jm_windowClosing, [l_evt], [nop,
                do(send(this, jm_exitForm, [l_evt]))])], [])])),
        do(send(fld(this, f_jButton2), jm_setText, ["New"])),
        do(send(fld(this, f_jButton2), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jButton2ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_jButton2)])),
        do(send(fld(this, f_saveJButton), jm_setText, ["Save"])),
        do(send(fld(this, f_saveJButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_saveJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_saveJButton)])),
        do(send(fld(this, f_jButton1), jm_setText, ["Export"])),
        do(send(fld(this, f_jButton1), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jButton1ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_jButton1)])),
        do(send(fld(this, f_openJButton), jm_setText, ["Open"])),
        do(send(fld(this, f_openJButton), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_openJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_openJButton)])),
        do(send(fld(this, f_jButton3), jm_setText, ["Copy"])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_jButton3)])),
        do(send(fld(this, f_jButton4), jm_setText, ["Insert Before"])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_jButton4)])),
        do(send(fld(this, f_jButton41), jm_setText, ["Insert After"])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_jButton41)])),
        do(send(fld(this, f_jButton5), jm_setText, ["Delete"])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_jButton5)])),
        do(send(fld(this, f_animateJButton), jm_setText, ["AnimateEdit"])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_animateJButton)])),
        do(send(fld(this, f_playJButton), jm_setText, ["Play"])),
        do(send(fld(this, f_playJButton), jm_addMouseListener, [anon(6, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_6', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_playJButtonMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_playJButton)])),
        do(send(fld(this, f_stopJjButton), jm_setText, ["Stop"])),
        do(send(fld(this, f_stopJjButton), jm_addMouseListener, [anon(7, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_7', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_stopJjButtonMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_jToolBar1), jm_add, [fld(this, f_stopJjButton)])),
        do(send(send(this, jm_getContentPane, []), jm_add, [fld(this, f_jToolBar1), sf('JcBorderLayout', 'NORTH')])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(fld(this, f_mainJPanel), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(fld(this, f_jTabbedPane), jm_setMinimumSize, [new('JcDimension', [550, 400])])),
        do(send(fld(this, f_jTabbedPane), jm_addChangeListener, [anon(8, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_8', 'JcChangeListener', [], [m(jm_stateChanged, [l_evt], [nop,
                do(send(this, jm_jTabbedPaneStateChanged, [l_evt]))])], [])])),
        do(send(fld(this, f_mainJPanel), jm_add, [fld(this, f_jTabbedPane)])),
        do(send(fld(this, f_jPanel1), jm_add, [fld(this, f_mainJPanel)])),
        do(send(send(this, jm_getContentPane, []), jm_add, [fld(this, f_jPanel1), sf('JcBorderLayout', 'CENTER')])),
        do(send(fld(this, f_statusJPanel), jm_setLayout, [new('JcGridLayout', [1, 0])])),
        do(send(sf('JcMyFrame', 'statusJLabel'), jm_setText, ["Status Bar"])),
        do(send(fld(this, f_statusJPanel), jm_add, [sf('JcMyFrame', 'statusJLabel')])),
        do(send(send(this, jm_getContentPane, []), jm_add, [fld(this, f_statusJPanel), sf('JcBorderLayout', 'SOUTH')])),
        do(send(fld(this, f_fileJMenu), jm_setText, ["File"])),
        do(send(fld(this, f_fileJMenu), jm_addActionListener, [anon(9, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_9', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_fileJMenuActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_newJMenuItem), jm_setText, ["New"])),
        do(send(fld(this, f_newJMenuItem), jm_addActionListener, [anon(10, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_10', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_newJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_fileJMenu), jm_add, [fld(this, f_newJMenuItem)])),
        do(send(fld(this, f_openJMenuItem), jm_setText, ["Open"])),
        do(send(fld(this, f_openJMenuItem), jm_addActionListener, [anon(11, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_11', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_openJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_fileJMenu), jm_add, [fld(this, f_openJMenuItem)])),
        do(send(fld(this, f_saveJMenuItem), jm_setText, ["Save"])),
        do(send(fld(this, f_saveJMenuItem), jm_addMouseListener, [anon(12, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_12', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_saveJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_fileJMenu), jm_add, [fld(this, f_saveJMenuItem)])),
        do(send(fld(this, f_saveAsJMenuItem), jm_setText, ["SaveAs"])),
        do(send(fld(this, f_fileJMenu), jm_add, [fld(this, f_saveAsJMenuItem)])),
        do(send(fld(this, f_exportJMenuItem1), jm_setText, ["Export"])),
        do(send(fld(this, f_exportJMenuItem1), jm_addActionListener, [anon(13, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_13', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_exportJMenuItem1ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_fileJMenu), jm_add, [fld(this, f_exportJMenuItem1)])),
        do(send(fld(this, f_exitJMenuItem), jm_setText, ["Exit"])),
        do(send(fld(this, f_exitJMenuItem), jm_addActionListener, [anon(14, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_14', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_exitJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_fileJMenu), jm_add, [fld(this, f_exitJMenuItem)])),
        do(send(fld(this, f_menuJMenuBar), jm_add, [fld(this, f_fileJMenu)])),
        do(send(fld(this, f_viewJMenu), jm_setText, ["View"])),
        do(send(fld(this, f_zoomInJMenuItem), jm_setText, ["Zoom In"])),
        do(send(fld(this, f_zoomInJMenuItem), jm_addMouseListener, [anon(15, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_15', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_zoomInJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_viewJMenu), jm_add, [fld(this, f_zoomInJMenuItem)])),
        do(send(fld(this, f_zoomOutJMenuItem), jm_setText, ["Zoom Out"])),
        do(send(fld(this, f_zoomOutJMenuItem), jm_addMouseListener, [anon(16, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_16', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_zoomOutJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_viewJMenu), jm_add, [fld(this, f_zoomOutJMenuItem)])),
        do(send(fld(this, f_menuJMenuBar), jm_add, [fld(this, f_viewJMenu)])),
        do(send(fld(this, f_objectJMenu), jm_setText, ["Objects"])),
        do(send(fld(this, f_explodeAllJMenuItem), jm_setText, ["Explode All"])),
        do(send(fld(this, f_explodeAllJMenuItem), jm_addMouseListener, [anon(17, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_17', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_explodeAllJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_objectJMenu), jm_add, [fld(this, f_explodeAllJMenuItem)])),
        do(send(fld(this, f_menuJMenuBar), jm_add, [fld(this, f_objectJMenu)])),
        do(send(fld(this, f_frameJMenu), jm_setText, ["Frame"])),
        do(send(fld(this, f_frameJMenu), jm_addActionListener, [anon(18, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_18', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_frameJMenuActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_previousFrameJMenuItem), jm_setText, ["Previous"])),
        do(send(fld(this, f_frameJMenu), jm_add, [fld(this, f_previousFrameJMenuItem)])),
        do(send(fld(this, f_nextFrameJMenuItem), jm_setText, [fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)])),
        do(send(fld(this, f_frameJMenu), jm_add, [fld(this, f_nextFrameJMenuItem)])),
        do(send(fld(this, f_removeJMenuItem), jm_setText, ["Remove"])),
        do(send(fld(this, f_frameJMenu), jm_add, [fld(this, f_removeJMenuItem)])),
        do(send(fld(this, f_copyJMenuItem1), jm_setText, ["Copy"])),
        do(send(fld(this, f_frameJMenu), jm_add, [fld(this, f_copyJMenuItem1)])),
        do(send(fld(this, f_insertAfterJMenuItem), jm_setText, ["Ins After"])),
        do(send(fld(this, f_frameJMenu), jm_add, [fld(this, f_insertAfterJMenuItem)])),
        do(send(fld(this, f_insertBeforeJMenuItem), jm_setText, ["Ins Before"])),
        do(send(fld(this, f_frameJMenu), jm_add, [fld(this, f_insertBeforeJMenuItem)])),
        do(send(fld(this, f_menuJMenuBar), jm_add, [fld(this, f_frameJMenu)])),
        do(send(fld(this, f_generateJMenu), jm_setText, ["Generate"])),
        do(send(fld(this, f_centerJMenuItem), jm_setText, ["Center"])),
        do(send(fld(this, f_centerJMenuItem), jm_addActionListener, [anon(19, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_19', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_centerJMenuItemActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_centerJMenuItem)])),
        do(send(fld(this, f_autoDamageJMenuItem), jm_setText, ["Damage"])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_autoDamageJMenuItem)])),
        do(send(fld(this, f_autoExplodeJMenuItem), jm_setText, ["Explode"])),
        do(send(fld(this, f_autoExplodeJMenuItem), jm_addMouseListener, [anon(20, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_20', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_autoExplodeJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_autoExplodeJMenuItem)])),
        do(send(fld(this, f_autoGrowJMenuItem), jm_setText, ["Grow"])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_autoGrowJMenuItem)])),
        do(send(fld(this, f_jMenuItem1), jm_setText, ["Mirror"])),
        do(send(fld(this, f_jMenuItem1), jm_addActionListener, [anon(21, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_21', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jMenuItem1ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_jMenuItem1)])),
        do(send(fld(this, f_autoRotateGenerationJMenuItem), jm_setText, ["Rotate"])),
        do(send(fld(this, f_autoRotateGenerationJMenuItem), jm_addMouseListener, [anon(22, 'JcAnon_org_allbinary_graphics_j2me_MyFrame_22', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_autoRotateGenerationJMenuItemMousePressed, [l_evt]))])], [])])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_autoRotateGenerationJMenuItem)])),
        do(send(fld(this, f_autoSheildMenuItem), jm_setText, ["Shield"])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_autoSheildMenuItem)])),
        do(send(fld(this, f_autoShrinkJMenuItem), jm_setText, ["Shrink"])),
        do(send(fld(this, f_generateJMenu), jm_add, [fld(this, f_autoShrinkJMenuItem)])),
        do(send(fld(this, f_menuJMenuBar), jm_add, [fld(this, f_generateJMenu)])),
        do(send(fld(this, f_jMenu1), jm_setText, ["Help"])),
        do(send(fld(this, f_menuJMenuBar), jm_add, [fld(this, f_jMenu1)])),
        do(send(this, jm_setJMenuBar, [fld(this, f_menuJMenuBar)])),
        do(send(this, jm_pack, []))]).

    
jmethod('JcMyFrame', i, jm_explodeAllJMenuItemMousePressed, [l_evt],
    [nop,
        try([
            do(scall('JcMyCanvasEventService', jm_fire, [new('JcMyCanvasEvent', [new('JcMyCanvasEventSource', [sf('JcMyCanvasEventService', 'EXPLODE'), null])])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "explodeAllJMenuItemMousePressed", l_e]))])], none)]).

    
jmethod('JcMyFrame', i, jm_autoExplodeJMenuItemMousePressed, [l_evt],
    [nop,
        try([
            do(scall('JcMyCanvasEventService', jm_fire, [new('JcMyCanvasEvent', [new('JcMyCanvasEventSource', [sf('JcMyCanvasEventService', 'AUTOEXPLODE'), null])])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "autoExplodeJMenuItemMousePressed", l_e]))])], none)]).

    
jmethod('JcMyFrame', i, jm_stopJjButtonMousePressed, [l_evt],
    [nop,
        do(send(send(this, jm_getSelectedWorkArea, []), jm_stop, []))]).

    
jmethod('JcMyFrame', i, jm_playJButtonMousePressed, [l_evt],
    [nop,
        do(send(send(this, jm_getSelectedWorkArea, []), jm_play, []))]).

    
jmethod('JcMyFrame', i, jm_autoRotateGenerationJMenuItemMousePressed, [l_evt],
    [nop,
        do(send(fld(this, f_rotateJDialog), jm_setVisible, [true]))]).

    
jmethod('JcMyFrame', i, jm_zoomOutJMenuItemMousePressed, [l_evt],
    [nop,
        do(send(send(this, jm_getSelectedWorkArea, []), jm_changeZoom, [neg(i, 1)]))]).

    
jmethod('JcMyFrame', i, jm_zoomInJMenuItemMousePressed, [l_evt],
    [nop,
        do(send(send(this, jm_getSelectedWorkArea, []), jm_changeZoom, [1]))]).

    
jmethod('JcMyFrame', i, jm_openJMenuItemActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_openGraphics, []))]).

    
jmethod('JcMyFrame', i, jm_exportJMenuItem1ActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_export, []))]).

    
jmethod('JcMyFrame', i, jm_saveJMenuItemMousePressed, [l_evt],
    [nop,
        do(send(this, jm_save, []))]).

    
jmethod('JcMyFrame', i, jm_jTabbedPaneStateChanged, [l_evt],
    [nop,
        do(send(this, jm_updateSelectedWorkArea, []))]).

    
jmethod('JcMyFrame', i, jm_frameJMenuActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcMyFrame', i, jm_exitJMenuItemActionPerformed, [l_evt],
    [nop,
        do(scall('JcSystem', jm_exit, [0]))]).

    
jmethod('JcMyFrame', i, jm_newJMenuItemActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_newGraphics, []))]).

    
jmethod('JcMyFrame', i, jm_fileJMenuActionPerformed, [l_evt],
    [nop]).

    
jmethod('JcMyFrame', i, jm_exitForm, [l_evt],
    [nop,
        do(scall('JcSystem', jm_exit, [0]))]).

    
jmethod('JcMyFrame', i, jm_openJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_openGraphics, []))]).

    
jmethod('JcMyFrame', i, jm_jButton2ActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_newGraphics, []))]).

    
jmethod('JcMyFrame', i, jm_centerJMenuItemActionPerformed, [l_evt],
    [nop,
        try([
            do(scall('JcMyCanvasEventService', jm_fire, [new('JcMyCanvasEvent', [new('JcMyCanvasEventSource', [sf('JcMyCanvasEventService', 'CENTER'), null])])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "centerJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcMyFrame', i, jm_saveJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_save, []))]).

    
jmethod('JcMyFrame', i, jm_jButton1ActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_export, []))]).

    
jmethod('JcMyFrame', i, jm_jMenuItem1ActionPerformed, [l_evt],
    [nop,
        try([
            do(send(send(this, jm_getSelectedWorkArea, []), jm_autoMirror, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "centerJMenuItemActionPerformed", l_e]))])], none)]).

    
jmethod('JcMyFrame', i, jm_onFiles, [l_files],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Reading: "), str(l_files)), this, "onFiles"])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_files)), [do(pre(l_index, i, 1))], [
                local(l_document, send(scall('JcDomHelper', jm_getInstance, []), jm_createDocument, [idx(l_files, l_index)])),
                local(l_workAreaJPanel, new('JcWorkAreaJPanel', [new('JcWorkAreaDom', [l_document]), send(this, jm_getSize, [])])),
                do(send(l_workAreaJPanel, jm_setLayout, [new('JcGridLayout', [1, 1])])),
                do(send(this, jm_add, [l_workAreaJPanel]))]),
            do(send(fld(this, f_fileJDialog), jm_setVisible, [false]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onFiles", l_e]))])], none)]).

    
jmethod('JcMyFrame', i, jm_newGraphics, [],
    [nop,
        try([
            local(l_newName, cat(str("graphic"), str(sf('JcMyFrame', 'numberOfWorkAreas')))),
            local(l_dim, send(this, jm_getSize, [])),
            local(l_newDialog, new('JcNewWorkAreaJDialog', [this, false, l_dim, l_newName]))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'MENUEVENT')]), [
                do(send(fld(this, f_guiLog), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "newJMenuItemActionPerformed", l_e]))], [])])], none)]).

    
jmethod('JcMyFrame', i, jm_openGraphics, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "openImageJMenuItemActionPerformed"])),
            do(send(fld(this, f_fileJDialog), jm_setVisible, [true]))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'MENUEVENT')]), [
                do(send(fld(this, f_guiLog), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "open", l_e]))], [])])], none)]).

    
jmethod('JcMyFrame', i, jm_export, [],
    [nop,
        try([
            local(l_workAreaJPanel, send(fld(this, f_jTabbedPane), jm_getSelectedComponent, [])),
            local(l_file, new('JcFile', [cat(str(cat(str(cat(str(sf('JcMyFrame', 'SAVE_PATH')), str("/"))), str(send(l_workAreaJPanel, jm_getName, [])))), str(fld(this, f_JAVAEXTENSION)))])),
            local(l_document, send(l_workAreaJPanel, jm_toDocument, [])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Export: "), str(send(scall('JcDomHelper', jm_getInstance, []), jm_toString, [l_document]))), this, "exportJMenuItem1ActionPerformed"])),
            do(send(fld(this, f_xslHelper), jm_export, [l_file, cat(str(cat(str(sf('JcMyFrame', 'TEMPLATE_EXPORT_PATH')), str("/"))), str(fld(this, f_JAVA_TEMPLATE))), l_document]))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'MENUEVENT')]), [
                do(send(fld(this, f_guiLog), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "export", l_e]))], [])])], none)]).

    
jmethod('JcMyFrame', i, jm_save, [],
    [nop,
        try([
            local(l_workAreaJPanel, send(fld(this, f_jTabbedPane), jm_getSelectedComponent, [])),
            do(send(scall('JcDomHelper', jm_getInstance, []), jm_save, [new('JcFile', [cat(str(cat(str(cat(str(sf('JcMyFrame', 'SAVE_PATH')), str("/"))), str(send(l_workAreaJPanel, jm_getName, [])))), str(fld(this, f_SAVEEXTENSION)))]), send(l_workAreaJPanel, jm_toDocument, [])]))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'MENUEVENT')]), [
                do(send(fld(this, f_guiLog), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_SAVE), l_e]))], [])])], none)]).

    
jmethod('JcMyFrame', i, jm_onHashMap, [l_hashMap],
    [nop,
        local(l_angleIncrementInteger, send(l_hashMap, jm_get, [0])),
        local(l_totalRotationInteger, send(l_hashMap, jm_get, [1])),
        do(send(send(this, jm_getSelectedWorkArea, []), jm_autoRotate, [send(l_angleIncrementInteger, jm_intValue, []), send(l_totalRotationInteger, jm_intValue, [])]))]).

    
jmethod('JcMyFrame', i, jm_getSelectedWorkArea, [],
    [nop,
        ret(send(fld(this, f_jTabbedPane), jm_getSelectedComponent, []))]).

    
jmethod('JcMyFrame', i, jm_updateSelectedWorkArea, [],
    [nop,
        local(l_numberOfTabs, send(fld(this, f_jTabbedPane), jm_getTabCount, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfTabs), [do(pre(l_index, i, 1))], [
            local(l_workAreaJPanel, send(fld(this, f_jTabbedPane), jm_getComponentAt, [l_index])),
            do(send(l_workAreaJPanel, jm_deselect, []))]),
        local(l_workAreaJPanel, send(fld(this, f_jTabbedPane), jm_getSelectedComponent, [])),
        if(ne(l_workAreaJPanel, null), [
            do(send(l_workAreaJPanel, jm_select, []))], [])]).

    
jmethod('JcMyFrame', i, jm_add, [l_newCanvasInterface],
    [nop,
        try([
            do(pre(sf('JcMyFrame', 'numberOfWorkAreas'), i, 1)),
            if(eq(sf('JcMyFrame', 'numberOfWorkAreas'), sf('JcMyFrame', 'MAXWORKAREAS')), [
                throw(new('JcException', []))], []),
            do(send(fld(this, f_jTabbedPane), jm_addTab, [send(l_newCanvasInterface, jm_getName, []), l_newCanvasInterface])),
            do(send(fld(this, f_jTabbedPane), jm_setSelectedComponent, [l_newCanvasInterface])),
            local(l_animationThread, new('JcThread', [l_newCanvasInterface])),
            do(send(l_animationThread, jm_start, [])),
            do(send(this, jm_updateSelectedWorkArea, []))], [c(['JcException'], l_e, [
            if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'GRAPHICSCREATION')]), [
                do(send(fld(this, f_guiLog), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "addNewCanvas", l_e]))], [])])], none)]).

    
jmethod('JcMyFrame', i, jm_keyPressed, [l_keyEvent],
    [nop,
        do(send(send(this, jm_getSelectedWorkArea, []), jm_keyPressed, [l_keyEvent]))]).

    
jmethod('JcMyFrame', i, jm_keyReleased, [l_keyEvent],
    [nop]).

    
jmethod('JcMyFrame', i, jm_keyTyped, [l_keyEvent],
    [nop]).

    
jmethod('JcMyFrame', s, jm_main, [l_args],
    [nop,
        try([
            do(scall('JcAngleFactory', jm_getInstance, [])),
            do(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_init, [])),
            do(send(new('JcMyFrame', []), jm_show, []))], [c(['JcException'], l_e, [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(scall('JcCommonStrings', jm_getInstance, []), f_EXCEPTION), null, "main", l_e]))])], none)]).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_1', 'JcWindowAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_6', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_7', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_8', 'JcChangeListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_9', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_10', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_11', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_12', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_13', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_14', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_15', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_16', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_17', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_18', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_19', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_20', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_21', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_MyFrame_22', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me', anonymous).

