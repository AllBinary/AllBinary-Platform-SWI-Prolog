% Generated Code Do Not Modify

jclass('JcUserEntityInterface', 'JObject', ['JcBasicDataTableInterface'], [], [], 'org.allbinary.data.tables.user', interface).

jmethod('JcUserEntityInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEntityInterface', i, jm_getAdministrators, [],
    [abstract('JcUserEntityInterface.getAdministrators')]).

    
jmethod('JcUserEntityInterface', i, jm_getStoreManagers, [l_storeFrontInterface],
    [abstract('JcUserEntityInterface.getStoreManagers')]).

    
jmethod('JcUserEntityInterface', i, jm_getCustomers, [],
    [abstract('JcUserEntityInterface.getCustomers')]).

    
jmethod('JcUserEntityInterface', i, jm_getUsersWithRole, [l_userRole],
    [abstract('JcUserEntityInterface.getUsersWithRole')]).

    
jmethod('JcUserEntityInterface', i, jm_getUsers, [l_storeFrontInterface],
    [abstract('JcUserEntityInterface.getUsers')]).

    
jmethod('JcUserEntityInterface', i, jm_getUser, [l_userName],
    [abstract('JcUserEntityInterface.getUser')]).

    
jmethod('JcUserEntityInterface', i, jm_login, [l_userName, l_password],
    [abstract('JcUserEntityInterface.login')]).

    
jmethod('JcUserEntityInterface', i, jm_deleteWhere, [l_key, l_value],
    [abstract('JcUserEntityInterface.deleteWhere')]).

    
jmethod('JcUserEntityInterface', i, jm_insert, [l_values],
    [abstract('JcUserEntityInterface.insert')]).

    
jmethod('JcUserEntityInterface', i, jm_update, [l_userName, l_updatedValues],
    [abstract('JcUserEntityInterface.update')]).

