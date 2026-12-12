% Generated Code Do Not Modify

jclass('JcPickUpShippingModule', 'JObject', ['JcShippingInterface'], [f_commonStrings = null, f_name = null, f_description = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcPickUpShippingModule', s, jclinit, [],
    [nop]).

    
jmethod('JcPickUpShippingModule', s, jnew, [],
    [ret(alloc('JcPickUpShippingModule', jinit_JcPickUpShippingModule, [], false))]).

jmethod('JcPickUpShippingModule', i, jinit_JcPickUpShippingModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_name), "No Shipping (For Pickup Orders Only)"),
        set(fld(this, f_description), "This shipping method is for pickup orders only.")]).

    
jmethod('JcPickUpShippingModule', i, jm_getCost, [l_order],
    [nop,
        ret(new('JcMoney', []))]).

    
jmethod('JcPickUpShippingModule', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcPickUpShippingModule', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

