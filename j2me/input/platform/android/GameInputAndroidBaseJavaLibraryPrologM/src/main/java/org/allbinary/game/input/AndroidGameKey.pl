% Generated Code Do Not Modify

jclass('JcAndroidGameKey', 'JcInput', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcAndroidGameKey', s, jclinit, [],
    [nop,
        do(scall('JcInput', jclinit, []))]).

    
jmethod('JcAndroidGameKey', s, jnew, [l_keyCode, l_name],
    [ret(alloc('JcAndroidGameKey', jinit_JcAndroidGameKey, [l_keyCode, l_name], false))]).

jmethod('JcAndroidGameKey', i, jinit_JcAndroidGameKey, [l_keyCode, l_name],
    [nop,
        do(nv(this, 'JcInput', jinit_JcInput, [l_keyCode, l_name])),
        local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
        set(idx(fld(l_inputFactory, f_inputIntegerArray), send(this, jm_getId, [])), this)]).

    
jmethod('JcAndroidGameKey', i, jm_toString, [],
    [nop,
        ret(cat(str("AndroidGameKey: "), str(sup(this, 'JcInput', jm_toString, []))))]).

    
jmethod('JcAndroidGameKey', s, jm_getString, [l_keyCode],
    [nop,
        local(l_input, send(scall('JcInputFactory', jm_getInstance, []), jm_getInstanceById, [l_keyCode])),
        if(ne(l_input, null), [
            ret(send(l_input, jm_getName, []))], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

