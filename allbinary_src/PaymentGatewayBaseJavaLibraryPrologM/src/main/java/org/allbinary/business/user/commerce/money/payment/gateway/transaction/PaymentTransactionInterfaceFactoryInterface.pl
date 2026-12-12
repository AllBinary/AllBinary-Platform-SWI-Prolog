% Generated Code Do Not Modify

jclass('JcPaymentTransactionInterfaceFactoryInterface', 'JObject', [], [], [], 'org.allbinary.business.user.commerce.money.payment.gateway.transaction', interface).

jmethod('JcPaymentTransactionInterfaceFactoryInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentTransactionInterfaceFactoryInterface', i, jm_getInstance, [l_orderHistory],
    [abstract('JcPaymentTransactionInterfaceFactoryInterface.getInstance')]).

    
jmethod('JcPaymentTransactionInterfaceFactoryInterface', i, jm_getSaleTransaction, [l_tenderType],
    [abstract('JcPaymentTransactionInterfaceFactoryInterface.getSaleTransaction')]).

    
jmethod('JcPaymentTransactionInterfaceFactoryInterface', i, jm_getCreditTransaction, [l_tenderType],
    [abstract('JcPaymentTransactionInterfaceFactoryInterface.getCreditTransaction')]).

    
jmethod('JcPaymentTransactionInterfaceFactoryInterface', i, jm_getAuthorizationTransaction, [l_tenderType],
    [abstract('JcPaymentTransactionInterfaceFactoryInterface.getAuthorizationTransaction')]).

    
jmethod('JcPaymentTransactionInterfaceFactoryInterface', i, jm_getCaptureDelayedTransaction, [l_tenderType],
    [abstract('JcPaymentTransactionInterfaceFactoryInterface.getCaptureDelayedTransaction')]).

    
jmethod('JcPaymentTransactionInterfaceFactoryInterface', i, jm_getVoidTransaction, [l_tenderType],
    [abstract('JcPaymentTransactionInterfaceFactoryInterface.getVoidTransaction')]).

    
jmethod('JcPaymentTransactionInterfaceFactoryInterface', i, jm_getInquiryTransaction, [l_tenderType],
    [abstract('JcPaymentTransactionInterfaceFactoryInterface.getInquiryTransaction')]).

