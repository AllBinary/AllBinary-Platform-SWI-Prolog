% Generated Code Do Not Modify

jclass('JcPaymentGatewayPrimaryKey', 'JObject', ['JcSerializable'], [f_storeName = null, f_name = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayPrimaryKey', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGatewayPrimaryKey', s, jnew, [l_storeName, l_gatewayName],
    [ret(alloc('JcPaymentGatewayPrimaryKey', jinit_JcPaymentGatewayPrimaryKey, [l_storeName, l_gatewayName], false))]).

jmethod('JcPaymentGatewayPrimaryKey', i, jinit_JcPaymentGatewayPrimaryKey, [l_storeName, l_gatewayName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setStoreName, [l_storeName])),
        do(send(this, jm_setName, [l_gatewayName]))]).

    
jmethod('JcPaymentGatewayPrimaryKey', i, jm_getStoreName, [],
    [nop,
        ret(fld(this, f_storeName))]).

    
jmethod('JcPaymentGatewayPrimaryKey', i, jm_setStoreName, [l_storeName],
    [nop,
        set(fld(this, f_storeName), l_storeName)]).

    
jmethod('JcPaymentGatewayPrimaryKey', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcPaymentGatewayPrimaryKey', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcPaymentGatewayPrimaryKey', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(cls('JcPaymentGatewayPrimaryKey'), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [send(cls('JcStoreFront'), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" ="])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getStoreName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(cls('JcPaymentGateway'), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, ["="])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

