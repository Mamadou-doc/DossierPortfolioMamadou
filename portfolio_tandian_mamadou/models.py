from django.db import models


# -----------------------------
# ACCUEIL
# -----------------------------
class Home(models.Model):
    nom = models.CharField(max_length=100)
    titre = models.CharField(max_length=200)
    cv = models.FileField(upload_to='cv/')
    phrase_intro = models.TextField()

    def __str__(self):
        return self.nom


# -----------------------------
# A PROPOS
# -----------------------------
class About(models.Model):
    photo = models.ImageField(upload_to='about/')
    paragraphe_1 = models.TextField()
    paragraphe_2 = models.TextField()
    paragraphe_3 = models.TextField()

    def __str__(self):
        return "À propos"


# -----------------------------
# COMPETENCES TECHNIQUES
# -----------------------------
class SkillCategory(models.Model):
    nom = models.CharField(max_length=100)
    emoji = models.CharField(max_length=10)
    competences = models.TextField(
        help_text="Séparez les compétences par des virgules. Exemple : Python, R, SQL, JavaScript"
    )

    def __str__(self):
        return self.nom


# -----------------------------
# SOFT SKILLS
# -----------------------------
class SoftSkill(models.Model):
    nom = models.CharField(max_length=100)
    emoji = models.CharField(max_length=10)
    description = models.TextField()

    def __str__(self):
        return self.nom


# -----------------------------
# FORMATIONS
# -----------------------------
class Formation(models.Model):
    titre = models.CharField(max_length=200)
    ecole = models.CharField(max_length=200)
    annee = models.CharField(max_length=50)
    description = models.TextField()
    competences_developpees = models.TextField(
        help_text="Séparez les compétences par des virgules. Exemple : Python, SQL, Power BI"
    )

    def __str__(self):
        return self.titre


# -----------------------------
# EXPERIENCES
# -----------------------------
class Experience(models.Model):
    poste = models.CharField(max_length=200)
    entreprise = models.CharField(max_length=200)
    annee = models.CharField(max_length=50)
    description = models.TextField()
    competences = models.TextField(
        help_text="Séparez les compétences par des virgules. Exemple : SQL, Excel, Power BI"
    )
    piece_jointe = models.FileField(upload_to='experiences/', blank=True, null=True)
    legende = models.CharField(max_length=300, blank=True, null=True)

    def __str__(self):
        return self.poste


# -----------------------------
# PROJETS - CATEGORIES ET TYPES
# -----------------------------
class ProjectCategory(models.Model):
    nom = models.CharField(max_length=100)

    def __str__(self):
        return self.nom


class ProjectType(models.Model):
    nom = models.CharField(max_length=100)

    def __str__(self):
        return self.nom


# -----------------------------
# PROJETS
# -----------------------------
class Project(models.Model):
    titre = models.CharField(max_length=200)
    image = models.ImageField(upload_to='projects/')
    categorie = models.ForeignKey(ProjectCategory, on_delete=models.CASCADE)
    types = models.ManyToManyField(ProjectType, blank=True)
    competences = models.TextField()
    description = models.TextField()
    lien_code = models.URLField(blank=True, help_text="Lien GitHub ou autre")
    tags = models.CharField(max_length=200, help_text="Séparez les tags par des virgules. Exemple : BUT1, BUT2, BUT3")
    # NOUVEAUX CHAMPS (OPTIONNELS)
    difficultes = models.TextField(
        blank=True,
        help_text="Décrivez les difficultés rencontrées sur ce projet (optionnel)"
    )
    resolution = models.TextField(
        blank=True,
        help_text="Comment avez-vous résolu ces difficultés ? (optionnel)"
    )
    apprentissages = models.TextField(
        blank=True,
        help_text="Qu'avez-vous appris ? Quelles compétences BUT avez-vous développées ? (optionnel)"
    )

    def __str__(self):
        return self.titre

    @property
    def tags_list(self):
        return [tag.strip() for tag in self.tags.split(',') if tag.strip()]


# -----------------------------
# FICHIERS JOINTS POUR PROJETS
# -----------------------------
class ProjectFile(models.Model):
    projet = models.ForeignKey(Project, on_delete=models.CASCADE, related_name='fichiers')
    fichier = models.FileField(upload_to='projects/files/')
    nom = models.CharField(max_length=200, blank=True, help_text="Nom affiché du fichier (optionnel)")
    description = models.CharField(max_length=300, blank=True, help_text="Courte description du fichier")

    def __str__(self):
        return self.nom or str(self.fichier)

    @property
    def extension(self):
        return self.fichier.name.split('.')[-1].lower() if '.' in self.fichier.name else ''

    @property
    def est_pdf(self):
        return self.extension == 'pdf'

    @property
    def est_image(self):
        return self.extension in ['jpg', 'jpeg', 'png', 'gif', 'webp']

    @property
    def est_code(self):
        return self.extension in ['py', 'r', 'sql', 'js', 'html', 'css', 'ipynb']

    @property
    def est_excel(self):
        return self.extension in ['xlsx', 'xls', 'csv']

    @property
    def est_powerbi(self):
        return self.extension in ['pbix']

    @property
    def est_ssis(self):
        return self.extension in ['dtproj', 'dtsx']


# -----------------------------
# OBJECTIFS
# -----------------------------
class Objectif(models.Model):
    titre = models.CharField(max_length=200)
    contenu = models.TextField()

    def __str__(self):
        return self.titre


# -----------------------------
# POURQUOI LA DATA
# -----------------------------
class PourquoiData(models.Model):
    contenu = models.TextField()

    def __str__(self):
        return "Pourquoi la Data"


# -----------------------------
# CENTRES D'INTÉRÊT
# -----------------------------
class CentreInteret(models.Model):
    titre = models.CharField(max_length=200)
    description = models.TextField()
    media = models.FileField(upload_to='interets/', blank=True, null=True)

    def __str__(self):
        return self.titre


# -----------------------------
# RÉSEAUX SOCIAUX
# -----------------------------
class SocialLink(models.Model):
    nom = models.CharField(max_length=50, help_text="Ex: LinkedIn, GitHub, Twitter")
    url = models.URLField()
    icone = models.CharField(max_length=50, blank=True, help_text="Classe FontAwesome ou emoji")
    ordre = models.IntegerField(default=0)

    class Meta:
        ordering = ['ordre']

    def __str__(self):
        return self.nom


# -----------------------------
# CONTACT
# -----------------------------
class MessageContact(models.Model):
    nom = models.CharField(max_length=100)
    email = models.EmailField()
    sujet = models.CharField(max_length=200)
    message = models.TextField()
    date = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.nom} - {self.sujet}"