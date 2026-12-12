% Generated Code Do Not Modify

jclass('JcAdvertisementThumbnail', 'JObject', ['JcAdvertisementThumbnailInterface'], [f_imageFileName = null, f_imageUrl = null, f_constraint = null], [], 'org.allbinary.business.advertisement.thumbnail', class).

jmethod('JcAdvertisementThumbnail', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvertisementThumbnail', s, jnew, [],
    [ret(alloc('JcAdvertisementThumbnail', jinit_JcAdvertisementThumbnail, [], false))]).

jmethod('JcAdvertisementThumbnail', i, jinit_JcAdvertisementThumbnail, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvertisementThumbnail', i, jm_getFileName, [],
    [nop,
        ret(fld(this, f_imageFileName))]).

    
jmethod('JcAdvertisementThumbnail', i, jm_getUrl, [],
    [nop,
        ret(fld(this, f_imageUrl))]).

    
jmethod('JcAdvertisementThumbnail', i, jm_getTwoDimensionalConstraint, [],
    [nop,
        ret(fld(this, f_constraint))]).

