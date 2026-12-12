% Generated Code Do Not Modify

jclass('JcGameConfigurationTextInput', 'JObject', [], [f_label = null, f_text = null], ['hashtable' = null, 'SIMULATOR_IP' = null, 'SIMULATOR_PORT' = null], 'org.allbinary.game.configuration', class).

jmethod('JcGameConfigurationTextInput', s, jclinit, [],
    [nop,
        set(sf('JcGameConfigurationTextInput', 'hashtable'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        set(sf('JcGameConfigurationTextInput', 'SIMULATOR_IP'), new('JcGameConfigurationTextInput', ["IP: ", "192.168.1.3"])),
        set(sf('JcGameConfigurationTextInput', 'SIMULATOR_PORT'), new('JcGameConfigurationTextInput', ["Port: ", "8010"]))]).

    
jmethod('JcGameConfigurationTextInput', s, jnew, [l_label, l_text],
    [ret(alloc('JcGameConfigurationTextInput', jinit_JcGameConfigurationTextInput, [l_label, l_text], false))]).

jmethod('JcGameConfigurationTextInput', i, jinit_JcGameConfigurationTextInput, [l_label, l_text],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_label), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_text), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        do(send(this, jm_setText, [l_text])),
        do(send(this, jm_setLabel, [l_label])),
        do(send(sf('JcGameConfigurationTextInput', 'hashtable'), jm_put, [send(this, jm_getLabel, []), this]))]).

    
jmethod('JcGameConfigurationTextInput', s, jm_update, [l_textField],
    [nop,
        local(l_anyType, send(l_textField, jm_getLabel, [])),
        local(l_gameConfigurationTextInput, send(sf('JcGameConfigurationTextInput', 'hashtable'), jm_get, [l_anyType])),
        do(send(l_gameConfigurationTextInput, jm_setText, [send(l_textField, jm_getString, [])]))]).

    
jmethod('JcGameConfigurationTextInput', i, jm_setText, [l_text],
    [nop,
        set(fld(this, f_text), l_text)]).

    
jmethod('JcGameConfigurationTextInput', i, jm_getText, [],
    [nop,
        ret(fld(this, f_text))]).

    
jmethod('JcGameConfigurationTextInput', i, jm_setLabel, [l_label],
    [nop,
        set(fld(this, f_label), l_label)]).

    
jmethod('JcGameConfigurationTextInput', i, jm_getLabel, [],
    [nop,
        ret(fld(this, f_label))]).

    
jmethod('JcGameConfigurationTextInput', s, jm_getHashtable, [],
    [nop,
        ret(sf('JcGameConfigurationTextInput', 'hashtable'))]).

