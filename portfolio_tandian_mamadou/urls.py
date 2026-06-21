from django.urls import path
from .views import (
    home_view, about_view, competences_view,
    formations_view, experiences_view, projets_view,
    objectifs_view, pourquoi_data_view, centres_interet_view, contact_view
)

urlpatterns = [
    path("", home_view, name="home"),
    path("about/", about_view, name="about"),
    path("formations/", formations_view, name="formations"),
    path("experiences/", experiences_view, name="experiences"),
    path("projets/", projets_view, name="projets"),
    path("competences/", competences_view, name="competences"),
    path("contact/", contact_view, name="contact"),
    path("objectifs/", objectifs_view, name="objectifs"),
    path("pourquoi-data/", pourquoi_data_view, name="pourquoi_data"),
    path("centres-interet/", centres_interet_view, name="centres_interet"),
]