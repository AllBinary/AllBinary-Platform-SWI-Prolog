% Generated Code Do Not Modify

jclass('JcColorChooser', 'JcJPanel', [], [f_jColorChooser1 = null], [], 'org.allbinary.graphics.j2me.workarea.color', class).

jmethod('JcColorChooser', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcColorChooser', s, jnew, [],
    [ret(alloc('JcColorChooser', jinit_JcColorChooser, [], false))]).

jmethod('JcColorChooser', i, jinit_JcColorChooser, [],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        do(send(this, jm_initComponents, []))]).

    
jmethod('JcColorChooser', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_jColorChooser1), new('JcJColorChooser', [])),
        do(send(this, jm_setLayout, [new('JcBorderLayout', [])])),
        do(send(this, jm_add, [fld(this, f_jColorChooser1), sf('JcBorderLayout', 'CENTER')]))]).

