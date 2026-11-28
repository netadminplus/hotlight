include $(TOPDIR)/rules.mk

PKG_NAME:=hotlight-core
PKG_VERSION:=0.1.0
PKG_RELEASE:=1

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)
PKG_LICENSE:=Proprietary
PKG_MAINTAINER:=HotLight <support@hotlight.io>

include $(INCLUDE_DIR)/package.mk

define Package/hotlight-core
	SECTION:=net
	CATEGORY:=Network
	SUBMENU:=Hotspot
	TITLE:=HotLight Hotspot Core
	DEPENDS:=+opennds +uhttpd +lua +libuci-lua +iptables +kmod-ipt-conntrack +kmod-ipt-nat +tc +jsonfilter
	URL:=https://hotlight.io
endef

define Package/hotlight-core/description
	HotLight is a MikroTik Hotspot-equivalent captive portal for OpenWrt.
	Provides local user management, bandwidth limiting, session control,
	walled garden, and a web-based management interface.
	Free tier: 5 concurrent clients. License key required for unlimited clients.
endef

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	$(CP) ./src/* $(PKG_BUILD_DIR)/
endef

define Build/Configure
endef

define Build/Compile
	$(MAKE) -C $(PKG_BUILD_DIR) \
		CC="$(TARGET_CC)" \
		CFLAGS="$(TARGET_CFLAGS) -Wall -Wextra -I$(STAGING_DIR)/usr/include" \
		LDFLAGS="$(TARGET_LDFLAGS) -luci"
endef

define Package/hotlight-core/install
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/hs-daemon $(1)/usr/sbin/hs-daemon

	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) ./files/usr/bin/hotlight-ctl $(1)/usr/bin/hotlight-ctl

	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/etc/init.d/hotlight $(1)/etc/init.d/hotlight

	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/etc/config/hotlight $(1)/etc/config/hotlight

	$(INSTALL_DIR) $(1)/etc/hotlight/splash/cgi-bin
	# Install lib files (auth.lua + fas.sh)
	$(INSTALL_DIR) $(1)/etc/hotlight/lib
	$(INSTALL_DATA) ./files/etc/hotlight/lib/auth.lua $(1)/etc/hotlight/lib/auth.lua
	$(INSTALL_BIN)  ./files/etc/hotlight/lib/fas.sh   $(1)/etc/hotlight/lib/fas.sh
endef

define Package/hotlight-core/postinst
#!/bin/sh
[ -n "$${IPKG_INSTROOT}" ] && exit 0
/etc/init.d/hotlight enable
echo "HotLight installed. Open LuCI > Services > HotLight to configure."
exit 0
endef

define Package/hotlight-core/prerm
#!/bin/sh
[ -n "$${IPKG_INSTROOT}" ] && exit 0
/etc/init.d/hotlight stop
/etc/init.d/hotlight disable
exit 0
endef

$(eval $(call BuildPackage,hotlight-core))
