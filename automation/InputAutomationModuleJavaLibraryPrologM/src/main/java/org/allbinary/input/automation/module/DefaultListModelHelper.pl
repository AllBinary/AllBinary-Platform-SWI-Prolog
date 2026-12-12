% Generated Code Do Not Modify

jclass('JcDefaultListModelHelper', 'JObject', [], [f_defaultListModel = null, f_vector = null], [], 'org.allbinary.input.automation.module', class).

jmethod('JcDefaultListModelHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcDefaultListModelHelper', s, jnew, [],
    [ret(alloc('JcDefaultListModelHelper', jinit_JcDefaultListModelHelper, [], false))]).

jmethod('JcDefaultListModelHelper', i, jinit_JcDefaultListModelHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_vector), new('JcBasicArrayListD', [])),
        set(fld(this, f_defaultListModel), new('JcDefaultListModel', []))]).

    
jmethod('JcDefaultListModelHelper', i, jm_initDefaultModelList, [],
    [nop,
        set(fld(this, f_defaultListModel), new('JcDefaultListModel', [])),
        local(l_size, send(fld(this, f_vector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_moduleName, send(fld(this, f_vector), jm_get, [l_index])),
            do(send(fld(this, f_defaultListModel), jm_addElement, [l_moduleName]))])]).

    
jmethod('JcDefaultListModelHelper', i, jm_getListModel, [],
    [nop,
        ret(fld(this, f_defaultListModel))]).

    
jmethod('JcDefaultListModelHelper', i, jm_add, [l_string],
    [nop,
        do(send(fld(this, f_vector), jm_add, [l_string]))]).

    
jmethod('JcDefaultListModelHelper', i, jm_remove, [l_string],
    [nop,
        do(send(fld(this, f_vector), jm_remove, [l_string]))]).

