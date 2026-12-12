% Generated Code Do Not Modify

jclass('JcCompoundTransform', 'JcAbTransformer', [], [f_logUtil_CompoundTransform = null, f_abeClientInformation = null], [], 'views.compound', class).

jmethod('JcCompoundTransform', s, jclinit, [],
    [nop,
        do(scall('JcAbTransformer', jclinit, []))]).

    
jmethod('JcCompoundTransform', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcCompoundTransform', jinit_JcCompoundTransform, [l_transformInfoInterface], false))]).

jmethod('JcCompoundTransform', i, jinit_JcCompoundTransform, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcAbTransformer', jinit_JcAbTransformer, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_CompoundTransform), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        do(send(this, jm_setURIResolver, [new('JcStoreUriResolver', [send(this, jm_getTransformInfoInterface, []), send(this, jm_getURIResolver, [])])])),
        local(l_objectConfig, new('JcCompoundContextTransformInfoObjectConfig', [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, []), send(send(send(this, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, []), jm_toXmlDoc, [])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_CompoundTransform), jm_putF, [cat(str(jesc("\\nObjectConfig: \\n")), str(send(l_objectConfig, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        local(l_templateInputStream, send(l_objectConfig, jm_createInputStream, [])),
        do(send(this, jm_setInputStream, [l_templateInputStream]))]).

