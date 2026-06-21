#' ---
#' title: \textcolor{purple}{\LARGE Analyse statistique des soldats morts pour la France}
#' subtitle: |
#'           | \bf{Source : opendatasoft}
#'           |
#'           | DÃ©partement
#'           | Science des DonnÃ©es
#'           | Site Lisieux
#' author: "Salif SAMAKE, Mamadou TANDIAN, Balla TRAORE"
#' date: "17/04/2024"
#' ---

# ============================================================================================================#
#' \begin{center}\bf{Script}\end{center}
# ============================================================================================================#


#'\newpage


#'\begin{center}\bf{Etape 1}\end{center}



#'\begin{center}\bf{le poids vs la longueurs de la nageoire}\end{center} 

readLines(con = 'Data/penguins.txt',
          n = 10)
data = read.table("Data/penguins.txt",
                  header = TRUE)
str(data)

within(data,{
  sex = factor(sex)
})->data

summary(data)

data[complete.cases(data),]->data

View(data)


subset(data,
       select=c(body_mass_g, flipper_length_mm))->dataflm
str(dataflm)

# ------Analyse exploratoire: body_mass_g versus flipper_length_mm---------#

# Diagramme1 nuage de distribution 

with(dataflm,
     plot(body_mass_g ~ flipper_length_mm,
          pch=21,
          col="black",
          bg='purple',
          las=1,
          cex=0.8,
          main="Nuage de dispersion: body_mass_g versus flipper_length_mm ",
          xlab="flipper_length_mm",
          ylab="body_mass_g"))

# Analyse. On peut observer une association entre les deux variables car lorsque la variable flipper_length_mm augmente, il
#en est de même pour la variable body_mass_g. Par ailleurs, on peut observer que les points sont globalement distribuées
#selon une droite de pente positive, amenant de fait Ã  une association linéaire croissante entre les deux variables.


# Diagramme2: Nuage de dispersion et la droite de rÃ©grÃ©ssion lissÃ©e

with(dataflm,
     loess(body_mass_g ~ flipper_length_mm, span = 0.8,))->droite_reg1

with(dataflm,
     plot(body_mass_g ~ flipper_length_mm,
          pch=21,
          col="black",
          bg='purple',
          las=1,
          cex=0.8,
          main="Nuage de dispersion: body_mass_g versus flipper_length_mm ",
          xlab="flipper_length_mm",
          ylab="body_mass_g"))
with(dataflm,
     lines(fitted(droite_reg1)~ flipper_length_mm,
           col='red',
           lwd=3))

# La courbe actuelle n'est pas satisfaisante car les données de la variable
#flipper_length_mm ne sont pas ordonnées, ce qui fait que R trace des segments 
#de droite qui se chevauchent. Pour rÃ©soudre ce problÃ¨me, 
#il faut crÃ©er un data.frame et trier les observations par ordre croissant
#selon la variable flipper_length_mm.

droite_reg1=data.frame(flipper_length_mm = dataflm$flipper_length_mm,
                       droite_reg1=fitted(droite_reg1))
droite_reg1=droite_reg1[order(droite_reg1$flipper_length_mm,decreasing = FALSE),]

# Diagramme2
with(dataflm,
     plot(body_mass_g ~ flipper_length_mm,
          pch=21,
          col="black",
          bg='purple',
          las=1,
          cex=0.8,
          main="Nuage de dispersion: body_mass_g versus flipper_length_mm ",
          xlab="flipper_length_mm",
          ylab="body_mass_g"))
with(droite_reg1,
     lines(droite_reg1~ flipper_length_mm,
           col='red',
           lwd=3))

# Analyse. Cette courbe confirme notre première observation : une association positive entre les variables flipper_length_mm
#et body_mass_g, et surtout une association linéaire du fait d'une courbe de régression lissée très proche d'une droite.


# Coéfficient de corrélation de Pearson
Pearson1 =100*with(dataflm,
                   cor(flipper_length_mm,body_mass_g,method = "pearson"))
print(Pearson1)

# on obtient une corrélation de 87,12%, c'est à  dire  une forte corrélation
#linéaire entre les variables flipper_length_mm et body_mass_g




#'\newpage
#'\begin{center}\bf{le poids vs la longueur de la crÃªte supÃ©rieure}\end{center}


subset(data,
       select = c('body_mass_g','bill_length_mm'))->datablm              
View(datablm)
summary(datablm)



# --------------------------------Analyse exploratoire des donnÃ©e--------------------------------------------------#

#nuage de disperssion entre 

