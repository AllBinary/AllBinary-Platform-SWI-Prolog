% Generated Code Do Not Modify

jclass('JcPaymentGatewayData', 'JObject', [], [f_key = null], ['CRYPTNUM' = 0, 'ID' = null, 'NAME' = null, 'VALUE' = null, 'PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE' = null, 'PAYMENTPROCESSORINTERFACEFACTORYINTERFACE' = null, 'MODE' = null, 'SERVERPROTOCOL' = null, 'SERVER' = null, 'SERVERPORT' = null, 'SERVERPATH' = null, 'TESTPROTOCOL' = null, 'TESTSERVER' = null, 'TESTPORT' = null, 'TESTPATH' = null, 'TIMEOUT' = null, 'PROXYPROTOCOL' = null, 'PROXYSERVER' = null, 'PROXYPATH' = null, 'PROXYUSERNAME' = null, 'PROXYPASSWORD' = null, 'PROXYPORT' = null, 'PROXYTIMEOUT' = null, 'SPECIAL1' = null, 'SPECIAL2' = null, 'SPECIAL3' = null, 'SPECIAL4' = null, 'SPECIAL5' = null, 'SPECIAL6' = null, 'SPECIAL7' = null, 'SPECIAL8' = null, 'SPECIAL9' = null], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayData', s, jclinit, [],
    [nop,
        set(sf('JcPaymentGatewayData', 'CRYPTNUM'), 5),
        set(sf('JcPaymentGatewayData', 'ID'), new('JcPaymentGatewayData', ["PAYMENTGATEWAY_ID"])),
        set(sf('JcPaymentGatewayData', 'NAME'), new('JcPaymentGatewayData', ["PAYMENTGATEWAY_NAME"])),
        set(sf('JcPaymentGatewayData', 'VALUE'), new('JcPaymentGatewayData', ["PAYMENTGATEWAY_VALUE"])),
        set(sf('JcPaymentGatewayData', 'PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE'), new('JcPaymentGatewayData', ["PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"])),
        set(sf('JcPaymentGatewayData', 'PAYMENTPROCESSORINTERFACEFACTORYINTERFACE'), new('JcPaymentGatewayData', ["PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"])),
        set(sf('JcPaymentGatewayData', 'MODE'), new('JcPaymentGatewayData', ["MODE"])),
        set(sf('JcPaymentGatewayData', 'SERVERPROTOCOL'), new('JcPaymentGatewayData', ["SERVERPROTOCOL"])),
        set(sf('JcPaymentGatewayData', 'SERVER'), new('JcPaymentGatewayData', ["SERVER"])),
        set(sf('JcPaymentGatewayData', 'SERVERPORT'), new('JcPaymentGatewayData', ["SERVERPORT"])),
        set(sf('JcPaymentGatewayData', 'SERVERPATH'), new('JcPaymentGatewayData', ["SERVERPATH"])),
        set(sf('JcPaymentGatewayData', 'TESTPROTOCOL'), new('JcPaymentGatewayData', ["TESTSERVERPROTOCOL"])),
        set(sf('JcPaymentGatewayData', 'TESTSERVER'), new('JcPaymentGatewayData', ["TESTSERVER"])),
        set(sf('JcPaymentGatewayData', 'TESTPORT'), new('JcPaymentGatewayData', ["TESTPORT"])),
        set(sf('JcPaymentGatewayData', 'TESTPATH'), new('JcPaymentGatewayData', ["TESTSERVERPATH"])),
        set(sf('JcPaymentGatewayData', 'TIMEOUT'), new('JcPaymentGatewayData', ["TIMEOUT"])),
        set(sf('JcPaymentGatewayData', 'PROXYPROTOCOL'), new('JcPaymentGatewayData', ["PROXYPROTOCOL"])),
        set(sf('JcPaymentGatewayData', 'PROXYSERVER'), new('JcPaymentGatewayData', ["PROXYSERVER"])),
        set(sf('JcPaymentGatewayData', 'PROXYPATH'), new('JcPaymentGatewayData', ["PROXYPATH"])),
        set(sf('JcPaymentGatewayData', 'PROXYUSERNAME'), new('JcPaymentGatewayData', ["PROXYUSERNAME"])),
        set(sf('JcPaymentGatewayData', 'PROXYPASSWORD'), new('JcPaymentGatewayData', ["PROXYPASSWORD"])),
        set(sf('JcPaymentGatewayData', 'PROXYPORT'), new('JcPaymentGatewayData', ["PROXYPORT"])),
        set(sf('JcPaymentGatewayData', 'PROXYTIMEOUT'), new('JcPaymentGatewayData', ["PROXYTIMEOUT"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL1'), new('JcPaymentGatewayData', ["SPECIAL1"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL2'), new('JcPaymentGatewayData', ["SPECIAL2"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL3'), new('JcPaymentGatewayData', ["SPECIAL3"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL4'), new('JcPaymentGatewayData', ["SPECIAL4"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL5'), new('JcPaymentGatewayData', ["SPECIAL5"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL6'), new('JcPaymentGatewayData', ["SPECIAL6"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL7'), new('JcPaymentGatewayData', ["SPECIAL7"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL8'), new('JcPaymentGatewayData', ["SPECIAL8"])),
        set(sf('JcPaymentGatewayData', 'SPECIAL9'), new('JcPaymentGatewayData', ["SPECIAL9"]))]).

    
jmethod('JcPaymentGatewayData', s, jnew, [l_value],
    [ret(alloc('JcPaymentGatewayData', jinit_JcPaymentGatewayData, [l_value], false))]).

jmethod('JcPaymentGatewayData', i, jinit_JcPaymentGatewayData, [l_value],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_key), l_value)]).

    
jmethod('JcPaymentGatewayData', i, jm_toString, [],
    [nop,
        ret(fld(this, f_key))]).

