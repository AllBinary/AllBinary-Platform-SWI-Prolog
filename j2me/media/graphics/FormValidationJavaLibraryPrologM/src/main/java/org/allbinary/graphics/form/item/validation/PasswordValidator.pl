% Generated Code Do Not Modify

jclass('JcPasswordValidator', 'JcTextFieldItemValidator', [], [], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcPasswordValidator', s, jclinit, [],
    [nop,
        do(scall('JcTextFieldItemValidator', jclinit, []))]).

    
jmethod('JcPasswordValidator', s, jnew, [l_textFieldItem, l_min, l_max, l_allowOnEmpty],
    [ret(alloc('JcPasswordValidator', jinit_JcPasswordValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty], false))]).

jmethod('JcPasswordValidator', i, jinit_JcPasswordValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty],
    [nop,
        do(nv(this, 'JcTextFieldItemValidator', jinit_JcTextFieldItemValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty]))]).

