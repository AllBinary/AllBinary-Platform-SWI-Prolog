% Generated Code Do Not Modify

jclass('JcToolJPanel', 'JcJPanel', [], [f_arcJButton = null, f_charJButton = null, f_colorJList = null, f_colorJPanel = null, f_dottedArcJButton = null, f_dottedFillArcJButton = null, f_dottedFillRectJButton = null, f_dottedFillRountRectJButton = null, f_dottedLineJButton = null, f_dottedRectButton = null, f_fillArcJButton = null, f_fillRectJButton = null, f_fillRoundRectJButton = null, f_imageJButton = null, f_lineJButton = null, f_rectJButton = null, f_roundRectJButton = null, f_stringJButton = null], [], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcToolJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcToolJPanel', s, jnew, [],
    [ret(alloc('JcToolJPanel', jinit_JcToolJPanel, [], false))]).

jmethod('JcToolJPanel', i, jinit_JcToolJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcToolJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_lineJButton), new('JcJButton', [])),
        set(fld(this, f_rectJButton), new('JcJButton', [])),
        set(fld(this, f_arcJButton), new('JcJButton', [])),
        set(fld(this, f_stringJButton), new('JcJButton', [])),
        set(fld(this, f_charJButton), new('JcJButton', [])),
        set(fld(this, f_roundRectJButton), new('JcJButton', [])),
        set(fld(this, f_imageJButton), new('JcJButton', [])),
        set(fld(this, f_fillArcJButton), new('JcJButton', [])),
        set(fld(this, f_fillRectJButton), new('JcJButton', [])),
        set(fld(this, f_fillRoundRectJButton), new('JcJButton', [])),
        set(fld(this, f_dottedLineJButton), new('JcJButton', [])),
        set(fld(this, f_dottedRectButton), new('JcJButton', [])),
        set(fld(this, f_dottedArcJButton), new('JcJButton', [])),
        set(fld(this, f_dottedFillRectJButton), new('JcJButton', [])),
        set(fld(this, f_dottedFillArcJButton), new('JcJButton', [])),
        set(fld(this, f_dottedFillRountRectJButton), new('JcJButton', [])),
        set(fld(this, f_colorJPanel), new('JcJPanel', [])),
        set(fld(this, f_colorJList), new('JcJList', [])),
        do(send(this, jm_setLayout, [new('JcGridLayout', [17, 1])])),
        do(send(fld(this, f_lineJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_lineJButton), jm_setText, [scall('JcLinesGraphicItem', jm_getStaticName, [])])),
        do(send(fld(this, f_lineJButton), jm_addMouseListener, [anon(1, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_1', 'JcMouseAdapter', [], [m(jm_mouseClicked, [l_evt], [nop,
                do(send(this, jm_lineJButtonMouseClicked, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_lineJButton)])),
        do(send(fld(this, f_rectJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_rectJButton), jm_setText, ["Rect"])),
        do(send(fld(this, f_rectJButton), jm_addMouseListener, [anon(2, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_2', 'JcMouseAdapter', [], [m(jm_mouseClicked, [l_evt], [nop,
                do(send(this, jm_rectJButtonMouseClicked, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_rectJButton)])),
        do(send(fld(this, f_arcJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_arcJButton), jm_setText, ["Arc"])),
        do(send(fld(this, f_arcJButton), jm_addMouseListener, [anon(3, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_3', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_arcJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_arcJButton)])),
        do(send(fld(this, f_stringJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_stringJButton), jm_setText, ["String"])),
        do(send(fld(this, f_stringJButton), jm_addMouseListener, [anon(4, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_4', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_stringJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_stringJButton)])),
        do(send(fld(this, f_charJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_charJButton), jm_setText, ["Char"])),
        do(send(fld(this, f_charJButton), jm_addMouseListener, [anon(5, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_5', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_charJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_charJButton)])),
        do(send(fld(this, f_roundRectJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_roundRectJButton), jm_setText, ["Round Rect"])),
        do(send(fld(this, f_roundRectJButton), jm_addMouseListener, [anon(6, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_6', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_roundRectJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_roundRectJButton)])),
        do(send(fld(this, f_imageJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_imageJButton), jm_setText, ["Image"])),
        do(send(fld(this, f_imageJButton), jm_addMouseListener, [anon(7, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_7', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_imageJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_imageJButton)])),
        do(send(fld(this, f_fillArcJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_fillArcJButton), jm_setText, ["Fill Arc"])),
        do(send(fld(this, f_fillArcJButton), jm_addMouseListener, [anon(8, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_8', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_fillArcJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_fillArcJButton)])),
        do(send(fld(this, f_fillRectJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_fillRectJButton), jm_setText, ["Fill Rect"])),
        do(send(fld(this, f_fillRectJButton), jm_addMouseListener, [anon(9, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_9', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_fillRectJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_fillRectJButton)])),
        do(send(fld(this, f_fillRoundRectJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_fillRoundRectJButton), jm_setText, ["Fill Rnd Rect"])),
        do(send(fld(this, f_fillRoundRectJButton), jm_addMouseListener, [anon(10, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_10', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_fillRoundRectJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_fillRoundRectJButton)])),
        do(send(fld(this, f_dottedLineJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_dottedLineJButton), jm_setText, ["Dot Line"])),
        do(send(fld(this, f_dottedLineJButton), jm_addMouseListener, [anon(11, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_11', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_dottedLineJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_dottedLineJButton)])),
        do(send(fld(this, f_dottedRectButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_dottedRectButton), jm_setText, ["Dot Rect"])),
        do(send(fld(this, f_dottedRectButton), jm_addMouseListener, [anon(12, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_12', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_dottedRectButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_dottedRectButton)])),
        do(send(fld(this, f_dottedArcJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_dottedArcJButton), jm_setText, ["Dot Arc"])),
        do(send(fld(this, f_dottedArcJButton), jm_addMouseListener, [anon(13, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_13', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_dottedArcJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_dottedArcJButton)])),
        do(send(fld(this, f_dottedFillRectJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_dottedFillRectJButton), jm_setText, ["Dot Fill Rect"])),
        do(send(fld(this, f_dottedFillRectJButton), jm_addMouseListener, [anon(14, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_14', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_dottedFillRectJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_dottedFillRectJButton)])),
        do(send(fld(this, f_dottedFillArcJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_dottedFillArcJButton), jm_setText, ["Dot Fill Arc"])),
        do(send(fld(this, f_dottedFillArcJButton), jm_addMouseListener, [anon(15, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_15', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_dottedFillArcJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_dottedFillArcJButton)])),
        do(send(fld(this, f_dottedFillRountRectJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_dottedFillRountRectJButton), jm_setText, ["Dot Fill Rnd Rect"])),
        do(send(fld(this, f_dottedFillRountRectJButton), jm_addMouseListener, [anon(16, 'JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_16', 'JcMouseAdapter', [], [m(jm_mousePressed, [l_evt], [nop,
                do(send(this, jm_dottedFillRountRectJButtonMousePressed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_dottedFillRountRectJButton)])),
        do(send(fld(this, f_colorJPanel), jm_setLayout, [new('JcGridLayout', [1, 1])])),
        do(send(fld(this, f_colorJPanel), jm_add, [fld(this, f_colorJList)])),
        do(send(this, jm_add, [fld(this, f_colorJPanel)]))]).

    
jmethod('JcToolJPanel', i, jm_dottedFillRountRectJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_dottedFillRountRectJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_dottedFillArcJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_dottedFillArcJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_dottedFillRectJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_dottedFillRectJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_dottedArcJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_dottedArcJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_dottedRectButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_dottedRectButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_dottedLineJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_dottedLineJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_fillRoundRectJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_fillRoundRectJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_fillRectJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_fillRectJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_fillArcJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_fillArcJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_imageJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_imageJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_roundRectJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_roundRectJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_charJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_charJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_stringJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_stringJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_arcJButtonMousePressed, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_arcJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_rectJButtonMouseClicked, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_rectJButton), jm_getText, [])]))]).

    
jmethod('JcToolJPanel', i, jm_lineJButtonMouseClicked, [l_evt],
    [nop,
        do(send(scall('JcToolFactory', jm_getInstance, []), jm_setSelectedTool, [send(fld(this, f_lineJButton), jm_getText, [])]))]).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_1', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_2', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_3', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_4', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_5', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_6', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_7', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_8', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_9', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_10', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_11', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_12', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_13', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_14', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_15', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_workarea_tools_ToolJPanel_16', 'JcMouseAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.workarea.tools', anonymous).

