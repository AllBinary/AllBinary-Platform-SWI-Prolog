% Generated Code Do Not Modify

jclass('JcCreditCardTypeFactory', 'JObject', [], [f_VISA = null, f_MASTERCARD = null, f_DISCOVER = null, f_AMERICANEXPRESS = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcCreditCardTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcCreditCardTypeFactory', 'instance'), new('JcCreditCardTypeFactory', []))]).

jmethod('JcCreditCardTypeFactory', s, jnew, [],
    [ret(alloc('JcCreditCardTypeFactory', jinit_JcCreditCardTypeFactory, [], false))]).

jmethod('JcCreditCardTypeFactory', i, jinit_JcCreditCardTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_VISA), new('JcCreditCardType', ["Visa"])),
        set(fld(this, f_MASTERCARD), new('JcCreditCardType', ["MasterCard"])),
        set(fld(this, f_DISCOVER), new('JcCreditCardType', ["Discover"])),
        set(fld(this, f_AMERICANEXPRESS), new('JcCreditCardType', ["AMX"]))]).

    
jmethod('JcCreditCardTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCreditCardTypeFactory', 'instance'))]).

