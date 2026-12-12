% Generated Code Do Not Modify

jclass('JcTagHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [f_commonStrings = null], [], 'admin.taghelpers', class).

jmethod('JcTagHelperFactory', s, jclinit, [],
    [nop]).

jmethod('JcTagHelperFactory', s, jnew, [],
    [ret(alloc('JcTagHelperFactory', jinit_JcTagHelperFactory, [], false))]).

jmethod('JcTagHelperFactory', i, jinit_JcTagHelperFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcTagHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        throw(new('JcRuntimeException', []))]).

