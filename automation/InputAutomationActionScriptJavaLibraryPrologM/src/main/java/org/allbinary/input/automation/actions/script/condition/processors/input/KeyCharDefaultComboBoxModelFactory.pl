% Generated Code Do Not Modify

jclass('JcKeyCharDefaultComboBoxModelFactory', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcKeyCharDefaultComboBoxModelFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcKeyCharDefaultComboBoxModelFactory', s, jnew, [],
    [ret(alloc('JcKeyCharDefaultComboBoxModelFactory', jinit_JcKeyCharDefaultComboBoxModelFactory, [], false))]).

jmethod('JcKeyCharDefaultComboBoxModelFactory', i, jinit_JcKeyCharDefaultComboBoxModelFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcKeyCharDefaultComboBoxModelFactory', s, jm_getInstance, [],
    [nop,
        local(l_defaultComboBoxModel, new('JcDefaultComboBoxModel', [])),
        local(l_keyArray, scall('JcKeySingletonFactory', jm_getArray, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_keyArray)), [do(pre(l_index, i, 1))], [
            local(l_nextKey, idx(l_keyArray, l_index)),
            local(l_keyStroke, scall('JcKeyStroke', jm_getKeyStroke, [send(l_nextKey, jm_intValue, []), 0])),
            local(l_keyChar, scall('JcKeyStrokeMap', jm_getChar, [l_keyStroke])),
            do(send(l_defaultComboBoxModel, jm_addElement, [chs(l_keyChar)]))]),
        ret(l_defaultComboBoxModel)]).

