% Generated Code Do Not Modify

jclass('JcTable', 'JObject', ['JcTableInterface'], [f_commonStrings = null], [], 'admin.taghelpers', class).

jmethod('JcTable', s, jclinit, [],
    [nop]).

jmethod('JcTable', s, jnew, [],
    [ret(alloc('JcTable', jinit_JcTable, [], false))]).

jmethod('JcTable', i, jinit_JcTable, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcTable', i, jm_drop, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTable', i, jm_create, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTable', i, jm_restore, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTable', i, jm_backup, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTable', i, jm_insert, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTable', i, jm_delete, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTable', i, jm_update, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

