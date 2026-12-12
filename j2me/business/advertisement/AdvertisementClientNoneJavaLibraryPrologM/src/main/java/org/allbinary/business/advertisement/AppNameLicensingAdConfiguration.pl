% Generated Code Do Not Modify

jclass('JcAppNameLicensingAdConfiguration', 'JcAdConfiguration', [], [], [], 'org.allbinary.business.advertisement', class).

jmethod('JcAppNameLicensingAdConfiguration', s, jclinit, [],
    [nop,
        do(scall('JcAdConfiguration', jclinit, []))]).

    
jmethod('JcAppNameLicensingAdConfiguration', s, jnew, [],
    [ret(alloc('JcAppNameLicensingAdConfiguration', jinit_JcAppNameLicensingAdConfiguration, [], false))]).

jmethod('JcAppNameLicensingAdConfiguration', i, jinit_JcAppNameLicensingAdConfiguration, [],
    [nop,
        do(nv(this, 'JcAdConfiguration', jinit_JcAdConfiguration, [arr([fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])]))]).

