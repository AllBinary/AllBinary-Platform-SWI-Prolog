% Generated Code Do Not Modify

jclass('JcTaxModuleInterface', 'JObject', [], [], [], 'org.allbinary.business.user.commerce.money.tax.modules', interface).

jmethod('JcTaxModuleInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcTaxModuleInterface', i, jm_getTaxRate, [l_streetAddress, l_storeFrontInterface],
    [abstract('JcTaxModuleInterface.getTaxRate')]).

    
jmethod('JcTaxModuleInterface', i, jm_isValid, [l_streetAddress, l_storeFrontInterface],
    [abstract('JcTaxModuleInterface.isValid')]).

