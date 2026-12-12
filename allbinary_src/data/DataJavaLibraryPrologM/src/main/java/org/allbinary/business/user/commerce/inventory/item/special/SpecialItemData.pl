% Generated Code Do Not Modify

jclass('JcSpecialItemData', 'JObject', [], [], ['START_TIME' = null, 'END_TIME' = null], 'org.allbinary.business.user.commerce.inventory.item.special', class).

jmethod('JcSpecialItemData', s, jclinit, [],
    [nop,
        set(sf('JcSpecialItemData', 'START_TIME'), "SPECIALITEM_START_TIME"),
        set(sf('JcSpecialItemData', 'END_TIME'), "SPECIALITEM_END_TIME")]).

jmethod('JcSpecialItemData', s, jnew, [],
    [ret(alloc('JcSpecialItemData', jinit_JcSpecialItemData, [], false))]).

jmethod('JcSpecialItemData', i, jinit_JcSpecialItemData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

