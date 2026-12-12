% Generated Code Do Not Modify

jclass('JcTenderTypeFactory', 'JObject', [], [f_CREDITCARD = null, f_CHECK = null, f_ACH = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcTenderTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcTenderTypeFactory', 'instance'), new('JcTenderTypeFactory', []))]).

jmethod('JcTenderTypeFactory', s, jnew, [],
    [ret(alloc('JcTenderTypeFactory', jinit_JcTenderTypeFactory, [], false))]).

jmethod('JcTenderTypeFactory', i, jinit_JcTenderTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CREDITCARD), new('JcTenderType', ["Credit Card"])),
        set(fld(this, f_CHECK), new('JcTenderType', ["Check"])),
        set(fld(this, f_ACH), new('JcTenderType', ["Ach"]))]).

    
jmethod('JcTenderTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTenderTypeFactory', 'instance'))]).

