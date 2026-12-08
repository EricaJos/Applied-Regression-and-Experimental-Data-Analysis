#setup your working directory
getwd()
#read the data
mydata=read.csv("AppliedRegression/binary.csv", header=T)
# use dim(), head(), View()
dim(mydata); head(mydata); tail(mydata)
View(mydata)

#Let x is the variable "gre", y is the "gpa", and z is "rank" of mydata.
x=mydata$gre
y=mydata$gpa
z=mydata$rank
#2.1) Use table() to show the contingency table (group and freqency) of z.
table(z)
#2.2) Calculate mean, variance and standard deviation of x and y.
mean(x); var(x); sd(x)
mean(y); var(y); sd(y)
#2.3) Plot the scatter plot of x and y.
plot(x,y, main = "Q2 - scatter plot of x and y",xlab="gre",ylab="gpa")
#2.4) Plot the histogram of x.
hist(x, main = "Q2 - histogram of x")
hist(x, freq = F, main = "Q2 - histogram of x (freq)")
#2.5) Plot the box plot of y then plot box plot of y by z.
boxplot(y, main = paste("Q2 - box plot of y"))
boxplot(y~z, main = paste("Q2 - box plot of y by z"))


# Setup random seeds by using the last three digit numbers of your registration number
set.seed(165)
# Use sample() function to generate a random index with size=100,
random_index = sample(400,size=100)
# then take the subset of mydata using this random index, name this new data set as mysubset.
mysubset = mydata[random_index,]
# Repeat all steps in Q2 for mysubset.
#Let x is the variable "gre", y is the "gpa", and z is "rank" of mysubdata.
x=mydata$gre
y=mydata$gpa
z=mydata$rank
#3.1) Use table() to show the contingency table (group and freqency) of z.
table(z)
#3.2) Calculate mean, variance and standard deviation of x and y.
mean(x); var(x); sd(x)
mean(y); var(y); sd(y)
#3.3) Plot the scatter plot of x and y.
plot(x,y, main = "Q3 - scatter plot of x and y", xlab="gre", ylab="gpa")
#3.4) Plot the histogram of x.
hist(x, main = "Q3 - histogram of x")
#3.5) Plot the box plot of y then plot box plot of y by z.
boxplot(y, main = "Q3 - box plot of y")
boxplot(y~z, main = "Q3 - box plot of y by z")