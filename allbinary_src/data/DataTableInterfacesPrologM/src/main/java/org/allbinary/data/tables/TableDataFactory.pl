% Generated Code Do Not Modify

jclass('JcTableDataFactory', 'JObject', [], [f_INTEGER_MAX_VALUE_STRING = null, f_ZERO_STRING = null], ['instance' = null], 'org.allbinary.data.tables', class).

jmethod('JcTableDataFactory', s, jclinit, [],
    [nop,
        set(sf('JcTableDataFactory', 'instance'), new('JcTableDataFactory', []))]).

jmethod('JcTableDataFactory', s, jnew, [],
    [ret(alloc('JcTableDataFactory', jinit_JcTableDataFactory, [], false))]).

jmethod('JcTableDataFactory', i, jinit_JcTableDataFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_INTEGER_MAX_VALUE_STRING), str(sf('JcInteger', 'MAX_VALUE'))),
        set(fld(this, f_ZERO_STRING), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO))]).

    
jmethod('JcTableDataFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTableDataFactory', 'instance'))]).

