% Generated Code Do Not Modify

jclass('JcUserRoleFactory', 'JObject', [], [f_basicUserRoleFactory = null, f_INSTALLER = null, f_ADMINISTRATOR = null, f_CUSTOMER = null, f_SUBSCRIBERCUSTOMER = null, f_WHOLESALECUSTOMER = null, f_STOREMANAGER = null, f_PRODUCTMANAGER = null, f_CUSTOMERMANAGER = null, f_PAYMENTMANAGER = null, f_ORDERMANAGER = null, f_WEBMANAGER = null, f_REVIEWER = null, f_SHIPPING = null, f_ADJUSTER = null, f_WORKFLOWEDITOR = null, f_WIZARD = null, f_VIEWEDITOR = null], ['instance' = null], 'org.allbinary.business.user.role', class).

jmethod('JcUserRoleFactory', s, jclinit, [],
    [nop,
        set(sf('JcUserRoleFactory', 'instance'), new('JcUserRoleFactory', []))]).

jmethod('JcUserRoleFactory', s, jnew, [],
    [ret(alloc('JcUserRoleFactory', jinit_JcUserRoleFactory, [], false))]).

jmethod('JcUserRoleFactory', i, jinit_JcUserRoleFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicUserRoleFactory), scall('JcBasicUserRoleFactory', jm_getInstance, [])),
        set(fld(this, f_INSTALLER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_INSTALLER), null])),
        set(fld(this, f_ADMINISTRATOR), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_ADMINISTRATOR), new('JcAdminUserFactory', [])])),
        set(fld(this, f_CUSTOMER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_CUSTOMER), new('JcUserFactory', [])])),
        set(fld(this, f_SUBSCRIBERCUSTOMER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_SUBSCRIBERCUSTOMER), new('JcSubscriberUserFactory', [])])),
        set(fld(this, f_WHOLESALECUSTOMER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_WHOLESALECUSTOMER), new('JcWholesaleUserFactory', [])])),
        set(fld(this, f_STOREMANAGER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_STOREMANAGER), new('JcStoreAdminUserFactory', [])])),
        set(fld(this, f_PRODUCTMANAGER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_PRODUCTMANAGER), new('JcProductStoreAdminUserFactory', [])])),
        set(fld(this, f_CUSTOMERMANAGER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_CUSTOMERMANAGER), new('JcCustomerStoreAdminUserFactory', [])])),
        set(fld(this, f_PAYMENTMANAGER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_PAYMENTMANAGER), new('JcPaymentStoreAdminUserFactory', [])])),
        set(fld(this, f_ORDERMANAGER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_ORDERMANAGER), new('JcOrderStoreAdminUserFactory', [])])),
        set(fld(this, f_WEBMANAGER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_WEBMANAGER), new('JcWebStoreAdminUserFactory', [])])),
        set(fld(this, f_REVIEWER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_REVIEWER), new('JcReviewOrderStoreAdminUserFactory', [])])),
        set(fld(this, f_SHIPPING), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_SHIPPING), new('JcShipOrderStoreAdminUserFactory', [])])),
        set(fld(this, f_ADJUSTER), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_ADJUSTER), new('JcAdjustOrderStoreAdminUserFactory', [])])),
        set(fld(this, f_WORKFLOWEDITOR), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_WORKFLOWEDITOR), new('JcWorkflowEditorWebStoreAdminUserFactory', [])])),
        set(fld(this, f_WIZARD), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_WIZARD), new('JcWizardWebStoreAdminUserFactory', [])])),
        set(fld(this, f_VIEWEDITOR), new('JcUserRoleB', [fld(fld(this, f_basicUserRoleFactory), f_VIEWEDITOR), new('JcViewEditorWebStoreAdminUserFactory', [])]))]).

    
jmethod('JcUserRoleFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUserRoleFactory', 'instance'))]).