with(datablm,
     plot(body_mass_g ~ bill_length_mm,
          pch = 21,
          col = 'black',
          bg = 'purple',
          las = 1,
          cex = 0.7,
          main = 'Nuage de disperssion entre le poids et la longueur de la crête supérieure',
          xlab = ' longueur de la crête supérieure',
          ylab = ' poids'))

# Nous constatons il y'a vraissemblement une association entre la longueur de la crÃªte supÃ©rieure et le poids car 
# nous constatons que l'augmentation de la longueur de la crÃªte suÃ©rieure,
# induit une augmentation du poids.

# TraÃ§ons la droite de rÃ©gression lissÃ©e : 

with(datablm,
     loess(body_mass_g ~ bill_length_mm, span = 0.8)) -> droite_reg2



with(datablm,
     plot(body_mass_g ~ bill_length_mm,
          pch = 21,
          col = 'black',
          bg = 'purple',
          las = 1,
          cex = 0.7,
          main = 'Nuage de disperssion entre le poids et la longueur de la crÃªte supÃ©rieure',
          xlab = ' longueur de la crÃªte supÃ©riure',
          ylab = ' poids'))

with(datablm,
     lines(fitted(droite_reg2) ~ bill_length_mm,
           col = 'red',
           lwd = 3))





### Ordonnons les valeurs de la variable bill_length_mm per ordre croissant

droite_reg2 = data.frame(bill_length_mm = datablm$bill_length_mm,
                         droite_reg2 = fitted(droite_reg2))

droite_reg2= droite_reg2[order(droite_reg2$bill_length_mm,decreasing = FALSE),]

with(datablm,
     plot(body_mass_g ~ bill_length_mm,
          pch = 21,
          col = 'black',
          bg = 'purple',
          las = 1,
          cex = 0.7,
          main = 'Nuage de disperssion entre le poids et la longueur de la crÃªte supÃ©rieure',
          xlab = ' longueur de la crÃªte supÃ©riure',
          ylab = ' poids'))

with(droite_reg2,
     lines(droite_reg2 ~ bill_length_mm,
           col = 'red',
           lwd = 3))
### Avec la droite de rÃ©gression lissÃ©e on constate qu'il n'y a pas d'association Ã  partir d'une longeur supÃ©rieur Ã  45 mm.

# Nous allons faire une modÃ©lisation pour la partie ou il y'a une association.


###Graphique avec association:





datablm1 = datablm[1:171,]


with(datablm1,
     loess(body_mass_g ~ bill_length_mm, span = 0.8)) -> droite_reg2_corr

droite_reg2_corr = data.frame(bill_length_mm = datablm1$bill_length_mm,
                              droite_reg2_corr = fitted(droite_reg2_corr ))

droite_reg2_corr = droite_reg2_corr[order(droite_reg2_corr$bill_length_mm,decreasing = FALSE),]



with(datablm1,
     plot(body_mass_g ~ bill_length_mm,
          pch = 21,
          col = 'black',
          bg = 'purple',
          las = 1,
          cex = 0.7,
          main = 'Nuage de disperssion entre le poids et la longueur de la crÃªte supÃ©rieure',
          xlab = ' longueur de la crÃªte supÃ©riure',
          ylab = ' poids'))

with(droite_reg2_corr,
     lines(droite_reg2_corr ~ bill_length_mm,
           col = 'red',
           lwd = 3))

#'\newpage
#'\begin{center}\bf{le poids vs la longueur de la crÃªte supÃ©rieure du bec}\end{center}



subset(data,
       select = c(bill_depth_mm,body_mass_g))->databdm
View(databdm)



# Nuage des points 



with(databdm,
     plot(body_mass_g ~ bill_depth_mm,
          pch = 21,
          col = 'black',
          bg = 'red',
          las = 1,
          main = 'nuage de points poids: vs longueur de la crÃªte supÃ©rieure du bec',
          xlab = 'longueur de la crÃªte supÃ©rieure',
          ylab = 'poids'))


### Nuage des points avec la regression lissÃ©e 



with(databdm,
     loess(body_mass_g ~ bill_depth_mm, span = 0.8)) -> droite_reg3

with(databdm,
     plot(body_mass_g ~ bill_depth_mm,
          pch = 21,
          col = 'black',
          bg = 'red',
          las = 1,
          main = 'nuage de points poids: vs longueur de la crÃªte supÃ©rieure du bec',
          xlab = 'longueur de la crÃªte supÃ©rieure',
          ylab = 'poids'))


with(databdm,
     lines(fitted(droite_reg3) ~ bill_depth_mm,
           col = 'red',
           lwd = 3))


# trions la profondeur de la crÃªte supÃ©rieure du bec 

