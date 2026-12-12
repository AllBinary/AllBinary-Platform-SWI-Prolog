% Generated Code Do Not Modify

jclass('JcUspsShippingModule', 'JObject', ['JcShippingInterface'], [f_name = null, f_description = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcUspsShippingModule', s, jclinit, [],
    [nop]).

    
jmethod('JcUspsShippingModule', s, jnew, [],
    [ret(alloc('JcUspsShippingModule', jinit_JcUspsShippingModule, [], false))]).

jmethod('JcUspsShippingModule', i, jinit_JcUspsShippingModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), "USPS"),
        set(fld(this, f_description), "Snail Mail")]).

    
jmethod('JcUspsShippingModule', i, jm_getCost, [l_order],
    [nop,
        ret(new('JcMoney', []))]).

    
jmethod('JcUspsShippingModule', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcUspsShippingModule', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

