% Generated Code Do Not Modify

jclass('JcAdvertisementImage', 'JObject', ['JcAdvertisementImageInterface'], [f_imageFileName = null, f_imageUrl = null, f_constraint = null], [], 'org.allbinary.business.advertisement.image', class).

jmethod('JcAdvertisementImage', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvertisementImage', s, jnew, [],
    [ret(alloc('JcAdvertisementImage', jinit_JcAdvertisementImage, [], false))]).

jmethod('JcAdvertisementImage', i, jinit_JcAdvertisementImage, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvertisementImage', i, jm_getFileName, [],
    [nop,
        ret(fld(this, f_imageFileName))]).

    
jmethod('JcAdvertisementImage', i, jm_getUrl, [],
    [nop,
        ret(fld(this, f_imageUrl))]).

    
jmethod('JcAdvertisementImage', i, jm_getTwoDimensionalConstraint, [],
    [nop,
        ret(fld(this, f_constraint))]).

