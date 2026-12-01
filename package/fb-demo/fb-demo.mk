FB_DEMO_VERSION = 1.0
FB_DEMO_SITE = $(BR2_EXTERNAL_TS7100Z_PATH)/package/fb-demo/src
FB_DEMO_SITE_METHOD = local

$(eval $(cmake-package))
