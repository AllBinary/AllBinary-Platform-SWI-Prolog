% Generated Code Do Not Modify

jclass('JcBundleContext', 'JObject', [], [], [], 'org.osgi.framework', interface).

jmethod('JcBundleContext', s, jclinit, [],
    [nop]).

    
jmethod('JcBundleContext', i, jm_getBundles, [],
    [abstract('JcBundleContext.getBundles')]).

    
jmethod('JcBundleContext', i, jm_installBundle, [l_location],
    [abstract('JcBundleContext.installBundle')]).

    
jmethod('JcBundleContext', i, jm_registerService, [l_clazz, l_service, l_properties],
    [abstract('JcBundleContext.registerService')]).

    
jmethod('JcBundleContext', i, jm_getService, [l_reference],
    [abstract('JcBundleContext.getService')]).

    
jmethod('JcBundleContext', i, jm_getServiceReferences, [l_clazz, l_filter],
    [abstract('JcBundleContext.getServiceReferences')]).

    
jmethod('JcBundleContext', i, jm_getServiceReference, [l_clazz],
    [abstract('JcBundleContext.getServiceReference')]).

