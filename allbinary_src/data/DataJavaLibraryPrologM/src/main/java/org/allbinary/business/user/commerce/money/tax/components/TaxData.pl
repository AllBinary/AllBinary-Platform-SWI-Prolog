% Generated Code Do Not Modify

jclass('JcTaxData', 'JObject', [], [], ['NAME' = null, 'RATE' = null], 'org.allbinary.business.user.commerce.money.tax.components', class).

jmethod('JcTaxData', s, jclinit, [],
    [nop,
        set(sf('JcTaxData', 'NAME'), "TAX_NAME"),
        set(sf('JcTaxData', 'RATE'), "TAX_RATE")]).

    
jmethod('JcTaxData', s, jnew, [],
    [ret(alloc('JcTaxData', jinit_JcTaxData, [], false))]).

jmethod('JcTaxData', i, jinit_JcTaxData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

