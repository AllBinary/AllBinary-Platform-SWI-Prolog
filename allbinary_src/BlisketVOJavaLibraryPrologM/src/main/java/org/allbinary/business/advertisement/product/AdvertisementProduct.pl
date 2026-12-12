% Generated Code Do Not Modify

jclass('JcAdvertisementProduct', 'JObject', ['JcAdvertisementProductInterface'], [f_type = null, f_link = null, f_number = 0, f_constraint = null], [], 'org.allbinary.business.advertisement.product', class).

jmethod('JcAdvertisementProduct', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvertisementProduct', s, jnew, [],
    [ret(alloc('JcAdvertisementProduct', jinit_JcAdvertisementProduct, [], false))]).

jmethod('JcAdvertisementProduct', i, jinit_JcAdvertisementProduct, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvertisementProduct', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcAdvertisementProduct', i, jm_getLink, [],
    [nop,
        ret(fld(this, f_link))]).

    
jmethod('JcAdvertisementProduct', i, jm_getNumber, [],
    [nop,
        ret(fld(this, f_number))]).

    
jmethod('JcAdvertisementProduct', i, jm_getTwoDimensionalConstraint, [],
    [nop,
        ret(fld(this, f_constraint))]).

