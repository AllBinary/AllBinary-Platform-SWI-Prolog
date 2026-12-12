% Generated Code Do Not Modify

jclass('JcNewWorkAreaJDialog', 'JcJDialog', [], [f_parent = null, f_dimension = null, f_xSizeJTextField = null, f_ySizeJTextField = null, f_nameJTextField = null], [], 'org.allbinary.graphics.j2me.dialog', class).

jmethod('JcNewWorkAreaJDialog', s, jclinit, [],
    [nop,
        do(scall('JcJDialog', jclinit, []))]).

    
jmethod('JcNewWorkAreaJDialog', s, jnew, [l_parent, l_modal, l_dimension, l_newName],
    [ret(alloc('JcNewWorkAreaJDialog', jinit_JcNewWorkAreaJDialog, [l_parent, l_modal, l_dimension, l_newName], false))]).

jmethod('JcNewWorkAreaJDialog', i, jinit_JcNewWorkAreaJDialog, [l_parent, l_modal, l_dimension, l_newName],
    [nop,
        do(nv(this, 'JcJDialog', jinit_JcJDialog, [l_parent, l_modal])),
        try([
            do(send(this, jm_initComponents, [])),
            set(fld(this, f_parent), l_parent),
            set(fld(this, f_xSizeJTextField), new('JcJTextField', ["12"])),
            set(fld(this, f_ySizeJTextField), new('JcJTextField', ["12"])),
            set(fld(this, f_nameJTextField), new('JcJTextField', [l_newName])),
            set(fld(this, f_dimension), l_dimension),
            local(l_submitButton, new('JcJButton', ["Ok"])),
            do(send(l_submitButton, jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                    try([
                        do(send(this, jm_disposeNewDialog, []))], [c(['JcException'], l_e, [])], none)])], [])])),
            do(send(this, jm_setSize, [150, 100])),
            do(send(send(this, jm_getContentPane, []), jm_setLayout, [new('JcGridLayout', [5, 2])])),
            do(send(send(this, jm_getContentPane, []), jm_add, [new('JcJLabel', ["Please enter"])])),
            do(send(send(this, jm_getContentPane, []), jm_add, [new('JcJLabel', [" the size."])])),
            do(send(send(this, jm_getContentPane, []), jm_add, [new('JcJLabel', ["Name:"])])),
            do(send(send(this, jm_getContentPane, []), jm_add, [fld(this, f_nameJTextField)])),
            do(send(send(this, jm_getContentPane, []), jm_add, [new('JcJLabel', ["X: "])])),
            do(send(send(this, jm_getContentPane, []), jm_add, [fld(this, f_xSizeJTextField)])),
            do(send(send(this, jm_getContentPane, []), jm_add, [new('JcJLabel', ["Y: "])])),
            do(send(send(this, jm_getContentPane, []), jm_add, [fld(this, f_ySizeJTextField)])),
            do(send(send(this, jm_getContentPane, []), jm_add, [l_submitButton])),
            do(send(this, jm_show, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcNewWorkAreaJDialog', i, jm_disposeNewDialog, [],
    [nop,
        try([
            local(l_canvasWidth, send(fld(this, f_xSizeJTextField), jm_getText, [])),
            local(l_canvasHeight, send(fld(this, f_ySizeJTextField), jm_getText, [])),
            local(l_newName, send(fld(this, f_nameJTextField), jm_getText, [])),
            if(eq(l_newName, null), [
                throw(new('JcGraphicsException', ["No Name", this, "disposeNewDialog"]))], []),
            local(l_workAreaJPanel, new('JcWorkAreaJPanel', [l_newName, fld(this, f_dimension), send(l_canvasWidth, jm_intValue, []), send(l_canvasHeight, jm_intValue, [])])),
            do(send(l_workAreaJPanel, jm_setLayout, [new('JcGridLayout', [1, 1])])),
            do(send(fld(this, f_parent), jm_add, [l_workAreaJPanel])),
            do(send(this, jm_dispose, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcNewWorkAreaJDialog', i, jm_initComponents, [],
    [nop,
        do(send(this, jm_addWindowListener, [anon(2, 'JcAnon_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_2', 'JcWindowAdapter', [], [m(jm_windowClosing, [l_evt], [nop,
                do(send(this, jm_closeDialog, [l_evt]))])], [])])),
        do(send(this, jm_pack, []))]).

    
jmethod('JcNewWorkAreaJDialog', i, jm_closeDialog, [l_evt],
    [nop,
        do(send(this, jm_setVisible, [false])),
        do(send(this, jm_dispose, []))]).

    
jmethod('JcNewWorkAreaJDialog', s, jm_main, [l_args],
    [nop,
        try([
            do(send(new('JcNewWorkAreaJDialog', [new('JcMyFrame', []), true, new('JcDimension', [100, 100]), "testing"]), jm_show, []))], [c(['JcException'], l_e, [])], none)]).

jclass('JcAnon_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.graphics.j2me.dialog', anonymous).

jclass('JcAnon_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_2', 'JcWindowAdapter', [], [jcap = []], [], 'org.allbinary.graphics.j2me.dialog', anonymous).