droite_reg3 = data.frame(bill_depth_mm = databdm$bill_depth_mm,
                         droite_reg3 = fitted(droite_reg3 ))

droite_reg3 = droite_reg3[order(droite_reg3$bill_depth_mm,decreasing = FALSE),]

#############Graphe avec droite correcte 

with(databdm,
     plot(body_mass_g ~ bill_depth_mm,
          pch = 21,
          col = 'black',
          bg = 'red',
          las = 1,
          main = 'nuage de points poids: vs longueur de la crÃªte supÃ©rieure du bec',
          xlab = 'longueur de la crÃªte supÃ©rieure',
          ylab = 'poids'))



with(droite_reg3,
     lines(droite_reg3 ~ bill_depth_mm,
           col = 'red',
           lwd = 3))

##### Nous allons etudiers deux cas de figures 

##########Partie1 

databdm = databdm[order(databdm$bill_depth_mm,decreasing = FALSE),]




subset(databdm,
       subset = (bill_depth_mm<16 & bill_depth_mm>13.4) & body_mass_g>4000)->databdm1


#############Graphe partie1 

with(databdm1,
     loess(body_mass_g ~ bill_depth_mm, span = 0.8))->droite_reg3_1

droite_reg3_1 = data.frame(bill_depth_mm = databdm1$bill_depth_mm,
                           droite_reg3_1 = fitted(droite_reg3_1 ))

droite_reg3_1 = droite_reg3_1[order(droite_reg3_1$bill_depth_mm,decreasing = FALSE),]



with(databdm1,
     plot(body_mass_g ~ bill_depth_mm,
          pch = 21,
          col = 'black',
          bg = 'red',
          las = 1,
          main = 'nuage de points poids: vs longueur de la crÃªte supÃ©rieure du bec',
          xlab = 'longueur de la crÃªte supÃ©rieure',
          ylab = 'poids'))


with(droite_reg3_1,
     lines(droite_reg3_1 ~ bill_depth_mm,
           col = 'yellow',
           lwd = 3))


##########Partie2



subset(databdm,
       subset = bill_depth_mm>16 & body_mass_g<5000)->databdm2



#############Graphe partie2 

with(databdm2,
     loess(body_mass_g ~ bill_depth_mm, span = 0.8))-> droite_reg3_2

droite_reg3_2 = data.frame(bill_depth_mm = databdm2$bill_depth_mm,
                           droite_reg3_2  = fitted(droite_reg3_2  ))

droite_reg3_2  = droite_reg3_2 [order(droite_reg3_2 $bill_depth_mm,decreasing = FALSE),]




with(databdm2,
     plot(body_mass_g ~ bill_depth_mm,
          pch = 21,
          col = 'black',
          bg = 'blue',
          las = 1,
          main = 'nuage de points poids: vs longueur de la crÃªte supÃ©rieure du bec',
          xlab = 'longueur de la crÃªte supÃ©rieure du bec ',
          ylab = 'poids'))


with(droite_reg3_2 ,
     lines(droite_reg3_2  ~ bill_depth_mm,
           col = 'green',
           lwd = 3))

# Etape 3 :
# ---- Modélisation 1 ----

model1 = lm(body_mass_g ~ flipper_length_mm, dataflm = dataflm)
print(model1)

str(dataflm)

"body_mass_g" %in% colnames(dataflm)

model1 <- lm(body_mass_g ~ flipper_length_mm, data = dataflm)

print(model1)

summary(model1)

anova(model1)
#

# ---- Modélisation 1 ----

model1 = lm(body_mass_g ~ flipper_length_mm, dataflm = dataflm)
print(model1)

str(dataflm)

"body_mass_g" %in% colnames(dataflm)

model1 <- lm(body_mass_g ~ flipper_length_mm, data = dataflm)

print(model1)

summary(model1)

anova(model1)

##


colnames(data)

subset(data,
       select = c('body_mass_g','flipper_length_mm','sex'))->data1              
View(data1)
summary(data1)

with(data1,
     loess(body_mass_g ~ flipper_length_mm, span = 0.8,))->droite_reg1

droite_reg1=data.frame(flipper_length_mm = data1$flipper_length_mm,
                       droite_reg1=fitted(droite_reg1))
droite_reg1=droite_reg1[order(droite_reg1$flipper_length_mm,decreasing = FALSE),]

