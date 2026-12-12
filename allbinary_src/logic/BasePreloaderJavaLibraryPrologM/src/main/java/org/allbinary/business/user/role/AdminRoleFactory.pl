% Generated Code Do Not Modify

jclass('JcAdminRoleFactory', 'JObject', [], [f_adminRoles = null, f_storeAdminRoles = null, f_storeManagementRoles = null, f_productManagementRoles = null, f_reviewManagementRoles = null, f_customerManagementRoles = null, f_workflowManagementRoles = null, f_orderManagementRoles = null, f_adjusterManagementRoles = null, f_shippingManagementRoles = null, f_webManagementRoles = null], ['instance' = null], 'org.allbinary.business.user.role', class).

jmethod('JcAdminRoleFactory', s, jclinit, [],
    [nop,
        set(sf('JcAdminRoleFactory', 'instance'), new('JcAdminRoleFactory', []))]).

    
jmethod('JcAdminRoleFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAdminRoleFactory', 'instance'))]).

    
jmethod('JcAdminRoleFactory', s, jnew, [],
    [ret(alloc('JcAdminRoleFactory', jinit_JcAdminRoleFactory, [], false))]).

jmethod('JcAdminRoleFactory', i, jinit_JcAdminRoleFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_adminRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_storeAdminRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_storeManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_productManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_reviewManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_customerManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_workflowManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_orderManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_adjusterManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_shippingManagementRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_webManagementRoles), new('JcBasicArrayListD', [])),
        local(l_basicUserRoleFactory, scall('JcBasicUserRoleFactory', jm_getInstance, [])),
        do(send(fld(this, f_adminRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_storeAdminRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_storeAdminRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_storeManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_storeManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_storeManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_CUSTOMERMANAGER)])),
        do(send(fld(this, f_storeManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADJUSTER)])),
        do(send(fld(this, f_storeManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_PRODUCTMANAGER)])),
        do(send(fld(this, f_storeManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_REVIEWER)])),
        do(send(fld(this, f_storeManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_SHIPPING)])),
        do(send(fld(this, f_productManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_productManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_productManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_PRODUCTMANAGER)])),
        do(send(fld(this, f_reviewManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_reviewManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_reviewManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_REVIEWER)])),
        do(send(fld(this, f_customerManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_customerManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_customerManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_CUSTOMERMANAGER)])),
        do(send(fld(this, f_workflowManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_workflowManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_workflowManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_WORKFLOWEDITOR)])),
        do(send(fld(this, f_orderManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_orderManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_adjusterManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_adjusterManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_adjusterManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADJUSTER)])),
        do(send(fld(this, f_shippingManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_shippingManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_shippingManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_SHIPPING)])),
        do(send(fld(this, f_webManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_ADMINISTRATOR)])),
        do(send(fld(this, f_webManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_STOREMANAGER)])),
        do(send(fld(this, f_webManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_WEBMANAGER)])),
        do(send(fld(this, f_webManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_WORKFLOWEDITOR)])),
        do(send(fld(this, f_webManagementRoles), jm_add, [fld(l_basicUserRoleFactory, f_VIEWEDITOR)]))]).

    
jmethod('JcAdminRoleFactory', i, jm_getProductManagementRoles, [],
    [nop,
        ret(fld(this, f_productManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getAdminRoles, [],
    [nop,
        ret(fld(this, f_adminRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getStoreAdminRoles, [],
    [nop,
        ret(fld(this, f_storeAdminRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getStoreManagementRoles, [],
    [nop,
        ret(fld(this, f_storeManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getReviewManagementRoles, [],
    [nop,
        ret(fld(this, f_reviewManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getCustomerManagementRoles, [],
    [nop,
        ret(fld(this, f_customerManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getWorkflowManagementRoles, [],
    [nop,
        ret(fld(this, f_workflowManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getWebManagementRoles, [],
    [nop,
        ret(fld(this, f_webManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getShippingManagementRoles, [],
    [nop,
        ret(fld(this, f_shippingManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getAdjusterManagementRoles, [],
    [nop,
        ret(fld(this, f_adjusterManagementRoles))]).

    
jmethod('JcAdminRoleFactory', i, jm_getOrderManagementRoles, [],
    [nop,
        ret(fld(this, f_orderManagementRoles))]).

