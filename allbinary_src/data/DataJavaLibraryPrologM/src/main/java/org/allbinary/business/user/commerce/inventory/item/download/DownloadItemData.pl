% Generated Code Do Not Modify

jclass('JcDownloadItemData', 'JObject', [], [], ['NAME' = null, 'ID' = null, 'SYSTEM' = null, 'PLATFORM' = null, 'SPECIAL_NAME' = null, 'VERSION' = null, 'CHANGES' = null, 'LICENSE_FILE' = null, 'FILE' = null, 'EXTRA_FILES' = null, 'SIZE' = null, 'VALID_TIME' = null, 'VALID_TIME_YEARS' = null, 'VALID_TIME_MONTHS' = null, 'VALID_TIME_DAYS' = null, 'VALID_TIME_HOURS' = null, 'VALID_TIME_MINUTES' = null, 'VALID_TIME_SECONDS' = null, 'RETRIES' = null], 'org.allbinary.business.user.commerce.inventory.item.download', class).

jmethod('JcDownloadItemData', s, jclinit, [],
    [nop,
        set(sf('JcDownloadItemData', 'NAME'), "DOWNLOADITEM_NAME"),
        set(sf('JcDownloadItemData', 'ID'), "DOWNLOADITEM_ID"),
        set(sf('JcDownloadItemData', 'SYSTEM'), "DOWNLOADITEM_SYSTEM"),
        set(sf('JcDownloadItemData', 'PLATFORM'), "DOWNLOADITEM_PLATFORM"),
        set(sf('JcDownloadItemData', 'SPECIAL_NAME'), "DOWNLOADITEM_SPECIAL_NAME"),
        set(sf('JcDownloadItemData', 'VERSION'), "DOWNLOADITEM_VERSION"),
        set(sf('JcDownloadItemData', 'CHANGES'), "DOWNLOADITEM_CHANGES"),
        set(sf('JcDownloadItemData', 'LICENSE_FILE'), "DOWNLOADITEM_LICENSE_FILE"),
        set(sf('JcDownloadItemData', 'FILE'), "DOWNLOADITEM_FILE"),
        set(sf('JcDownloadItemData', 'EXTRA_FILES'), "DOWNLOADITEM_EXTRA_FILES"),
        set(sf('JcDownloadItemData', 'SIZE'), "DOWNLOADITEM_SIZE"),
        set(sf('JcDownloadItemData', 'VALID_TIME'), "DOWNLOADITEM_VALID_TIME"),
        set(sf('JcDownloadItemData', 'VALID_TIME_YEARS'), "DOWNLOADITEM_VALID_TIME_YEAR"),
        set(sf('JcDownloadItemData', 'VALID_TIME_MONTHS'), "DOWNLOADITEM_VALID_TIME_MONTH"),
        set(sf('JcDownloadItemData', 'VALID_TIME_DAYS'), "DOWNLOADITEM_VALID_TIME_DAY"),
        set(sf('JcDownloadItemData', 'VALID_TIME_HOURS'), "DOWNLOADITEM_VALID_TIME_HOUR"),
        set(sf('JcDownloadItemData', 'VALID_TIME_MINUTES'), "DOWNLOADITEM_VALID_TIME_MINUTES"),
        set(sf('JcDownloadItemData', 'VALID_TIME_SECONDS'), "DOWNLOADITEM_VALID_TIME_SECONDS"),
        set(sf('JcDownloadItemData', 'RETRIES'), "DOWNLOADITEM_RETRIES")]).

jmethod('JcDownloadItemData', s, jnew, [],
    [ret(alloc('JcDownloadItemData', jinit_JcDownloadItemData, [], false))]).

jmethod('JcDownloadItemData', i, jinit_JcDownloadItemData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

