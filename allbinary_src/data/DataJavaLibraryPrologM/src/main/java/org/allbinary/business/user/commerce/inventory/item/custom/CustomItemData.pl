% Generated Code Do Not Modify

jclass('JcCustomItemData', 'JObject', [], [], ['PACKAGE' = null], 'org.allbinary.business.user.commerce.inventory.item.custom', class).

jmethod('JcCustomItemData', s, jclinit, [],
    [nop,
        set(sf('JcCustomItemData', 'PACKAGE'), "CUSTOMITEM_PACKAGE")]).

jmethod('JcCustomItemData', s, jnew, [],
    [ret(alloc('JcCustomItemData', jinit_JcCustomItemData, [], false))]).

jmethod('JcCustomItemData', i, jinit_JcCustomItemData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

