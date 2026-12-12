% Generated Code Do Not Modify

jclass('JcCreditCardType', 'JObject', [], [f_name = null], ['MAXLEN' = 0], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcCreditCardType', s, jclinit, [],
    [nop,
        set(sf('JcCreditCardType', 'MAXLEN'), 19)]).

    
jmethod('JcCreditCardType', s, jnew, [l_cardType],
    [ret(alloc('JcCreditCardType', jinit_JcCreditCardType, [l_cardType], false))]).

jmethod('JcCreditCardType', i, jinit_JcCreditCardType, [l_cardType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_cardType)]).

    
jmethod('JcCreditCardType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

