data(cars)
head(cars)
plot(cars$speed,cars$dist)
model <- lm(dist~speed,data=cars)
summary(model)
data <- data.frame(
  Hours = c(6,7,8,9,5),
  Scores = c(70,75,80,90,60)
)
head(data)
plot(Hours~Scores,data=data)
model <- lm(Hours~Scores,data=data)
plot(data$Hours~data$Scores,data=data)
summary(model)
model <- lm(Hours~Scores,data=data)
summary(model)
plot(data$Hours,
     data$Scores,
     main = "Hours vs Scores",
     xlab = "Study Hours",
     ylab = "Scores",
     col = "blue"
)
model <- lm(data$Hours~data$Scores,data = data)
summary(model)
install.packages("ggplot2")
library(ggplot2)
ggplot(data,aes(x = Hours,y = Scores))+
  geom_point(colour = "blue",size = 3)+
  ggtitle("Scatter Plot")+
  xlab("Hours Studied")+
  ylab("Exam Score")+
  theme_minimal()
model <- lm(Scores~Hours,data=data)
summary(model)
ggplot(data, aes(x = Hours, y = Scores))+
  geom_point(colour = "darkgreen", size = 3)+
  geom_smooth(method = "lm", se = FALSE, colour = "red")+
  ggtitle("Regression Line")+
  xlab("Hours Studied")+
  ylab("Exam Score")+
  theme_minimal()
new_data <- data.frame(Hours = 6.5)

