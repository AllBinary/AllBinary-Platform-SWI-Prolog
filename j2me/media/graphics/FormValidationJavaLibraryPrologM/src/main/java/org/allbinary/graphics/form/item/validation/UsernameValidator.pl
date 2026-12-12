% Generated Code Do Not Modify

jclass('JcUsernameValidator', 'JcTextFieldItemValidator', [], [], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcUsernameValidator', s, jclinit, [],
    [nop,
        do(scall('JcTextFieldItemValidator', jclinit, []))]).

    
jmethod('JcUsernameValidator', s, jnew, [l_textFieldItem, l_min, l_max, l_allowOnEmpty],
    [ret(alloc('JcUsernameValidator', jinit_JcUsernameValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty], false))]).

jmethod('JcUsernameValidator', i, jinit_JcUsernameValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty],
    [nop,
        do(nv(this, 'JcTextFieldItemValidator', jinit_JcTextFieldItemValidator, [l_textFieldItem, l_min, l_max, l_allowOnEmpty]))]).

