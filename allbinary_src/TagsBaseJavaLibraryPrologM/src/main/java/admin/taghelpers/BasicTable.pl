% Generated Code Do Not Modify

jclass('JcBasicTable', 'JObject', ['JcBasicTableInterface'], [f_commonStrings = null], [], 'admin.taghelpers', class).

jmethod('JcBasicTable', s, jclinit, [],
    [nop]).

jmethod('JcBasicTable', s, jnew, [],
    [ret(alloc('JcBasicTable', jinit_JcBasicTable, [], false))]).

jmethod('JcBasicTable', i, jinit_JcBasicTable, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcBasicTable', i, jm_drop, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcBasicTable', i, jm_create, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcBasicTable', i, jm_restore, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcBasicTable', i, jm_backup, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

