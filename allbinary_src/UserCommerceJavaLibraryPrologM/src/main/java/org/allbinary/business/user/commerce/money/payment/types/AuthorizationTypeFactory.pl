% Generated Code Do Not Modify

jclass('JcAuthorizationTypeFactory', 'JObject', [], [f_NONE = null, f_VOICE = null, f_RETINAL = null, f_IMAGE = null, f_DNA = null, f_PRINT = null, f_CHIP = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcAuthorizationTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcAuthorizationTypeFactory', 'instance'), new('JcAuthorizationTypeFactory', []))]).

jmethod('JcAuthorizationTypeFactory', s, jnew, [],
    [ret(alloc('JcAuthorizationTypeFactory', jinit_JcAuthorizationTypeFactory, [], false))]).

jmethod('JcAuthorizationTypeFactory', i, jinit_JcAuthorizationTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NONE), new('JcAuthorizationType', ["None"])),
        set(fld(this, f_VOICE), new('JcAuthorizationType', ["Voice"])),
        set(fld(this, f_RETINAL), new('JcAuthorizationType', ["Retinal"])),
        set(fld(this, f_IMAGE), new('JcAuthorizationType', ["Image"])),
        set(fld(this, f_DNA), new('JcAuthorizationType', ["DNA"])),
        set(fld(this, f_PRINT), new('JcAuthorizationType', ["Print"])),
        set(fld(this, f_CHIP), new('JcAuthorizationType', ["Chip"]))]).

    
jmethod('JcAuthorizationTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAuthorizationTypeFactory', 'instance'))]).

