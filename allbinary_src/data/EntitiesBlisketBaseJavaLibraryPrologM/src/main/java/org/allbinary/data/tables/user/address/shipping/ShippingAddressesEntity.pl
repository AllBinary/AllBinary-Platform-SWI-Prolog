% Generated Code Do Not Modify

jclass('JcShippingAddressesEntity', 'JcStreetAddressesEntity', [], [f_TABLENAME = null], [], 'org.allbinary.data.tables.user.address.shipping', class).

jmethod('JcShippingAddressesEntity', s, jclinit, [],
    [nop,
        do(scall('JcStreetAddressesEntity', jclinit, []))]).

    
jmethod('JcShippingAddressesEntity', s, jnew, [l_userName],
    [ret(alloc('JcShippingAddressesEntity', jinit_JcShippingAddressesEntity, [l_userName], false))]).

jmethod('JcShippingAddressesEntity', i, jinit_JcShippingAddressesEntity, [l_userName],
    [nop,
        do(nv(this, 'JcStreetAddressesEntity', jinit_JcStreetAddressesEntity, [l_userName])),
        set(fld(this, f_TABLENAME), "shipping"),
        do(send(this, jm_setTableName, [fld(this, f_TABLENAME)]))]).

