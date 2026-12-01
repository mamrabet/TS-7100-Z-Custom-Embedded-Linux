FB_DEMO_VERSION = 1.0
FB_DEMO_SITE = $(BR2_EXTERNAL_TS7100Z_PATH)/package/fb-demo/src
FB_DEMO_SITE_METHOD = local

define FB_DEMO_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) $(@D)/fb-demo.c -o $(@D)/fb-demo
endef

define FB_DEMO_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/fb-demo $(TARGET_DIR)/usr/bin/fb-demo
endef

$(eval $(generic-package))