with(data1,{
  plot(body_mass_g ~ flipper_length_mm,
       pch=19,
       col= sex,
       las=1,
       cex=0.8,
       main="Poids vs Longueur des nageoires par sexe",
       xlab="Longueur des nageoires",
       ylab="Poids")
  legend("topleft",
         legend = levels(sex),
         col = 1:2,
         pch = 19,
         title = "Sexe")
  with(droite_reg1,
       lines(droite_reg1~ flipper_length_mm,
             col='red',
             lwd=3))
})


##

subset(data,
       select = c(bill_length_mm,body_mass_g,sex))->data2
View(data2)

data2_conv = data2[1:171,]
View(data2_conv)


with(data2_conv,
     loess(body_mass_g ~ bill_length_mm, span = 0.8)) -> droite_reg2_corr

droite_reg2_corr = data.frame(bill_length_mm = datablm1$bill_length_mm,
                              droite_reg2_corr = fitted(droite_reg2_corr ))

droite_reg2_corr = droite_reg2_corr[order(droite_reg2_corr$bill_length_mm,decreasing = FALSE),]

with(data2_conv,{
  plot(body_mass_g ~ bill_length_mm,
       pch=19,
       col= sex,
       las=1,
       cex=0.8,
       main="Poids vs longueur de la crÃªte supÃ©rieure par sexe",
       xlab="longueur de la crÃªte supÃ©rieure",
       ylab="Poids")
  legend("topleft",
         legend = levels(sex),
         col = 1:2,
         pch = 19,
         title = "Sexe")
  with(droite_reg2_corr,
       lines(droite_reg2_corr ~ bill_length_mm,
             col = 'red',
             lwd = 3))
})

##

subset(data,
       select = c(bill_depth_mm,body_mass_g,sex))->data3
View(data3)

##########Partie1 

data3_conv = databdm[order(databdm$bill_depth_mm,decreasing = FALSE),]

data3_conv = data3[10:90,]
View(data3_conv)


# trions la profondeur de la crÃªte supÃ©rieure du bec

with(data3,
     loess(body_mass_g ~ bill_depth_mm, span = 0.8)) -> droite_reg3

droite_reg3 = data.frame(bill_depth_mm = data3$bill_depth_mm,
                         droite_reg3 = fitted(droite_reg3 ))

droite_reg3 = droite_reg3[order(droite_reg3$bill_depth_mm,decreasing = FALSE),]


#############Graphe partie1 

with(data3_conv,
     loess(body_mass_g ~ bill_depth_mm, span = 0.8))->droite_reg3_1

droite_reg3_1 = data.frame(bill_depth_mm = data3_conv$bill_depth_mm,
                           droite_reg3_1 = fitted(droite_reg3_1 ))

droite_reg3_1 = droite_reg3_1[order(droite_reg3_1$bill_depth_mm,decreasing = FALSE),]



with(data3_conv,{
  plot(body_mass_g ~ bill_depth_mm,
       pch=19,
       col= sex,
       las=1,
       cex=0.8,
       main = 'nuage de points poids: vs longueur de la crÃªte supÃ©rieure du bec',
       xlab = 'longueur de la crÃªte supÃ©rieure',
       ylab = 'poids')
  legend("topleft",
         legend = levels(sex),
         col = 1:2,
         pch = 19,
         title = "Sexe")
  with(droite_reg3_1,
       lines(droite_reg3_1 ~ bill_depth_mm,
             col = 'yellow',
             lwd = 3))
})

##########Partie2

data3_conv1 = data3[170:333,]



#############Graphe partie2 

with(data3_conv1,
     loess(body_mass_g ~ bill_depth_mm, span = 0.8))-> droite_reg3_2

droite_reg3_2 = data.frame(bill_depth_mm = data3_conv1$bill_depth_mm,
                           droite_reg3_2  = fitted(droite_reg3_2  ))

droite_reg3_2  = droite_reg3_2 [order(droite_reg3_2 $bill_depth_mm,decreasing = FALSE),]




with(data3_conv1,{
  plot(body_mass_g ~ bill_depth_mm,
       pch=19,
       col= sex,
       las=1,
       cex=0.8,
       main = 'nuage de points poids: vs longueur de la crÃªte supÃ©rieure du bec',
       xlab = 'longueur de la crÃªte supÃ©rieure',
       ylab = 'poids')
  legend("topleft",
         legend = levels(sex),
         col = 1:2,
         pch = 19,
         title = "Sexe")
  with(droite_reg3_2,
       lines(droite_reg3_2 ~ bill_depth_mm,
             col = 'green',
             lwd = 3))
})

##################   étape4

subset(data,
       select = c(species,bill_length_mm,bill_depth_mm, flipper_length_mm,body_mass_g))->data3


par(mfrow = c(3,3))


