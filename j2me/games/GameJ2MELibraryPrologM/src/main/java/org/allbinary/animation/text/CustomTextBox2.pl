% Generated Code Do Not Modify

jclass('JcCustomTextBox2', 'JcCustomTextBox', [], [], [], 'org.allbinary.animation.text', class).

jmethod('JcCustomTextBox2', s, jclinit, [],
    [nop,
        do(scall('JcCustomTextBox', jclinit, []))]).

    
jmethod('JcCustomTextBox2', s, jnew, [l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcCustomTextBox2', jinit_JcCustomTextBox2, [l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcCustomTextBox2', i, jinit_JcCustomTextBox2, [l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCustomTextBox', jinit_JcCustomTextBox, [l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor])),
        do(send(send(this, jm_getTextFieldItem, []), jm_setFocus, [true]))]).

