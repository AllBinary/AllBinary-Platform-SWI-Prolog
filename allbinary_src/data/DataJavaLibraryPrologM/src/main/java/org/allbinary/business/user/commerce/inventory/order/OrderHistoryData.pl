% Generated Code Do Not Modify

jclass('JcOrderHistoryData', 'JObject', [], [], ['MAXIDLEN' = 0, 'DATEDELTA' = null, 'DATETYPE' = null, 'TYPELONG' = null, 'TYPECAESAR' = null, 'TODATE' = null, 'FROMHOUR' = null, 'FROMDAY' = null, 'FROMMONTH' = null, 'FROMYEAR' = null, 'TOHOUR' = null, 'TODAY' = null, 'TOMONTH' = null, 'TOYEAR' = null, 'ORDERHISTORY' = null, 'SHIPPEDDATE' = null, 'ORDERDATE' = null, 'TRANSDATE' = null, 'CANCELDATE' = null, 'SHIPPEDDATEFORMATTED' = null, 'ORDERDATEFORMATTED' = null, 'TRANSDATEFORMATTED' = null, 'CANCELDATEFORMATTED' = null, 'SUBTOTAL' = null, 'SHIPPINGCOST' = null, 'TAX' = null, 'TOTAL' = null, 'CANCELINFO' = null, 'CANCELTYPE' = null, 'STATUS' = null, 'PREPROCESSINGNAME' = null, 'PROCESSINGNAME' = null, 'CANCELLEDNAME' = null, 'PARTIALLYSHIPPEDNAME' = null, 'SHIPPEDNAME' = null, 'PREPROCESSING' = null, 'PROCESSING' = null, 'CANCELLED' = null, 'PARTIALLYSHIPPED' = null, 'SHIPPED' = null, 'SETSTATUS' = null], 'org.allbinary.business.user.commerce.inventory.order', class).

jmethod('JcOrderHistoryData', s, jclinit, [],
    [nop,
        set(sf('JcOrderHistoryData', 'MAXIDLEN'), 19),
        set(sf('JcOrderHistoryData', 'DATEDELTA'), "DATE_DELTA"),
        set(sf('JcOrderHistoryData', 'DATETYPE'), "DATE_TYPE"),
        set(sf('JcOrderHistoryData', 'TYPELONG'), "TYPE_LONG"),
        set(sf('JcOrderHistoryData', 'TYPECAESAR'), "TYPE_CAESAR"),
        set(sf('JcOrderHistoryData', 'TODATE'), "TO_DATE"),
        set(sf('JcOrderHistoryData', 'FROMHOUR'), "FROM_HOUR"),
        set(sf('JcOrderHistoryData', 'FROMDAY'), "FROM_DAY"),
        set(sf('JcOrderHistoryData', 'FROMMONTH'), "FROM_MONTH"),
        set(sf('JcOrderHistoryData', 'FROMYEAR'), "FROM_YEAR"),
        set(sf('JcOrderHistoryData', 'TOHOUR'), "TO_HOUR"),
        set(sf('JcOrderHistoryData', 'TODAY'), "TO_DAY"),
        set(sf('JcOrderHistoryData', 'TOMONTH'), "TO_MONTH"),
        set(sf('JcOrderHistoryData', 'TOYEAR'), "TO_YEAR"),
        set(sf('JcOrderHistoryData', 'ORDERHISTORY'), "ORDERHISTORY"),
        set(sf('JcOrderHistoryData', 'SHIPPEDDATE'), "ORDERHISTORY_SHIPPED_DATE"),
        set(sf('JcOrderHistoryData', 'ORDERDATE'), "ORDERHISTORY_ORDER_DATE"),
        set(sf('JcOrderHistoryData', 'TRANSDATE'), "ORDERHISTORY_TRANS_DATE"),
        set(sf('JcOrderHistoryData', 'CANCELDATE'), "ORDERHISTORY_CANCEL_DATE"),
        set(sf('JcOrderHistoryData', 'SHIPPEDDATEFORMATTED'), "ORDERHISTORY_SHIPPED_DATE_FORMATTED"),
        set(sf('JcOrderHistoryData', 'ORDERDATEFORMATTED'), "ORDERHISTORY_ORDER_DATE_FORMATTED"),
        set(sf('JcOrderHistoryData', 'TRANSDATEFORMATTED'), "ORDERHISTORY_TRANS_DATE_FORMATTED"),
        set(sf('JcOrderHistoryData', 'CANCELDATEFORMATTED'), "ORDERHISTORY_CANCEL_DATE_FORMATTED"),
        set(sf('JcOrderHistoryData', 'SUBTOTAL'), "ORDERHISTORY_SUB_TOTAL"),
        set(sf('JcOrderHistoryData', 'SHIPPINGCOST'), "ORDERHISTORY_SHIPPING_COST"),
        set(sf('JcOrderHistoryData', 'TAX'), "ORDERHISTORY_TAX"),
        set(sf('JcOrderHistoryData', 'TOTAL'), "ORDERHISTORY_TOTAL"),
        set(sf('JcOrderHistoryData', 'CANCELINFO'), "ORDERHISTORY_CANCEL_INFO"),
        set(sf('JcOrderHistoryData', 'CANCELTYPE'), "ORDERHISTORY_CANCEL_TYPE"),
        set(sf('JcOrderHistoryData', 'STATUS'), "ORDERHISTORY_STATUS"),
        set(sf('JcOrderHistoryData', 'PREPROCESSINGNAME'), "PREPROCESSING"),
        set(sf('JcOrderHistoryData', 'PROCESSINGNAME'), "PROCESSING"),
        set(sf('JcOrderHistoryData', 'CANCELLEDNAME'), "CANCELLED"),
        set(sf('JcOrderHistoryData', 'PARTIALLYSHIPPEDNAME'), "PARTIALLYSHIPPED"),
        set(sf('JcOrderHistoryData', 'SHIPPEDNAME'), "SHIPPED"),
        set(sf('JcOrderHistoryData', 'PREPROCESSING'), "Order Preprocessing"),
        set(sf('JcOrderHistoryData', 'PROCESSING'), "Order Processing"),
        set(sf('JcOrderHistoryData', 'CANCELLED'), "Order Cancelled"),
        set(sf('JcOrderHistoryData', 'PARTIALLYSHIPPED'), "Order Partially Shipped"),
        set(sf('JcOrderHistoryData', 'SHIPPED'), "Order Shipped"),
        set(sf('JcOrderHistoryData', 'SETSTATUS'), "Set Status")]).

jmethod('JcOrderHistoryData', s, jnew, [],
    [ret(alloc('JcOrderHistoryData', jinit_JcOrderHistoryData, [], false))]).

jmethod('JcOrderHistoryData', i, jinit_JcOrderHistoryData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

