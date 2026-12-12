% Generated Code Do Not Modify

jclass('JcFedExShippingModule', 'JObject', ['JcShippingInterface'], [f_name = null, f_description = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcFedExShippingModule', s, jclinit, [],
    [nop]).

    
jmethod('JcFedExShippingModule', s, jnew, [],
    [ret(alloc('JcFedExShippingModule', jinit_JcFedExShippingModule, [], false))]).

jmethod('JcFedExShippingModule', i, jinit_JcFedExShippingModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), "FedEx"),
        set(fld(this, f_description), "Fast Mail")]).

    
jmethod('JcFedExShippingModule', i, jm_getCost, [l_order],
    [nop,
        ret(new('JcMoney', []))]).

    
jmethod('JcFedExShippingModule', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcFedExShippingModule', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

