% Generated Code Do Not Modify

jclass('JcPermissionItemData', 'JObject', [], [], ['WHO' = null, 'WHAT' = null, 'TYPE' = null, 'START_TIME' = null, 'END_TIME' = null, 'REMOTE_ADDR' = null], 'org.allbinary.business.user.commerce.inventory.item.permission', class).

jmethod('JcPermissionItemData', s, jclinit, [],
    [nop,
        set(sf('JcPermissionItemData', 'WHO'), "PERMISSIONSITEM_WHO"),
        set(sf('JcPermissionItemData', 'WHAT'), "PERMISSIONSITEM_WHAT"),
        set(sf('JcPermissionItemData', 'TYPE'), "PERMISSIONSITEM_TYPE"),
        set(sf('JcPermissionItemData', 'START_TIME'), "PERMISSIONSITEM_START_TIME"),
        set(sf('JcPermissionItemData', 'END_TIME'), "PERMISSIONSITEM_END_TIME"),
        set(sf('JcPermissionItemData', 'REMOTE_ADDR'), "PERMISSIONSITEM_REMOTE_ADDR")]).

jmethod('JcPermissionItemData', s, jnew, [],
    [ret(alloc('JcPermissionItemData', jinit_JcPermissionItemData, [], false))]).

jmethod('JcPermissionItemData', i, jinit_JcPermissionItemData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

