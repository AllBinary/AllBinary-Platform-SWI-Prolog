% Generated Code Do Not Modify

jclass('JcAdvancedRTSLayerFormFactory', 'JcRTSLayerFormFactory', [], [f_logUtil = null, f_scrollSelectionForm = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAdvancedRTSLayerFormFactory', s, jclinit, [],
    [nop,
        do(scall('JcRTSLayerFormFactory', jclinit, []))]).

    
jmethod('JcAdvancedRTSLayerFormFactory', s, jnew, [l_label, l_itemArrayFactoryInterface],
    [ret(alloc('JcAdvancedRTSLayerFormFactory', jinit_JcAdvancedRTSLayerFormFactory, [l_label, l_itemArrayFactoryInterface], false))]).

jmethod('JcAdvancedRTSLayerFormFactory', i, jinit_JcAdvancedRTSLayerFormFactory, [l_label, l_itemArrayFactoryInterface],
    [nop,
        do(nv(this, 'JcRTSLayerFormFactory', jinit_JcRTSLayerFormFactory, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_scrollSelectionForm, scall('JcScrollSelectionForm', jm_getNullScrollSelectionForm, [])),
        try([
            local(l_items, send(l_itemArrayFactoryInterface, jm_getItems, [])),
            set(l_scrollSelectionForm, scall('JcRTSScrollSelectionFormFactory', jm_getInstance, [l_label, l_items]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none),
        set(fld(this, f_scrollSelectionForm), l_scrollSelectionForm)]).

    
jmethod('JcAdvancedRTSLayerFormFactory', i, jm_getInstance, [l_rtsLayer],
    [nop,
        if(any([and(ne(l_rtsLayer, null), not(inst(l_rtsLayer, 'JcRTSLayer')))]), [ret(sup(this, 'JcRTSLayerFormFactory', jm_getInstance, [l_rtsLayer]))], []),
        ret(fld(this, f_scrollSelectionForm))]).

