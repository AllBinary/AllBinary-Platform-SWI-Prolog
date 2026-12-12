% Generated Code Do Not Modify

jclass('JcKeyNameDefaultComboBoxModelFactory', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcKeyNameDefaultComboBoxModelFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcKeyNameDefaultComboBoxModelFactory', s, jnew, [],
    [ret(alloc('JcKeyNameDefaultComboBoxModelFactory', jinit_JcKeyNameDefaultComboBoxModelFactory, [], false))]).

jmethod('JcKeyNameDefaultComboBoxModelFactory', i, jinit_JcKeyNameDefaultComboBoxModelFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcKeyNameDefaultComboBoxModelFactory', s, jm_getInstance, [],
    [nop,
        local(l_defaultComboBoxModel, new('JcDefaultComboBoxModel', [])),
        local(l_keyArray, scall('JcKeySingletonFactory', jm_getArray, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_keyArray)), [do(pre(l_index, i, 1))], [
            local(l_keyAsString, scall('JcKeyEvent', jm_getKeyText, [idx(l_keyArray, l_index)])),
            do(send(l_defaultComboBoxModel, jm_addElement, [l_keyAsString]))]),
        ret(l_defaultComboBoxModel)]).

