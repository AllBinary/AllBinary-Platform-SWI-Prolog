% Generated Code Do Not Modify

jclass('JcBasicUserRoleFactory', 'JObject', [], [f_INACTIVITYTIMEOUT = 0, f_CUSTOMERTIMEOUT = 0, f_CUSTOMERMAXSESSIONTIME = 0, f_MAXSESSIONTIME = 0, f_INSTALLER = null, f_ADMINISTRATOR = null, f_CUSTOMER = null, f_SUBSCRIBERCUSTOMER = null, f_WHOLESALECUSTOMER = null, f_STOREMANAGER = null, f_PRODUCTMANAGER = null, f_CUSTOMERMANAGER = null, f_PAYMENTMANAGER = null, f_ORDERMANAGER = null, f_WEBMANAGER = null, f_REVIEWER = null, f_SHIPPING = null, f_ADJUSTER = null, f_WORKFLOWEDITOR = null, f_WIZARD = null, f_VIEWEDITOR = null], ['instance' = null], 'org.allbinary.business.user.role', class).

jmethod('JcBasicUserRoleFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicUserRoleFactory', 'instance'), new('JcBasicUserRoleFactory', []))]).

jmethod('JcBasicUserRoleFactory', s, jnew, [],
    [ret(alloc('JcBasicUserRoleFactory', jinit_JcBasicUserRoleFactory, [], false))]).

jmethod('JcBasicUserRoleFactory', i, jinit_JcBasicUserRoleFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_INACTIVITYTIMEOUT), 360000000),
        set(fld(this, f_CUSTOMERTIMEOUT), 360000000),
        set(fld(this, f_CUSTOMERMAXSESSIONTIME), 360000000),
        set(fld(this, f_MAXSESSIONTIME), 360000000),
        set(fld(this, f_INSTALLER), new('JcBasicUserRole', ["Installer", 16, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_ADMINISTRATOR), new('JcBasicUserRole', ["Administrator", 0, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_CUSTOMER), new('JcBasicUserRole', ["CustomerUser", "Customer User", 1, fld(this, f_CUSTOMERTIMEOUT), fld(this, f_CUSTOMERMAXSESSIONTIME)])),
        set(fld(this, f_SUBSCRIBERCUSTOMER), new('JcBasicUserRole', ["SubscriberUser", "Subscriber User", 2, fld(this, f_CUSTOMERTIMEOUT), fld(this, f_CUSTOMERMAXSESSIONTIME)])),
        set(fld(this, f_WHOLESALECUSTOMER), new('JcBasicUserRole', ["WholesaleUser", "Wholesale User", 3, fld(this, f_CUSTOMERTIMEOUT), fld(this, f_CUSTOMERMAXSESSIONTIME)])),
        set(fld(this, f_STOREMANAGER), new('JcBasicUserRole', ["StoreManager", "Store Manager", 4, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_PRODUCTMANAGER), new('JcBasicUserRole', ["ProductManager", "Product Manager", 5, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_CUSTOMERMANAGER), new('JcBasicUserRole', ["UserManager", "User Manager", 6, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_PAYMENTMANAGER), new('JcBasicUserRole', ["PaymentManager", "Payment Manager", 7, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_ORDERMANAGER), new('JcBasicUserRole', ["OrderManager", "Order Manager", 8, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_WEBMANAGER), new('JcBasicUserRole', ["WebManager", "Web Manager", 9, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_REVIEWER), new('JcBasicUserRole', ["Reviewer", 10, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_SHIPPING), new('JcBasicUserRole', ["Shipping", 11, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_ADJUSTER), new('JcBasicUserRole', ["Adjuster", 12, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_WORKFLOWEDITOR), new('JcBasicUserRole', ["WorkFlowEditor", "WorkFlow Editor", 13, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_WIZARD), new('JcBasicUserRole', ["WizardUser", "Wizard User", 14, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)])),
        set(fld(this, f_VIEWEDITOR), new('JcBasicUserRole', ["ViewEditor", "View Editor", 15, fld(this, f_MAXSESSIONTIME), fld(this, f_INACTIVITYTIMEOUT)]))]).

    
jmethod('JcBasicUserRoleFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicUserRoleFactory', 'instance'))]).

