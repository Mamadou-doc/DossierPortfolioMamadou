from django import template

register = template.Library()

@register.filter
def split(value, sep=","):
    if not value:
        return []
    return [item.strip() for item in value.split(sep) if item]

@register.filter
def trim(value):
    return value.strip()

@register.filter
def endswith(value, suffix):
    """Vérifie si une chaîne se termine par un suffixe"""
    if not value:
        return False
    return str(value).lower().endswith(str(suffix).lower())