from django.contrib import admin
from .models import (
    Home, About, SkillCategory, SoftSkill, Formation,
    Experience, Project, ProjectCategory, ProjectType,
    Objectif, PourquoiData, CentreInteret, ProjectFile, SocialLink
)

# ============================
# INLINES
# ============================
class ProjectFileInline(admin.TabularInline):
    model = ProjectFile
    extra = 1


# ============================
# ADMIN POUR PROJET
# ============================
@admin.register(Project)
class ProjectAdmin(admin.ModelAdmin):
    list_display = ('titre', 'categorie', 'tags')
    filter_horizontal = ('types',)
    fields = [
        'titre', 'image', 'categorie', 'types',
        'competences', 'description', 'lien_code', 'tags',
        'difficultes', 'resolution', 'apprentissages'
    ]
    inlines = [ProjectFileInline]


# ============================
# AUTRES ADMINS
# ============================
@admin.register(Home)
class HomeAdmin(admin.ModelAdmin):
    pass


@admin.register(About)
class AboutAdmin(admin.ModelAdmin):
    pass


@admin.register(SkillCategory)
class SkillCategoryAdmin(admin.ModelAdmin):
    pass


@admin.register(SoftSkill)
class SoftSkillAdmin(admin.ModelAdmin):
    pass


@admin.register(Formation)
class FormationAdmin(admin.ModelAdmin):
    pass


@admin.register(Experience)
class ExperienceAdmin(admin.ModelAdmin):
    pass


@admin.register(ProjectCategory)
class ProjectCategoryAdmin(admin.ModelAdmin):
    pass


@admin.register(ProjectType)
class ProjectTypeAdmin(admin.ModelAdmin):
    pass


@admin.register(ProjectFile)
class ProjectFileAdmin(admin.ModelAdmin):
    list_display = ('projet', 'nom', 'extension')


@admin.register(SocialLink)
class SocialLinkAdmin(admin.ModelAdmin):
    list_display = ('nom', 'url', 'ordre')


@admin.register(Objectif)
class ObjectifAdmin(admin.ModelAdmin):
    pass


@admin.register(PourquoiData)
class PourquoiDataAdmin(admin.ModelAdmin):
    pass


@admin.register(CentreInteret)
class CentreInteretAdmin(admin.ModelAdmin):
    pass