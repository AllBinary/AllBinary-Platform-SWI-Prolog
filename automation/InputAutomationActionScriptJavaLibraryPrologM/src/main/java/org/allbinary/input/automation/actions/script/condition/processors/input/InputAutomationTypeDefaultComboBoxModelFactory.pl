% Generated Code Do Not Modify

jclass('JcInputAutomationTypeDefaultComboBoxModelFactory', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcInputAutomationTypeDefaultComboBoxModelFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationTypeDefaultComboBoxModelFactory', s, jnew, [],
    [ret(alloc('JcInputAutomationTypeDefaultComboBoxModelFactory', jinit_JcInputAutomationTypeDefaultComboBoxModelFactory, [], false))]).

jmethod('JcInputAutomationTypeDefaultComboBoxModelFactory', i, jinit_JcInputAutomationTypeDefaultComboBoxModelFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInputAutomationTypeDefaultComboBoxModelFactory', s, jm_getInstance, [],
    [nop,
        local(l_defaultComboBoxModel, new('JcDefaultComboBoxModel', [])),
        local(l_set, send(send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, []), jm_keySet, [])),
        local(l_nameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_nameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_defaultComboBoxModel, jm_addElement, [idx(l_nameArray, l_index)]))]),
        ret(l_defaultComboBoxModel)]).

