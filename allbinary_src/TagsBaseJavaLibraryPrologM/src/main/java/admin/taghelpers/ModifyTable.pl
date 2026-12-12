% Generated Code Do Not Modify

jclass('JcModifyTable', 'JObject', ['JcModifyTableInterface'], [f_commonStrings = null, f_tagStrings = null], [], 'admin.taghelpers', class).

jmethod('JcModifyTable', s, jclinit, [],
    [nop]).

jmethod('JcModifyTable', s, jnew, [],
    [ret(alloc('JcModifyTable', jinit_JcModifyTable, [], false))]).

jmethod('JcModifyTable', i, jinit_JcModifyTable, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_tagStrings), scall('JcTagStrings', jm_getInstance, []))]).

    
jmethod('JcModifyTable', i, jm_insert, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcModifyTable', i, jm_delete, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcModifyTable', i, jm_update, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

