% Generated Code Do Not Modify

jclass('JcNoShippingModule', 'JObject', ['JcShippingInterface'], [f_commonStrings = null, f_name = null, f_description = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcNoShippingModule', s, jclinit, [],
    [nop]).

    
jmethod('JcNoShippingModule', s, jnew, [],
    [ret(alloc('JcNoShippingModule', jinit_JcNoShippingModule, [], false))]).

jmethod('JcNoShippingModule', i, jinit_JcNoShippingModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_name), "No Shipping"),
        set(fld(this, f_description), "This shipping method is for items that are not shipped.")]).

    
jmethod('JcNoShippingModule', i, jm_getCost, [l_order],
    [nop,
        ret(new('JcMoney', []))]).

    
jmethod('JcNoShippingModule', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcNoShippingModule', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

