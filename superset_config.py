APP_NAME = "Maliasili Dashboard"
APP_ICON = "/static/assets/images/superset-logo-horiz.png"
APP_ICON_WIDTH = 48
APP_FAVICON = "/static/assets/images/favicon.png"

# Register Trino SQLAlchemy dialect explicitly so it appears in the UI list.
SQLALCHEMY_CUSTOM_DIALECTS = {
    "trino": "trino.sqlalchemy.dialect",
}
