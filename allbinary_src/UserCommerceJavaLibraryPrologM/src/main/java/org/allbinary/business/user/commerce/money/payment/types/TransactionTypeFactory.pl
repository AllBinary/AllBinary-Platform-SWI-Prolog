% Generated Code Do Not Modify

jclass('JcTransactionTypeFactory', 'JObject', [], [f_SALE = null, f_CREDIT = null, f_AUTHORIZATION = null, f_DELAYEDCAPTURE = null, f_VOID = null, f_INQUIRY = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcTransactionTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransactionTypeFactory', 'instance'), new('JcTransactionTypeFactory', []))]).

jmethod('JcTransactionTypeFactory', s, jnew, [],
    [ret(alloc('JcTransactionTypeFactory', jinit_JcTransactionTypeFactory, [], false))]).

jmethod('JcTransactionTypeFactory', i, jinit_JcTransactionTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SALE), new('JcTransactionType', ["Sale"])),
        set(fld(this, f_CREDIT), new('JcTransactionType', ["Credit"])),
        set(fld(this, f_AUTHORIZATION), new('JcTransactionType', ["Authorization"])),
        set(fld(this, f_DELAYEDCAPTURE), new('JcTransactionType', ["Delayed Capture"])),
        set(fld(this, f_VOID), new('JcTransactionType', ["Void"])),
        set(fld(this, f_INQUIRY), new('JcTransactionType', ["Inquiry"]))]).

    
jmethod('JcTransactionTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransactionTypeFactory', 'instance'))]).

