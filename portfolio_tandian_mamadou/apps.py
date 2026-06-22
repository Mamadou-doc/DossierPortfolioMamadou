from django.apps import AppConfig

class PortfolioTandianMamadouConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'portfolio_tandian_mamadou'

    def ready(self):
        import portfolio_tandian_mamadou.templatetags.custom_filters
