#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <uci.h>
#include "hotlight.h"

static void uci_get_str(struct uci_package *pkg, const char *section,
                        const char *option, char *dest, size_t len,
                        const char *fallback)
{
    struct uci_section *s;
    struct uci_option  *o;
    const char         *val = fallback;

    s = uci_lookup_section(pkg->ctx, pkg, section);
    if (s) {
        o = uci_lookup_option(pkg->ctx, s, option);
        if (o && o->type == UCI_TYPE_STRING)
            val = o->v.string;
    }

    if (val)
        strncpy(dest, val, len - 1);
    else
        dest[0] = '\0';
    dest[len - 1] = '\0';
}

static int uci_get_int(struct uci_package *pkg, const char *section,
                       const char *option, int fallback)
{
    struct uci_section *s;
    struct uci_option  *o;

    s = uci_lookup_section(pkg->ctx, pkg, section);
    if (!s) return fallback;

    o = uci_lookup_option(pkg->ctx, s, option);
    if (!o || o->type != UCI_TYPE_STRING) return fallback;

    return atoi(o->v.string);
}

int hl_config_load(struct hl_config *cfg)
{
    struct uci_context *ctx;
    struct uci_package *pkg;
    int ret = HL_ERR;

    memset(cfg, 0, sizeof(*cfg));

    ctx = uci_alloc_context();
    if (!ctx) return HL_ERR;

    if (uci_load(ctx, HOTLIGHT_CONFIG, &pkg) != UCI_OK) {
        fprintf(stderr, "hotlight: failed to load UCI config '%s'\n",
                HOTLIGHT_CONFIG);
        uci_free_context(ctx);
        return HL_ERR;
    }

    /* hotspot section */
    cfg->enabled       = uci_get_int(pkg, UCI_SECTION_HOTSPOT, "enabled", 1);
    cfg->max_clients   = uci_get_int(pkg, UCI_SECTION_HOTSPOT, "max_clients",
                                     HOTLIGHT_MAX_CLIENTS_FREE);
    cfg->session_timeout = uci_get_int(pkg, UCI_SECTION_HOTSPOT,
                                       "session_timeout", 0);
    cfg->idle_timeout  = uci_get_int(pkg, UCI_SECTION_HOTSPOT,
                                     "idle_timeout", 0);

    uci_get_str(pkg, UCI_SECTION_HOTSPOT, "interface",
                cfg->interface, sizeof(cfg->interface), "br-lan");
    uci_get_str(pkg, UCI_SECTION_HOTSPOT, "gateway_name",
                cfg->gateway_name, sizeof(cfg->gateway_name),
                "HotLight Hotspot");

    /* FAS server section */
    cfg->fas_port = uci_get_int(pkg, UCI_SECTION_SERVER, "port",
                                HOTLIGHT_FAS_PORT);
    uci_get_str(pkg, UCI_SECTION_SERVER, "secret",
                cfg->fas_secret, sizeof(cfg->fas_secret),
                "hotlight_default_secret");

    /* Splash page section */
    uci_get_str(pkg, UCI_SECTION_SPLASH, "title",
                cfg->title, sizeof(cfg->title), "Welcome");
    uci_get_str(pkg, UCI_SECTION_SPLASH, "welcome_msg",
                cfg->welcome_msg, sizeof(cfg->welcome_msg),
                "Please log in to access the internet.");
    uci_get_str(pkg, UCI_SECTION_SPLASH, "bg_color",
                cfg->bg_color, sizeof(cfg->bg_color), "#ffffff");
    uci_get_str(pkg, UCI_SECTION_SPLASH, "btn_color",
                cfg->btn_color, sizeof(cfg->btn_color), "#2563eb");

    ret = HL_OK;

    uci_unload(ctx, pkg);
    uci_free_context(ctx);
    return ret;
}

void hl_config_free(struct hl_config *cfg)
{
    memset(cfg, 0, sizeof(*cfg));
}
