% Generated Code Do Not Modify

jclass('JcPaymentGatewayEntityInterface', 'JObject', ['JcBasicDataTableInterface'], [], [], 'org.allbinary.data.tables.user.commerce.money.payment.gateway', interface).

jmethod('JcPaymentGatewayEntityInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGatewayEntityInterface', i, jm_getPaymentGatewayInterface, [l_storeName, l_paymentType],
    [abstract('JcPaymentGatewayEntityInterface.getPaymentGatewayInterface')]).

    
jmethod('JcPaymentGatewayEntityInterface', i, jm_findPaymentTypeVectorByStore, [l_storeName],
    [abstract('JcPaymentGatewayEntityInterface.findPaymentTypeVectorByStore')]).

    
jmethod('JcPaymentGatewayEntityInterface', i, jm_remove, [l_storeName, l_paymentType],
    [abstract('JcPaymentGatewayEntityInterface.remove')]).

    
jmethod('JcPaymentGatewayEntityInterface', i, jm_add, [l_paymentGatewayInterface],
    [abstract('JcPaymentGatewayEntityInterface.add')]).

    
jmethod('JcPaymentGatewayEntityInterface', i, jm_update, [l_paymentGatewayInterface],
    [abstract('JcPaymentGatewayEntityInterface.update')]).