with(subset(data3,
            subset=flipper_length_mm & species=="Adelie"),
     plot(x=flipper_length_mm,
          y=body_mass_g,
          pch=21,
          bg="red2",
          main= "Poids des manchots versus longueur des nageoire \n species='Adelie'",
          xlab="longueur des nageoires",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ flipper_length_mm,
      span = 0.85,
      data = subset(data3,
                    subset = flipper_length_mm<200 & species=="Adelie" ))->smooth
data=data.frame(subset(data3,
                       subset = flipper_length_mm<200 & species=="Adelie" ),
                loess=fitted(smooth))
data[order(data$flipper_length_mm,
           decreasing = FALSE),]->dataset1



with(dataset1,
     plot(x=flipper_length_mm,
          y=body_mass_g,
          pch=21,
          bg="red2",
          main="Poids des manchots versus longueur des nageoire \n species='Adelie'",
          xlab="longueur des nageoires",
          ylab="Poids des manchots"))

with(dataset1,
     lines(x=flipper_length_mm,
           y=loess,
           col="blue",
           lwd=2.5))

model1=lm(body_mass_g ~ flipper_length_mm,
          data=subset(data3,
                      subset =flipper_length_mm & species=="Adelie") )
print(model1)

summary(model1)

anova(model1)

abline(model1,
       col= "yellow",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=1,
       lwd = 3,
       col = c("blue", "yellow"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))




with(subset(data3,
            subset=species=="Gentoo"),
     plot(x=flipper_length_mm,
          y=body_mass_g,
          pch=21,
          bg="blue",
          main= "Poids des manchots versus longueur des nageoire \n species='Gentoo'",
          xlab="longueur des nageoires",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ flipper_length_mm,
      span = 0.85,
      data = subset(data3,
                    subset = species=="Gentoo" ))->smooth2

data=data.frame(subset(data3,
                       subset = species=="Gentoo" ),
                loess=fitted(smooth2))
data[order(data$flipper_length_mm,
           decreasing = FALSE),]->dataset2



with(dataset2,
     plot(x=flipper_length_mm,
          y=body_mass_g,
          pch=21,
          bg="blue",
          main="Poids des manchots versus longueur des nageoire \n species='Gentoo'",
          xlab="longueur des nageoires",
          ylab="Poids des manchots"))

with(dataset2,
     lines(x=flipper_length_mm,
           y=loess,
           col="red",
           lwd=2.5))

model2=lm(body_mass_g ~ flipper_length_mm,
          data=subset(data3,
                      subset  = species=="Gentoo") )
print(model2)

summary(model2)

anova(model2)

abline(model2,
       col= "purple",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=1,
       lwd = 3,
       col = c("red", "purple"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))







with(subset(data3,
            subset= flipper_length_mm & species=="Chinstrap"),
     plot(x=flipper_length_mm,
          y=body_mass_g,
          pch=21,
          bg="blue2",
          main= "Poids des manchots versus longueur des nageoire \n species='Chinstrap'",
          xlab="longueur des nageoires",
          ylab="Poids des manchots"))


loess(formula = body_mass_g ~ flipper_length_mm,
      span = 0.85,
      data = subset(data3,
                    subset = flipper_length_mm>185 & species=="Chinstrap" ))->smooth1_3

data=data.frame(subset(data3,
                       subset = flipper_length_mm>185 & species=="Chinstrap" ),
                loess=fitted(smooth1_3))
data[order(data$flipper_length_mm,
           decreasing = FALSE),]->dataset1_3



with(dataset1_3,
     plot(x=flipper_length_mm,
          y=body_mass_g,
          pch=21,
          bg="blue",
          main="Poids des manchots versus longueur des nageoire \n species='Chinstrap'",
          xlab="longueur des nageoires",
          ylab="Poids des manchots"))

with(dataset1_3,
     lines(x=flipper_length_mm,
           y=loess,
           col="green",
           lwd=2.5))

model1_3=lm(body_mass_g ~ flipper_length_mm,
          data=subset(data3,
                      subset  = flipper_length_mm & species=="Chinstrap") )
print(model1_3)

summary(model1_3)

anova(model1_3)


abline(model1_3,
       col= "orange",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=1,
       lwd = 3,
       col = c("green", "orange"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))



par(mfrow = c(1,3))

with(subset(data3,
            subset=species=="Adelie"),
     plot(x=bill_length_mm,
          y=body_mass_g,
          pch=21,
          bg="red2",
          main= "Poids des manchots versus longueur  de la crête supérieure du bec \n species='Adelie'",
          xlab="longueur de la crête supérieure du bec ",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ bill_length_mm,
      span = 0.85,
      data = subset(data3,
                    subset = species=="Adelie" ))->smooth2_1

data=data.frame(subset(data3,
                       subset = species=="Adelie" ),
                loess=fitted(smooth2_1))
data[order(data$bill_length_mm,
           decreasing = FALSE),]->dataset2_1



with(dataset2_1,
     plot(x=bill_length_mm,
          y=body_mass_g,
          pch=21,
          bg="red2",
          main="Poids des manchots versus longueur de la crête supérieure du bec \n species='Adelie'",
          xlab="longueur des crête du bec",
          ylab="Poids des manchots"))

with(dataset2_1,
     lines(x=bill_length_mm,
           y=loess,
           col="green",
           lwd=2.5))

model2_1=lm(body_mass_g ~ bill_length_mm,
            data=subset(data3,
                        subset  =species=="Adelie") )
print(model2_1)

summary(model2_1)

anova(model2_1)

abline(model2_1,
       col= "gray",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=1,
       lwd = 1,
       col = c("green", "gray"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))






with(subset(data3,
            subset= bill_length_mm  & species=="Gentoo"),
     plot(x=bill_length_mm,
          y=body_mass_g,
          pch=21,
          bg="green4",
          main= "Poids des manchots versus longueur de la crête supérieure du bec \n species='Gentoo'",
          xlab="longueur de la crête supérieure du bec",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ bill_length_mm,
      span = 0.85,
      data = subset(data3,
                    subset = bill_length_mm<55  & species=="Gentoo" ))->smooth2_2

data=data.frame(subset(data3,
                       subset = bill_length_mm<55  & species=="Gentoo" ),
                loess=fitted(smooth2_2))
data[order(data$bill_length_mm,
           decreasing = FALSE),]->dataset2_2

with(dataset2_2,
     plot(x=bill_length_mm,
          y=body_mass_g,
          pch=21,
          bg="green4",
          main="Poids des manchots versus longueur de la crête supérieure du bec \n species='Gentoo'",
          xlab="longueur de la crête supérieure du bec",
          ylab="Poids des manchots"))

with(dataset2_2,
     lines(x=bill_length_mm,
           y=loess,
           col="blue",
           lwd=2.5))

model2_2=lm(body_mass_g ~ bill_length_mm,
            data=subset(data3,
                        subset  =bill_length_mm  & species=="Gentoo") )
print(model2_2)

summary(model2_2)

anova(model2_2)

abline(model2_2,
       col= "black",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=1,
       lwd = 3,
       col = c("blue", "black"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))



with(subset(data3,
            subset= bill_length_mm  & species=="Chinstrap"),
     plot(x=bill_length_mm,
          y=body_mass_g,
          pch=21,
          bg="yellow",
          main= "poids des manchots versus longueur de la crête supérieure du bec \n species='Chinstrap'",
          xlab="longueur de la crête supérieure du bec",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ bill_length_mm,
      span = 0.85,
      data = subset(data3,
                    subset = bill_length_mm <55 & species=="Chinstrap" ))->smooth2_3


data=data.frame(subset(data3,
                       subset = bill_length_mm <55 & species=="Chinstrap" ),
                loess=fitted(smooth2_3))
data[order(data$bill_length_mm,
           decreasing = FALSE),]->dataset2_3

with(dataset2_3,
     plot(x=bill_length_mm,
          y=body_mass_g,
          pch=21,
          bg="yellow",
          main="Poids des manchots versus longueur de la crête supérieure du bec \n species='Chinstrap'",
          xlab="longueur de la  crête supérieur du bec",
          ylab="Poids des manchots"))

with(dataset2_3,
     lines(x=bill_length_mm,
           y=loess,
           col="red4",
           lwd=2.5))

model2_3=lm(body_mass_g ~ bill_length_mm,
            data=subset(data3,
                        subset  =bill_length_mm  & species=="Chinstrap") )
print(model2_3)

summary(model2_3)

anova(model2_3)

abline(model2_3,
       col= "chocolate",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=1,
       lwd = 3,
       col = c("red4", "chocolate"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))



par(mfrow = c(3,3))

with(
    subset(data,
            subset=species=="Adelie"),
     plot(x=bill_depth_mm,
          y=body_mass_g,
          pch=21,
          bg="purple4",
          main= "Poids des manchots versus profondeur de la crête supérieure du bec \n species='Adelie'",
          xlab="Profondeur de la crête supérieur du bec",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ bill_depth_mm,
      span = 0.85,
      data = subset(data3,
                    subset = species=="Adelie" ))->smooth3_1

data=data.frame(subset(data3,
                       subset = species=="Adelie" ),
                loess=fitted(smooth3_1))
data[order(data$bill_depth_mm,
           decreasing = FALSE),]->dataset3_1

with(dataset3_1,
     plot(x=bill_depth_mm,
          y=body_mass_g,
          pch=21,
          bg="purple4",
          main="Poids des manchots versus profondeur de la crête supérieure du bec \n species='Adelie'",
          xlab="Profondeur de la crête supérieur du bec",
          ylab="Poids des manchots"))

with(dataset3_1,
     lines(x=bill_depth_mm,
           y=loess,
           col="red",
           lwd=2.5))

model3_1=lm(body_mass_g ~ bill_depth_mm,
            data=subset(data3,
                        subset  =species=="Adelie") )
print(model3_1)

summary(model3_1)

anova(model3_1)

abline(model3_1,
       col= "pink",
       lwd=2)
par(mfrow = c(1,1))


legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=c(1,2),
       lwd =c(1,3),
       col = c("red", "pink"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))






with(subset(data3,
            subset= bill_depth_mm & species=="Gentoo"),
     plot(x=bill_depth_mm,
          y=body_mass_g,
          pch=21,
          bg="black",
          main= "Poids des manchots versus profondeur de la crête supérieure du bec \n species='Gentoo'",
          xlab="Profondeur de la crête supérieur du bec",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ bill_depth_mm,
      span = 0.85,
      data = subset(data3,
                    subset = bill_depth_mm & species=="Gentoo" ))->smooth3_2

data=data.frame(subset(data3,
                       subset = bill_depth_mm & species=="Gentoo" ),
                loess=fitted(smooth3_2))
data[order(data$bill_depth_mm,
           decreasing = FALSE),]->dataset3_2

with(dataset3_2,
     plot(x=bill_depth_mm,
          y=body_mass_g,
          pch=21,
          bg="black",
          main="Poids des manchots versus profondeur de la crête supérieure du bec \n species='Chinstrap'",
          xlab="Profondeur de la crête supérieur du bec",
          ylab="Poids des manchots"))

with(dataset3_2,
     lines(x=bill_depth_mm,
           y=loess,
           col="yellow4",
           lwd=2.5))

model3_2=lm(body_mass_g ~ bill_depth_mm,
            data=subset(data3,
                        subset=bill_depth_mm & species=="Gentoo") )
print(model3_2)

summary(model3_2)

anova(model3_2)

abline(model3_2,
       col= "grey",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       lty=1,
       lwd = 3,
       col = c("yellow", "grey"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))



with(subset(data3,
            subset=bill_depth_mm & species=="Chinstrap"),
     plot(x=bill_depth_mm,
          y=body_mass_g,
          pch=21,
          bg="purple",
          main= "Poids des manchots versus profondeur de la crête supérieure du bec \n species='Chinstrap'",
          xlab="Profondeur de la crête supérieur du bec",
          ylab="Poids des manchots"))

loess(formula = body_mass_g ~ bill_depth_mm,
      span = 0.85,
      data = subset(data3,
                    subset =bill_depth_mm<20 & species=="Chinstrap" ))->smooth3_3

data=data.frame(subset(data3,
                       subset =bill_depth_mm<20 & species=="Chinstrap" ),
                loess=fitted(smooth3_3))
data[order(data$bill_depth_mm,
           decreasing = FALSE),]->dataset3_3

with(dataset3_3,
     plot(x=bill_depth_mm,
          y=body_mass_g,
          pch=21,
          bg="purple",
          main="Poids des manchots versus profondeur de la crête supérieur du bec \n species='Chinstrap'",
          xlab="Profondeur de la crête supérieur du bec",
          ylab="Poids des manchots"))

with(dataset3_3,
     lines(x=bill_depth_mm,
           y=loess,
           col="black",
           lwd=2.5))

model3_3=lm(body_mass_g ~ bill_depth_mm,
            data=subset(data3,
                        subset=bill_depth_mm & species=="Chinstrap") )
print(model3_3)

summary(model3_3)

anova(model3_3)

abline(model3_3,
       col= "red",
       lwd=2)

legend(x="topleft",
       bty="n",
       cex = 0.2,
       
       lty=1,
       lwd = 3,
       col = c("black", "red"),
       legend = c("Régréssion lissée",
                  "Droite des moindres carré"))

# comparaison des models 
models=list(model1 = model1,
           model2 = model2,
           model3 = model1_3,
           model4 = model2_1,
           model5 = model2_2,
           model6 = model2_3,
           model7 = model3_1,
           model8 = model3_2,
           model8 = model3_3)
lapply(X = models,
       FUN = summary) -> extractmodels

print(extractmodels)

sapply(X =seq_along(extractmodels),
       FUN = function(x) round(100*extractmodels[[x]]$r.squared,2)) -> R.Squared

setNames(object = R.Squared,
         nm = paste0("model",1:9)) -> R.Squared
print(x = R.Squared)

models1=list(model1 = model1,
            model2 = model2,
            model3 = model1_3)
lapply(X = models1,
       FUN = summary) -> extractmodels1

print(extractmodels1)

sapply(X =seq_along(extractmodels1),
       FUN = function(x) round(100*extractmodels1[[x]]$r.squared,2)) -> R.Squared

setNames(object = R.Squared,
         nm = paste0("model",1:3)) -> R.Squared
print(x = R.Squared)


models2=list(model4 = model2_1,
             model5 = model2_2,
             model6 = model2_3)
lapply(X = models2,
       FUN = summary) -> extractmodels2

print(extractmodels2)

sapply(X =seq_along(extractmodels2),
       FUN = function(x) round(100*extractmodels2[[x]]$r.squared,2)) -> R.Squared

setNames(object = R.Squared,
         nm = paste0("model",4:6)) -> R.Squared
print(x = R.Squared)


models3=list(model7 = model3_1,
             model8 = model3_2,
             model9 = model3_3)
lapply(X = models3,
       FUN = summary) -> extractmodels3

print(extractmodels3)

sapply(X =seq_along(extractmodels3),
       FUN = function(x) round(100*extractmodels3[[x]]$r.squared,2)) -> R.Squared

setNames(object = R.Squared,
         nm = paste0("model",7:9)) -> R.Squared
print(x = R.Squared)



#  ---------- Analyse de l'association selon l'espèces ------------- # 

    # ---- variables poids des manchots vs longueur des nageoires 
# on observe une association linéaire croissante entre le poids des manchots 
# et la longueur de leurs nageoires pour chaque espèces c'est à dire lorsque 
# la longueur des nageoires est important, le poids des manchot est également  important

# nous observons le phénomène pour le poids des manchots vs longueur
# de la crête suppérieur du bec  ainsi que pour le poids des manchots vs  
# profondeur de la crête suppérieur du bec 
 # ------ analyse1 globale de l'association  --------------#
#Nous pouvons conclure alors qu'il existe une association linéaire positive entre
#le poids des manchots et chacun des variables explicatives telles que
#la longueur de leurs nageoires, la longueur et la profondeur
#de la crête supérieure du bec, indépendamment de l'espèce.

#  # ------ analyse2 --------------#

#On peut remarquer que les deux courbes à savoire la courbe de régréssion lissée
# et la droite des moindres carrées sont pratiquement alignées pour chaque 
# espèce et pour chaque variable explicative, ce qui suggère une modélisation très précise.
# nous pouvons alors supposée que La superposition des courbes indique que le poids
# des manchots est significativement influencé par des variables telles que 
#la longueur des nageoires, la longueur et la profondeur de la crête supérieure du bec.
 # ------ Analyse3 -------------#
 # après le calcul des coéfficients de détermination on peut voir que : 
# ----Pour la variable explicative flipper_length_mm, les valeurs de R² 
#indiquent que la longueur des nageoires explique environ 22% à 51% 
#de la variation du poids des manchots, selon l'espèce. Cela signifie que 
#la longueur des nageoires contribue significativement à expliquer les
#différences de poids observées entre les manchots de différentes espèces.

# ----- Pour la variable explicative bill_length_mm, les valeurs de R²
#suggèrent que la longueur du bec explique environ 26% à 44% de la variation 
#du poids des manchots, selon l'espèce. Cela indique que la longueur du bec
# est également un facteur important dans la détermination du poids des manchots.

# -------- Pour la variable explicative bill_depth_mm, les valeurs de R²
# montrent que la profondeur de la crête supérieure du bec explique environ
# 34% à 52% de la variation du poids des manchots, selon l'espèce. 
# Cela confirme que la profondeur de la crête supérieure du bec joue
# un rôle significatif dans la détermination du poids des manchots.

# avec nos coéfficient de détermination comprise entre 22% et 52% 
#nous pouvons  dire  que les modèles présentent une qualité modérée.
#  =====on peut aussi remarquer que
# nos coéfficient de détermination sont plus forte chez l'espèce Gentoo ( 44 à 52% )
# cela nous suggère que l'espèce Gentoo contribue davantage à expliquer
#la variabilité du poids des manchots en fonction des variables explicatives étudiées,
# comparativement aux autres espèces. .







