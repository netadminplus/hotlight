include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-hotlight
PKG_VERSION:=0.1.0
PKG_RELEASE:=1
PKG_LICENSE:=Proprietary
PKG_MAINTAINER:=HotLight <support@hotlight.io>

LUCI_TITLE:=HotLight Hotspot Management
LUCI_DEPENDS:=+hotlight-core +luci-base +luci-compat
LUCI_DESCRIPTION:=LuCI web interface for HotLight — MikroTik Hotspot equivalent for OpenWrt

include $(TOPDIR)/feeds/luci/luci.mk

$(eval $(call BuildPackage,luci-app-hotlight))
