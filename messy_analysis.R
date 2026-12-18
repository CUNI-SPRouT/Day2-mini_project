# Messy dune analysis script

library(vegan)

# load data
d<-read.csv("C:/Users/SomeUser/Desktop/Project/dune_data.csv",row.names=1)
d.env<-read.csv("C:/Users/SomeUser/Desktop/Project/dune_env_data.csv")

# calculate richness
d$SR<-apply(d,1,function(x){sum(x>0)})

# merge
d.merged<-cbind(d,d.env)

# recode moisture
d.merged$Moisture.num<-as.numeric(d.merged$Moisture)

# subset
d.final<-d.merged[d.merged$Management=="SF"|d.merged$Management=="BF",]

# summarize
result<-aggregate(SR~Management+Moisture,data=d.final,FUN=function(x){c(mean=mean(x),sd=sd(x),n=length(x))})

# model
m1<-lm(SR~Management*Moisture.num,data=d.final)

# results
print(summary(m1))
print(result)

# save results
write.csv(result,"results.csv")
d.processed<-d.final[,c("SR","Management","Moisture","Moisture.num")]
write.csv(d.processed,"processed_data.csv")
