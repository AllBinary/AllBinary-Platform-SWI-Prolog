% Generated Code Do Not Modify

jclass('JcBasicWeightShippingModule', 'JObject', ['JcShippingInterface'], [f_commonStrings = null, f_name = null, f_description = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcBasicWeightShippingModule', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicWeightShippingModule', s, jnew, [],
    [ret(alloc('JcBasicWeightShippingModule', jinit_JcBasicWeightShippingModule, [], false))]).

jmethod('JcBasicWeightShippingModule', i, jinit_JcBasicWeightShippingModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_name), "Basic Shipping (5 to 7 working days)"),
        set(fld(this, f_description), "We will soon provide a variety of shipping methods.")]).

    
jmethod('JcBasicWeightShippingModule', i, jm_getCost, [l_order],
    [nop,
        local(l_basket, send(l_order, jm_getBasket, [])),
        local(l_money, new('JcMoney', [])),
        do(send(l_money, jm_add, [send(l_basket, jm_getTotalWeight, [])])),
        do(send(l_money, jm_multiply, [1])),
        do(send(l_money, jm_add, ["3.50"])),
        ret(l_money)]).

    
jmethod('JcBasicWeightShippingModule', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcBasicWeightShippingModule', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

