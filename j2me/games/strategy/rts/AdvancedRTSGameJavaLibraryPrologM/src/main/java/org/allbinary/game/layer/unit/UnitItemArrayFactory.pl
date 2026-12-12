% Generated Code Do Not Modify

jclass('JcUnitItemArrayFactory', 'JObject', ['JcItemArraySingletonFactoryInterface'], [f_commonSeps = null, f_basicColor = null, f_resources = null], ['ITEMS' = null], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnitItemArrayFactory', s, jclinit, [],
    [nop,
        set(sf('JcUnitItemArrayFactory', 'ITEMS'), fld(scall('JcCustomItemUtil', jm_getInstance, []), f_CUSTOM_ITEM_ARRAY))]).

    
jmethod('JcUnitItemArrayFactory', s, jnew, [l_resources],
    [ret(alloc('JcUnitItemArrayFactory', jinit_JcUnitItemArrayFactory, [l_resources], false))]).

jmethod('JcUnitItemArrayFactory', i, jinit_JcUnitItemArrayFactory, [l_resources],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        set(fld(this, f_resources), l_resources)]).

    
jmethod('JcUnitItemArrayFactory', i, jm_createFlagItem, [l_flagResources, l_layerInterfaceFactoryInterface],
    [nop,
        local(l_name, fld(l_flagResources, f_NAME)),
        local(l_index, send(l_name, jm_indexOf, [fld(fld(this, f_commonSeps), f_SPACE)])),
        if(cmp(ge, l_index, 0), [
            set(l_name, send(l_name, jm_substring, [l_index]))], []),
        ret(send(this, jm_createNamedFlagItem, [l_flagResources, l_name, l_layerInterfaceFactoryInterface]))]).

    
jmethod('JcUnitItemArrayFactory', i, jm_createNamedFlagItem, [l_flagResources, l_name, l_layerInterfaceFactoryInterface],
    [nop,
        local(l_IMAGE_CACHE, scall('JcGameFeatureImageCacheFactory', jm_getInstance, [])),
        local(l_image, send(l_IMAGE_CACHE, jm_getWithKey, [fld(l_flagResources, f_RESOURCE_ICON)])),
        local(l_item, new('JcLayerInterfaceFactoryImageItem', [l_name, l_image, sf('JcLcduiImageItem', 'LAYOUT_DEFAULT'), fld(l_flagResources, f_NAME), fld(this, f_basicColor), arr([new('JcRTSLayerTextAnimation', [fld(scall('JcRTSGameStrings', jm_getInstance, []), f_DRAGGABLE), l_image])]), l_layerInterfaceFactoryInterface])),
        ret(l_item)]).

    
jmethod('JcUnitItemArrayFactory', i, jm_getItems, [],
    [nop,
        ret(sf('JcUnitItemArrayFactory', 'ITEMS'))]).

    
jmethod('JcUnitItemArrayFactory', i, jm_getResources, [],
    [nop,
        ret(fld(this, f_resources))]).

    
jmethod('JcUnitItemArrayFactory', i, jm_indexOf, [l_basicGameResources],
    [nop,
        for([local(l_index, bin(i, sub, alen(fld(this, f_resources)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(eq(idx(fld(this, f_resources), l_index), l_basicGameResources), [
                ret(l_index)], [])]),
        ret(neg(i, 1))]).

