#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <signal.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <fcntl.h>
#include <errno.h>
#include "hotlight.h"

static volatile int running = 1;
static struct hl_config g_cfg;

void hl_signal_handler(int sig)
{
    if (sig == SIGTERM || sig == SIGINT) {
        running = 0;
    } else if (sig == SIGHUP) {
        /* Reload config on HUP */
        hl_config_free(&g_cfg);
        hl_config_load(&g_cfg);
        fprintf(stderr, "hotlight: config reloaded\n");
    }
}

void hl_write_pid(void)
{
    FILE *f = fopen(HOTLIGHT_PID_FILE, "w");
    if (!f) return;
    fprintf(f, "%d\n", getpid());
    fclose(f);
}

int hl_daemonize(void)
{
    pid_t pid;

    pid = fork();
    if (pid < 0) return HL_ERR;
    if (pid > 0) exit(EXIT_SUCCESS); /* parent exits */

    if (setsid() < 0) return HL_ERR;

    /* redirect stdio to /dev/null */
    int fd = open("/dev/null", O_RDWR);
    if (fd >= 0) {
        dup2(fd, STDIN_FILENO);
        dup2(fd, STDOUT_FILENO);
        dup2(fd, STDERR_FILENO);
        if (fd > 2) close(fd);
    }

    return HL_OK;
}

static void setup_state_dir(void)
{
    mkdir(HOTLIGHT_STATE_DIR, 0750);
}

static void configure_opennds(const struct hl_config *cfg)
{
    char cmd[512];

    /* Write openNDS UCI config based on our settings */
    snprintf(cmd, sizeof(cmd),
        "uci set opennds.@opennds[0].gatewayinterface='%s'",
        cfg->interface);
    system(cmd);

    snprintf(cmd, sizeof(cmd),
        "uci set opennds.@opennds[0].fasport='%d'",
        cfg->fas_port);
    system(cmd);

    snprintf(cmd, sizeof(cmd),
        "uci set opennds.@opennds[0].faskey='%s'",
        cfg->fas_secret);
    system(cmd);

    snprintf(cmd, sizeof(cmd),
        "uci set opennds.@opennds[0].fasspath='/'");
    system(cmd);

    snprintf(cmd, sizeof(cmd),
        "uci set opennds.@opennds[0].gatewayname='%s'",
        cfg->gateway_name);
    system(cmd);

    if (cfg->session_timeout > 0) {
        snprintf(cmd, sizeof(cmd),
            "uci set opennds.@opennds[0].sessiontimeout='%d'",
            cfg->session_timeout);
        system(cmd);
    }

    if (cfg->idle_timeout > 0) {
        snprintf(cmd, sizeof(cmd),
            "uci set opennds.@opennds[0].idletimeout='%d'",
            cfg->idle_timeout);
        system(cmd);
    }

    system("uci set opennds.@opennds[0].fasremoteip='127.0.0.1'");
    system("uci commit opennds");
}

static void start_fas_server(const struct hl_config *cfg)
{
    char cmd[512];

    /* Start uhttpd on FAS port to serve splash page and handle auth */
    snprintf(cmd, sizeof(cmd),
        "uhttpd -p 127.0.0.1:%d "
        "-h /etc/hotlight/splash "
        "-l /etc/hotlight/splash "
        "-L /etc/hotlight/lib/fas.lua "
        "-f -T 30 -t 60 &",
        cfg->fas_port);
    system(cmd);
}

static void start_opennds(void)
{
    system("/etc/init.d/opennds restart 2>/dev/null || opennds start 2>/dev/null");
}

static void stop_opennds(void)
{
    system("opennds stop 2>/dev/null");
}

static void stop_fas_server(const struct hl_config *cfg)
{
    char cmd[128];
    snprintf(cmd, sizeof(cmd),
        "kill $(cat /var/run/uhttpd-hotlight.pid 2>/dev/null) 2>/dev/null");
    system(cmd);
}

int main(int argc, char *argv[])
{
    int daemonize = 1;

    if (argc > 1 && strcmp(argv[1], "-f") == 0)
        daemonize = 0;

    if (hl_config_load(&g_cfg) != HL_OK) {
        fprintf(stderr, "hotlight: failed to load config, using defaults\n");
    }

    if (!g_cfg.enabled) {
        fprintf(stderr, "hotlight: disabled in config, exiting\n");
        return 0;
    }

    if (daemonize && hl_daemonize() != HL_OK) {
        fprintf(stderr, "hotlight: failed to daemonize\n");
        return 1;
    }

    signal(SIGTERM, hl_signal_handler);
    signal(SIGINT,  hl_signal_handler);
    signal(SIGHUP,  hl_signal_handler);

    hl_write_pid();
    setup_state_dir();

    fprintf(stderr, "hotlight: starting v%s\n", HOTLIGHT_VERSION);
    fprintf(stderr, "hotlight: interface=%s, fas_port=%d, max_clients=%d\n",
            g_cfg.interface, g_cfg.fas_port, g_cfg.max_clients);

    configure_opennds(&g_cfg);
    start_fas_server(&g_cfg);
    start_opennds();

    /* Main loop — monitor and keepalive */
    while (running) {
        sleep(10);
        /* Phase C2+: session monitoring, timeout enforcement, byte counting */
    }

    fprintf(stderr, "hotlight: shutting down\n");
    stop_opennds();
    stop_fas_server(&g_cfg);

    unlink(HOTLIGHT_PID_FILE);
    hl_config_free(&g_cfg);

    return 0;
}
