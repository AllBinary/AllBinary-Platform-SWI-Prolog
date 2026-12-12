% Generated Code Do Not Modify

jclass('JcXmlOptionItemData', 'JObject', [], [], ['XML_FILE_STATUS' = null, 'OPTION_XML_FILE' = null], 'org.allbinary.business.user.commerce.inventory.item.option', class).

jmethod('JcXmlOptionItemData', s, jclinit, [],
    [nop,
        set(sf('JcXmlOptionItemData', 'XML_FILE_STATUS'), "XMLOPTIONITEM_XML_FILE_STATUS"),
        set(sf('JcXmlOptionItemData', 'OPTION_XML_FILE'), "XMLOPTIONITEM_OPTION_XML_FILE")]).

jmethod('JcXmlOptionItemData', s, jnew, [],
    [ret(alloc('JcXmlOptionItemData', jinit_JcXmlOptionItemData, [], false))]).

jmethod('JcXmlOptionItemData', i, jinit_JcXmlOptionItemData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

