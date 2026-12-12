% Generated Code Do Not Modify

jclass('JcAdvertisementAreaConstraints', 'JObject', ['JcAdvertisementAreaConstraintsInterface'], [f_displayInBrowserContraintsInterface = null, f_twoDimensionConstraintsInterface = null], [], 'org.allbinary.business.advertisement.area', class).

jmethod('JcAdvertisementAreaConstraints', s, jclinit, [],
    [nop]).

    
jmethod('JcAdvertisementAreaConstraints', s, jnew, [l_document],
    [ret(alloc('JcAdvertisementAreaConstraints', jinit_JcAdvertisementAreaConstraints, [l_document], false))]).

jmethod('JcAdvertisementAreaConstraints', i, jinit_JcAdvertisementAreaConstraints, [l_document],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_node, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcAdvertisementAreaData', jm_getInstance, []), f_NAME), send(l_document, jm_getChildNodes, [])])),
        set(fld(this, f_displayInBrowserContraintsInterface), new('JcDisplayInBrowserContraints', [l_node])),
        set(fld(this, f_twoDimensionConstraintsInterface), new('JcTwoDimensionalConstraint', [l_node]))]).

    
jmethod('JcAdvertisementAreaConstraints', i, jm_setDisplayInBrowserContraints, [l_displayInBrowserContraintsInterface],
    [nop,
        set(fld(this, f_displayInBrowserContraintsInterface), l_displayInBrowserContraintsInterface)]).

    
jmethod('JcAdvertisementAreaConstraints', i, jm_getTwoDimensionContraints, [l_twoDimensionConstraintsInterface],
    [nop,
        set(fld(this, f_twoDimensionConstraintsInterface), l_twoDimensionConstraintsInterface)]).

    
jmethod('JcAdvertisementAreaConstraints', i, jm_getDisplayInBrowserContraints, [],
    [nop,
        ret(fld(this, f_displayInBrowserContraintsInterface))]).

    
jmethod('JcAdvertisementAreaConstraints', i, jm_getTwoDimensionContraints, [],
    [nop,
        ret(fld(this, f_twoDimensionConstraintsInterface))]).

