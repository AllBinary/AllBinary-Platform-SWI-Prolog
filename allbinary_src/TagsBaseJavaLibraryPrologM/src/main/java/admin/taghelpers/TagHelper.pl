% Generated Code Do Not Modify

jclass('JcTagHelper', 'JObject', ['JcTagHelperInterface'], [f_commonStrings = null], [], 'admin.taghelpers', class).

jmethod('JcTagHelper', s, jclinit, [],
    [nop]).

jmethod('JcTagHelper', s, jnew, [],
    [ret(alloc('JcTagHelper', jinit_JcTagHelper, [], false))]).

jmethod('JcTagHelper', i, jinit_JcTagHelper, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

