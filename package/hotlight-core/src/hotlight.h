#ifndef HOTLIGHT_H
#define HOTLIGHT_H

#define HOTLIGHT_VERSION     "0.1.0"
#define HOTLIGHT_PID_FILE    "/var/run/hs-daemon.pid"
#define HOTLIGHT_STATE_DIR   "/var/hotlight"
#define HOTLIGHT_SESSION_DB  "/var/hotlight/sessions.db"
#define HOTLIGHT_CONFIG      "hotlight"
#define HOTLIGHT_FAS_PORT    2050
#define HOTLIGHT_MAX_CLIENTS_FREE  5

/* UCI config section names */
#define UCI_SECTION_HOTSPOT  "hotspot"
#define UCI_SECTION_SPLASH   "page"
#define UCI_SECTION_SERVER   "fas"

/* Return codes */
#define HL_OK       0
#define HL_ERR     -1
#define HL_DENY    -2

struct hl_config {
    int   enabled;
    char  interface[32];
    char  gateway_name[128];
    int   max_clients;        /* 0 = unlimited (paid), 5 = free tier */
    int   fas_port;
    char  fas_secret[64];
    int   session_timeout;    /* seconds, 0 = unlimited */
    int   idle_timeout;       /* seconds, 0 = disabled */

    /* Splash page settings */
    char  title[128];
    char  welcome_msg[256];
    char  bg_color[16];
    char  btn_color[16];
};

/* config.c */
int  hl_config_load(struct hl_config *cfg);
void hl_config_free(struct hl_config *cfg);

/* main.c */
void hl_signal_handler(int sig);
int  hl_daemonize(void);
void hl_write_pid(void);

#endif /* HOTLIGHT_H */
