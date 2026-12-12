% Generated Code Do Not Modify

jclass('JcPropertiesJPanel', 'JcJPanel', [], [f_rotateJButton = null, f_copyVerticalJButton = null, f_leftJButton = null, f_rotateJPanel = null, f_angleJTextField = null, f_workAreaPropertiesJPanel = null, f_modifierJPanel = null, f_upJButton = null, f_jPanel8 = null, f_downJButton = null, f_jPanel7 = null, f_rightJButton = null, f_copyHorizontalJButton = null], [], 'org.allbinary.graphics.j2me.workarea.properties', class).

jmethod('JcPropertiesJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcPropertiesJPanel', s, jnew, [],
    [ret(alloc('JcPropertiesJPanel', jinit_JcPropertiesJPanel, [], false))]).

jmethod('JcPropertiesJPanel', i, jinit_JcPropertiesJPanel, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcPropertiesJPanel', i, jm_set, [l_panel],
    [nop,
        do(send(fld(this, f_workAreaPropertiesJPanel), jm_add, [l_panel])),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcPropertiesJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_workAreaPropertiesJPanel), new('JcJPanel', [])),
        set(fld(this, f_modifierJPanel), new('JcJPanel', [])),
        set(fld(this, f_copyVerticalJButton), new('JcJButton', [])),
        set(fld(this, f_copyHorizontalJButton), new('JcJButton', [])),
        set(fld(this, f_rotateJPanel), new('JcJPanel', [])),
        set(fld(this, f_rotateJButton), new('JcJButton', [])),
        set(fld(this, f_angleJTextField), new('JcJTextField', [])),
        set(fld(this, f_jPanel7), new('JcJPanel', [])),
        set(fld(this, f_upJButton), new('JcJButton', [])),
        set(fld(this, f_downJButton), new('JcJButton', [])),
        set(fld(this, f_jPanel8), new('JcJPanel', [])),
        set(fld(this, f_leftJButton), new('JcJButton', [])),
        set(fld(this, f_rightJButton), new('JcJButton', [])),
        do(send(this, jm_setLayout, [new('JcGridLayout', [2, 1])])),
        do(send(fld(this, f_workAreaPropertiesJPanel), jm_setLayout, [new('JcGridLayout', [])])),
        do(send(this, jm_add, [fld(this, f_workAreaPropertiesJPanel)])),
        do(send(fld(this, f_modifierJPanel), jm_setLayout, [new('JcGridLayout', [6, 0])])),
        do(send(fld(this, f_copyVerticalJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_copyVerticalJButton), jm_setText, ["Copy Vertical"])),
        do(send(fld(this, f_modifierJPanel), jm_add, [fld(this, f_copyVerticalJButton)])),
        do(send(fld(this, f_copyHorizontalJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_copyHorizontalJButton), jm_setText, ["Copy Horizontal"])),
        do(send(fld(this, f_modifierJPanel), jm_add, [fld(this, f_copyHorizontalJButton)])),
        do(send(fld(this, f_rotateJPanel), jm_setLayout, [new('JcGridLayout', [1, 2])])),
        do(send(fld(this, f_rotateJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_rotateJButton), jm_setText, ["Rotate"])),
        do(send(fld(this, f_rotateJPanel), jm_add, [fld(this, f_rotateJButton)])),
        do(send(fld(this, f_angleJTextField), jm_setText, ["Angle"])),
        do(send(fld(this, f_rotateJPanel), jm_add, [fld(this, f_angleJTextField)])),
        do(send(fld(this, f_modifierJPanel), jm_add, [fld(this, f_rotateJPanel)])),
        do(send(fld(this, f_jPanel7), jm_setLayout, [new('JcGridLayout', [1, 2])])),
        do(send(fld(this, f_upJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_upJButton), jm_setText, ["Up"])),
        do(send(fld(this, f_jPanel7), jm_add, [fld(this, f_upJButton)])),
        do(send(fld(this, f_downJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_downJButton), jm_setText, ["Down"])),
        do(send(fld(this, f_jPanel7), jm_add, [fld(this, f_downJButton)])),
        do(send(fld(this, f_modifierJPanel), jm_add, [fld(this, f_jPanel7)])),
        do(send(fld(this, f_jPanel8), jm_setLayout, [new('JcGridLayout', [1, 2])])),
        do(send(fld(this, f_leftJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_leftJButton), jm_setText, ["Left"])),
        do(send(fld(this, f_jPanel8), jm_add, [fld(this, f_leftJButton)])),
        do(send(fld(this, f_rightJButton), jm_setFont, [new('JcFont', ["Dialog", 0, 10])])),
        do(send(fld(this, f_rightJButton), jm_setText, ["Right"])),
        do(send(fld(this, f_jPanel8), jm_add, [fld(this, f_rightJButton)])),
        do(send(fld(this, f_modifierJPanel), jm_add, [fld(this, f_jPanel8)])),
        do(send(this, jm_add, [fld(this, f_modifierJPanel)]))]).

