from django.shortcuts import render
from django.core.mail import send_mail
from django.conf import settings
from .models import (
    Home, About, SkillCategory, SoftSkill,
    Formation, Experience, Project,
    Objectif, PourquoiData, CentreInteret, SocialLink
)
from .forms import ContactForm


def home_view(request):
    home = Home.objects.first()
    return render(request, "portfolio_tandian_mamadou/home.html", {"home": home})


def about_view(request):
    about = About.objects.first()
    return render(request, "portfolio_tandian_mamadou/about.html", {"about": about})


def competences_view(request):
    categories = SkillCategory.objects.all()
    soft_skills = SoftSkill.objects.all()
    return render(request, "portfolio_tandian_mamadou/competences.html", {
        "categories": categories,
        "soft_skills": soft_skills
    })


def formations_view(request):
    formations = Formation.objects.all().order_by("-annee")
    return render(request, "portfolio_tandian_mamadou/formations.html", {"formations": formations})


def experiences_view(request):
    experiences = Experience.objects.all().order_by("-annee")

    # Ajouter un attribut "is_pdf" pour chaque expérience
    for exp in experiences:
        if exp.piece_jointe:
            exp.is_pdf = exp.piece_jointe.url.lower().endswith(".pdf")
        else:
            exp.is_pdf = False

    return render(request, "portfolio_tandian_mamadou/experiences.html", {"experiences": experiences})


def projets_view(request):
    projets = Project.objects.all()
    return render(request, "portfolio_tandian_mamadou/projets.html", {"projets": projets})


def objectifs_view(request):
    objectifs = Objectif.objects.all()
    return render(request, "portfolio_tandian_mamadou/objectifs.html", {"objectifs": objectifs})


def pourquoi_data_view(request):
    contenu = PourquoiData.objects.first()
    return render(request, "portfolio_tandian_mamadou/pourquoi_data.html", {"contenu": contenu})


def centres_interet_view(request):
    centres = CentreInteret.objects.all()
    return render(request, "portfolio_tandian_mamadou/centres_interet.html", {"centres": centres})


def contact_view(request):
    form = ContactForm()
    social_links = SocialLink.objects.all()

    if request.method == "POST":
        form = ContactForm(request.POST)
        if form.is_valid():
            # Sauvegarder le message dans la base
            message = form.save()

            # Envoyer un email
            try:
                send_mail(
                    subject=f"Nouveau message de {message.nom} - {message.sujet}",
                    message=f"""
Nom: {message.nom}
Email: {message.email}
Sujet: {message.sujet}

Message:
{message.message}
                    """,
                    from_email=settings.EMAIL_HOST_USER,
                    recipient_list=['mtandian08@gmail.com'],
                    fail_silently=False,
                )
            except Exception as e:
                print(f"Erreur d'envoi d'email: {e}")

            return render(request, "portfolio_tandian_mamadou/contact.html", {
                "form": ContactForm(),
                "success": True,
                "social_links": social_links
            })

    return render(request, "portfolio_tandian_mamadou/contact.html", {
        "form": form,
        "social_links": social_links
    })