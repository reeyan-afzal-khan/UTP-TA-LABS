# Shared by the macOS and Linux Odoo launchers.
legacy="$tools/../../tools/$platform"
UTP_ERP_HOME=$tools
if [ ! -d "$tools/data" ]; then
    if [ -d "$legacy/data" ] || { [ ! -d "$tools/runtime" ] && [ -d "$legacy/runtime" ]; }; then
        UTP_ERP_HOME=$(CDPATH= cd -- "$legacy" && pwd -P)
    fi
fi
export UTP_ERP_HOME

preflight() {
    case "${1:-}" in
        --help|-h)
            printf '%s\n' 'Usage: sh setup_lab/setup.sh [--help|--check|menu|setup|start|login|check|status|stop]' \
                'With no argument, setup installs or repairs Odoo.' \
                'See setup_lab/README.md for database and lab commands.'
            exit 0
            ;;
        --check)
            if [ ! -x "$python" ]; then
                printf '%s\n' 'Odoo is not set up yet. Run sh setup_lab/setup.sh.' >&2
                exit 1
            fi
            exec "$python" -IB "$tools/setup_odoo.py" preflight
            ;;
    esac
}
