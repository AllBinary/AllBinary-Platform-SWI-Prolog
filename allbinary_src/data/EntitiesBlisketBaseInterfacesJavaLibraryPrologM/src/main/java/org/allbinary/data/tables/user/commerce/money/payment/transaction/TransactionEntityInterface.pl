% Generated Code Do Not Modify

jclass('JcTransactionEntityInterface', 'JObject', ['JcBasicDataTableInterface'], [], [], 'org.allbinary.data.tables.user.commerce.money.payment.transaction', interface).

jmethod('JcTransactionEntityInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcTransactionEntityInterface', i, jm_remove, [l_userName, l_orderNumber],
    [abstract('JcTransactionEntityInterface.remove')]).

    
jmethod('JcTransactionEntityInterface', i, jm_add, [l_userName, l_orderNumber, l_paymentTransactionInterface],
    [abstract('JcTransactionEntityInterface.add')]).

