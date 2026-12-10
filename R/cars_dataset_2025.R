# Scatterplot and fitted linear trend line
plot(cars$HorsePower, cars$Total.Speed,
     main = "Horsepower and Maximum Speed",
     xlab = "Horsepower (hp)",
     ylab = "Maximum speed (km/h)")

abline(lm(cars$Total.Speed ~ cars$HorsePower), col = "red")
