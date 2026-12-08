# set up working directory
# Read the data
mydata=read.csv("AppliedRegression/Boston.csv", header=TRUE)
# Use lm() and summary() to do multiple linear regression model
myfit.multi<-lm(medv~ ., data=mydata)
summary(myfit.multi)
# produce diagnostic plot
par(mfrow=c(2,2))
plot(myfit.multi)


# use log() to transform crim and sqrt() to transform medv
mydata$crim=log(mydata$crim)
mydata$medv=sqrt(mydata$medv)
# and scale() to standardize indus
mydata$indus=scale(mydata$indus)
# fit data after transformation
#hist(mydata$crim) 
#hist(mydata$medv) 
#hist(mydata$indus) 
myfit.all.tr=lm(medv~.,data=mydata)
summary(myfit.all.tr)
# plot diagnostic after transformation
par(mfrow=c(2,2)) # make 2 by 2 plots
plot(myfit.all.tr)


# Use lm(), poly() and summary() to do polynomial regression with degree 2.
myfit.pol<-lm(medv~poly(zn, 2, raw=T)+chas+poly(nox, 2, raw=T)
              +poly(rm, 2, raw=T)+poly(dis, 2, raw=T)+poly(rad, 2, raw=T)
              +poly(tax, 2, raw=T)+poly(ptratio, 2, raw=T)+poly(lstat, 2, raw=T),
              data=mydata)
summary(myfit.pol)
# Diagnostic plots for polynomial regression.
par(mfrow=c(2,2)) # make 2 by 2 plots
plot(myfit.pol)


#Uselm(),poly()andsummary()andaddinteractionbetween
# poly(nox,2)andpoly(rm,2)to dopolynomialandinteraction
myfit.pol.int<-lm(medv~poly(zn,2,raw=T)+chas
                  +poly(nox,2,raw=T)*poly(rm,2,raw=T)+poly(dis,2,raw=T)
                  +poly(rad,2,raw=T)+poly(tax,2,raw=T)+poly(ptratio,2,raw=T)
                  +poly(lstat,2,raw=T),data=mydata)
summary(myfit.pol.int)

# diagnostic plots
par(mfrow=c(2,2)) # make 2 by 2 plots
plot(myfit.pol.int)
