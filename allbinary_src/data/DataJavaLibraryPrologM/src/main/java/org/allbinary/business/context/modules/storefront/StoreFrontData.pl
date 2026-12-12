% Generated Code Do Not Modify

jclass('JcStoreFrontData', 'JObject', [], [f_CANCEL = null, f_SELECT = null, f_INSTALL = null, f_INSTALL_COMPLETE = null, f_NAME = null, f_CURRENTHOSTNAME = null, f_CURRENTHOSTNAMEPATH = null, f_CURRENTHOMEHOSTNAME = null, f_CURRENTHOMEHOSTNAMEPATH = null, f_HOMEHOSTNAME = null, f_HOMEHOSTNAMEPATH = null, f_HOSTNAME = null, f_HOSTNAMEPATH = null, f_TESTHOMEHOSTNAME = null, f_TESTHOMEHOSTNAMEPATH = null, f_TESTHOSTNAME = null, f_TESTHOSTNAMEPATH = null, f_IMAGEPATH = null, f_STATICPATH = null, f_CATEGORYPATH = null, f_INVENTORYCONTROL = null, f_CONFIGURATION = null, f_SUBSTORES = null, f_TAGLOCATION = null, f_PACKAGELOCATION = null, f_FTP = null, f_FTPPATH = null, f_FTPUSERNAME = null, f_FTPPASSWORD = null, f_TESTFTP = null, f_TESTFTPPATH = null, f_TESTFTPUSERNAME = null, f_TESTFTPPASSWORD = null, f_SELECTSTORENAME = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront', class).

jmethod('JcStoreFrontData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontData', 'instance'), new('JcStoreFrontData', []))]).

jmethod('JcStoreFrontData', s, jnew, [],
    [ret(alloc('JcStoreFrontData', jinit_JcStoreFrontData, [], false))]).

jmethod('JcStoreFrontData', i, jinit_JcStoreFrontData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CANCEL), "Cancel Store Front"),
        set(fld(this, f_SELECT), "Select Store Front"),
        set(fld(this, f_INSTALL), "Install Store Front"),
        set(fld(this, f_INSTALL_COMPLETE), "Install Store Front Complete"),
        set(fld(this, f_NAME), "STOREFRONT_NAME"),
        set(fld(this, f_CURRENTHOSTNAME), "STOREFRONT_CURRENTHOSTNAME"),
        set(fld(this, f_CURRENTHOSTNAMEPATH), "STOREFRONT_CURRENTHOSTNAMEPATH"),
        set(fld(this, f_CURRENTHOMEHOSTNAME), "STOREFRONT_CURRENTHOMEHOSTNAME"),
        set(fld(this, f_CURRENTHOMEHOSTNAMEPATH), "STOREFRONT_CURRENTHOMEHOSTNAMEPATH"),
        set(fld(this, f_HOMEHOSTNAME), "STOREFRONT_HOMEHOSTNAME"),
        set(fld(this, f_HOMEHOSTNAMEPATH), "STOREFRONT_HOMEHOSTNAMEPATH"),
        set(fld(this, f_HOSTNAME), "STOREFRONT_HOSTNAME"),
        set(fld(this, f_HOSTNAMEPATH), "STOREFRONT_HOSTNAMEPATH"),
        set(fld(this, f_TESTHOMEHOSTNAME), "STOREFRONT_TESTHOMEHOSTNAME"),
        set(fld(this, f_TESTHOMEHOSTNAMEPATH), "STOREFRONT_TESTHOMEHOSTNAMEPATH"),
        set(fld(this, f_TESTHOSTNAME), "STOREFRONT_TESTHOSTNAME"),
        set(fld(this, f_TESTHOSTNAMEPATH), "STOREFRONT_TESTHOSTNAMEPATH"),
        set(fld(this, f_IMAGEPATH), "STOREFRONT_IMAGEPATH"),
        set(fld(this, f_STATICPATH), "STOREFRONT_STATICPATH"),
        set(fld(this, f_CATEGORYPATH), "STOREFRONT_CATEGORYPATH"),
        set(fld(this, f_INVENTORYCONTROL), "STOREFRONT_INVENTORYCONTROL"),
        set(fld(this, f_CONFIGURATION), "STOREFRONT_CONFIGURATION"),
        set(fld(this, f_SUBSTORES), "STOREFRONT_SUBSTORES"),
        set(fld(this, f_TAGLOCATION), "STOREFRONT_TAGLOCATION"),
        set(fld(this, f_PACKAGELOCATION), "STOREFRONT_PACKAGELOCATION"),
        set(fld(this, f_FTP), "STOREFRONT_FTP"),
        set(fld(this, f_FTPPATH), "STOREFRONT_FTPPATH"),
        set(fld(this, f_FTPUSERNAME), "STOREFRONT_FTPUSERNAME"),
        set(fld(this, f_FTPPASSWORD), "STOREFRONT_FTPPASSWORD"),
        set(fld(this, f_TESTFTP), "STOREFRONT_TESTFTP"),
        set(fld(this, f_TESTFTPPATH), "STOREFRONT_TESTFTPPATH"),
        set(fld(this, f_TESTFTPUSERNAME), "STOREFRONT_TESTFTPUSERNAME"),
        set(fld(this, f_TESTFTPPASSWORD), "STOREFRONT_TESTFTPPASSWORD"),
        set(fld(this, f_SELECTSTORENAME), "STOREFRONT_SELECTSTORENAME")]).

    
jmethod('JcStoreFrontData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontData', 'instance'))]).

