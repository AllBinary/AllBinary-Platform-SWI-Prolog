% Generated Code Do Not Modify

jclass('JcBasicItemData', 'JObject', [], [f_ITEM = null, f_TOTAL = null, f_ID = null, f_NUMBER = null, f_INBASKETS = null, f_WEIGHT = null, f_NEWORUSED = null, f_SUMMARY = null, f_DISTRIBUTOR = null, f_IDUSEDBYDISTRIBUTOR = null, f_PRODUCEDBY = null, f_PRODUCTIONDATE = null, f_STARTPRODUCTIONDATE = null, f_DESCRIPTION = null, f_KEYWORDS = null, f_CATEGORY = null, f_TYPE = null, f_IMAGE = null, f_SMALLIMAGE = null, f_MEDIUMIMAGE = null, f_LARGEIMAGE = null, f_PRICE = null, f_COMMENT = null, f_CUSTOMS = null, f_DOWNLOADS = null, f_GROUPS = null, f_OPTIONS = null, f_PERMISSIONS = null, f_SPECIALS = null], ['instance' = null], 'org.allbinary.business.user.commerce.inventory.item', class).

jmethod('JcBasicItemData', s, jclinit, [],
    [nop,
        set(sf('JcBasicItemData', 'instance'), new('JcBasicItemData', []))]).

jmethod('JcBasicItemData', s, jnew, [],
    [ret(alloc('JcBasicItemData', jinit_JcBasicItemData, [], false))]).

jmethod('JcBasicItemData', i, jinit_JcBasicItemData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ITEM), "BASICITEM"),
        set(fld(this, f_TOTAL), "BASICITEM_TOTAL"),
        set(fld(this, f_ID), "BASICITEM_ID"),
        set(fld(this, f_NUMBER), "BASICITEM_NUMBER"),
        set(fld(this, f_INBASKETS), "BASICITEM_IN_BASKETS"),
        set(fld(this, f_WEIGHT), "BASICITEM_WEIGHT"),
        set(fld(this, f_NEWORUSED), "BASICITEM_NEW_OR_USED"),
        set(fld(this, f_SUMMARY), "BASICITEM_SUMMARY"),
        set(fld(this, f_DISTRIBUTOR), "BASICITEM_DISTRIBUTOR"),
        set(fld(this, f_IDUSEDBYDISTRIBUTOR), "BASICITEM_IDUSEDBYDISTRIBUTOR"),
        set(fld(this, f_PRODUCEDBY), "BASICITEM_PRODUCEDBY"),
        set(fld(this, f_PRODUCTIONDATE), "BASICITEM_PRODUCTIONDATE"),
        set(fld(this, f_STARTPRODUCTIONDATE), "BASICITEM_STARTPRODUCTIONDATE"),
        set(fld(this, f_DESCRIPTION), "BASICITEM_DESCRIPTION"),
        set(fld(this, f_KEYWORDS), "BASICITEM_KEYWORDS"),
        set(fld(this, f_CATEGORY), "BASICITEM_CATEGORY"),
        set(fld(this, f_TYPE), "BASICITEM_TYPE"),
        set(fld(this, f_IMAGE), "BASICITEM_IMG"),
        set(fld(this, f_SMALLIMAGE), "BASICITEM_SMALL_IMG"),
        set(fld(this, f_MEDIUMIMAGE), "BASICITEM_MEDIUM_IMG"),
        set(fld(this, f_LARGEIMAGE), "BASICITEM_LARGE_IMG"),
        set(fld(this, f_PRICE), "BASICITEM_PRICE"),
        set(fld(this, f_COMMENT), "BASICITEM_COMMENT"),
        set(fld(this, f_CUSTOMS), "BASICITEM_CUSTOMS"),
        set(fld(this, f_DOWNLOADS), "BASICITEM_DOWNLOADS"),
        set(fld(this, f_GROUPS), "BASICITEM_GROUPS"),
        set(fld(this, f_OPTIONS), "BASICITEM_OPTIONS"),
        set(fld(this, f_PERMISSIONS), "BASICITEM_PERMISSIONS"),
        set(fld(this, f_SPECIALS), "BASICITEM_SPECIALS")]).

    
jmethod('JcBasicItemData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicItemData', 'instance'))]).

