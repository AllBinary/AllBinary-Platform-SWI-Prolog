% Generated Code Do Not Modify

jclass('JcBillingAddressesEntity', 'JcStreetAddressesEntity', [], [f_TABLENAME = null], [], 'org.allbinary.data.tables.user.address.billing', class).

jmethod('JcBillingAddressesEntity', s, jclinit, [],
    [nop,
        do(scall('JcStreetAddressesEntity', jclinit, []))]).

    
jmethod('JcBillingAddressesEntity', s, jnew, [l_userName],
    [ret(alloc('JcBillingAddressesEntity', jinit_JcBillingAddressesEntity, [l_userName], false))]).

jmethod('JcBillingAddressesEntity', i, jinit_JcBillingAddressesEntity, [l_userName],
    [nop,
        do(nv(this, 'JcStreetAddressesEntity', jinit_JcStreetAddressesEntity, [l_userName])),
        set(fld(this, f_TABLENAME), "billing"),
        do(send(this, jm_setTableName, [fld(this, f_TABLENAME)]))]).

