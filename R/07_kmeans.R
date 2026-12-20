# KMeans - Omar

pump<-read.csv("data/pump_clean.csv")
newpump<-data.frame(longitude=pump$longitude, latitude=pump$latitude)

#KMeans
set.seed(123)   # 3alashan yetla3lena nafs el clusters kol marea ne3mel run 
kc <- kmeans(newpump, 3)
kc

kc$size
kc$centers

# hankaren el status_group label m3 el result bta3et el clustering
table(pump$status_group, kc$cluster)

#Plot el clusters w el centers bta3ethom 
plot(newpump$longitude, newpump$latitude, col = kc$cluster, main = "Pump clusters", xlab = "Longitude", ylab = "Latitude")
points(kc$centers, col = 1:3, pch = 8, cex=2)
