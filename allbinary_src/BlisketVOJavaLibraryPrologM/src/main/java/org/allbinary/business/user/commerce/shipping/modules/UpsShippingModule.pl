% Generated Code Do Not Modify

jclass('JcUpsShippingModule', 'JObject', ['JcShippingInterface'], [f_name = null, f_description = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcUpsShippingModule', s, jclinit, [],
    [nop]).

    
jmethod('JcUpsShippingModule', s, jnew, [],
    [ret(alloc('JcUpsShippingModule', jinit_JcUpsShippingModule, [], false))]).

jmethod('JcUpsShippingModule', i, jinit_JcUpsShippingModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), "UPS"),
        set(fld(this, f_description), "Brown Mail")]).

    
jmethod('JcUpsShippingModule', i, jm_getCost, [l_order],
    [nop,
        ret(new('JcMoney', []))]).

    
jmethod('JcUpsShippingModule', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcUpsShippingModule', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

