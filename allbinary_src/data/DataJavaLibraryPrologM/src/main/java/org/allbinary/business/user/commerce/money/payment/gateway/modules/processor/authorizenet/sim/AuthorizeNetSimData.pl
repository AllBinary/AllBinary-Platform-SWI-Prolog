% Generated Code Do Not Modify

jclass('JcAuthorizeNetSimData', 'JObject', [], [], ['X_FP_HASH' = null, 'X_FP_SEQUENCE' = null, 'X_FP_TIMESTAMP' = null, 'X_SHOW_FORM' = null, 'X_HEADER_HTML_PAYMENT_FORM' = null, 'X_FOOTER_HTML_PAYMENT_FORM' = null, 'X_HEADER_HTML_RECEIPT' = null, 'X_FOOTER_HTML_RECEIPT' = null, 'X_RECEIPT_LINK_TEXT' = null, 'X_RECEIPT_LINK_URL' = null, 'X_LOGO_URL' = null, 'X_BACKGROUND_URL' = null, 'X_COLOR_BACKGROUND' = null, 'X_COLOR_LINK' = null, 'X_COLOR_TEXT' = null, 'X_RELAY_URL' = null], 'org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim', class).

jmethod('JcAuthorizeNetSimData', s, jclinit, [],
    [nop,
        set(sf('JcAuthorizeNetSimData', 'X_FP_HASH'), "x_fp_hash"),
        set(sf('JcAuthorizeNetSimData', 'X_FP_SEQUENCE'), "x_fp_sequence"),
        set(sf('JcAuthorizeNetSimData', 'X_FP_TIMESTAMP'), "x_fp_timestamp"),
        set(sf('JcAuthorizeNetSimData', 'X_SHOW_FORM'), "x_show_form"),
        set(sf('JcAuthorizeNetSimData', 'X_HEADER_HTML_PAYMENT_FORM'), "x_header_html_payment_form"),
        set(sf('JcAuthorizeNetSimData', 'X_FOOTER_HTML_PAYMENT_FORM'), "x_footer_html_payment_form"),
        set(sf('JcAuthorizeNetSimData', 'X_HEADER_HTML_RECEIPT'), "x_header_html_receipt"),
        set(sf('JcAuthorizeNetSimData', 'X_FOOTER_HTML_RECEIPT'), "x_footer_html_receipt"),
        set(sf('JcAuthorizeNetSimData', 'X_RECEIPT_LINK_TEXT'), "x_receipt_link_text"),
        set(sf('JcAuthorizeNetSimData', 'X_RECEIPT_LINK_URL'), "x_receipt_link_url"),
        set(sf('JcAuthorizeNetSimData', 'X_LOGO_URL'), "x_logo_url"),
        set(sf('JcAuthorizeNetSimData', 'X_BACKGROUND_URL'), "x_background_url"),
        set(sf('JcAuthorizeNetSimData', 'X_COLOR_BACKGROUND'), "x_color_background"),
        set(sf('JcAuthorizeNetSimData', 'X_COLOR_LINK'), "x_color_link"),
        set(sf('JcAuthorizeNetSimData', 'X_COLOR_TEXT'), "x_color_text"),
        set(sf('JcAuthorizeNetSimData', 'X_RELAY_URL'), "x_relay_url")]).

    
jmethod('JcAuthorizeNetSimData', s, jnew, [],
    [ret(alloc('JcAuthorizeNetSimData', jinit_JcAuthorizeNetSimData, [], false))]).

jmethod('JcAuthorizeNetSimData', i, jinit_JcAuthorizeNetSimData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

